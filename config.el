;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; ============================================================
;; IDENTITY
;; ============================================================
(setq user-full-name "Your Name"
      user-mail-address "you@example.com")

;; ============================================================
;; FONTS
;; ============================================================
;; JetBrains Mono for structure (UI, code, headings).
;; Georgia for prose (body text in org files via variable-pitch-mode).
(setq doom-font (font-spec :family "JetBrains Mono" :size 13)
      doom-variable-pitch-font (font-spec :family "Georgia" :size 15)
      doom-big-font (font-spec :family "JetBrains Mono" :size 18))

;; ============================================================
;; THEME — base layer
;; ============================================================
(setq doom-theme 'doom-one)

;; ============================================================
;; COLORS — aryvector palette
;; ============================================================
;;   #0e0e0e — page background
;;   #151515 — panels, code blocks
;;   #e8e6df — primary text
;;   #8a8a8a — muted text
;;   #c6ff00 — accent (chartreuse)
;;   #2a2a2a — borders
;;   #e24b4a — errors
(after! doom-themes
  (custom-set-faces!
   `(default :background "#0e0e0e" :foreground "#e8e6df")
   `(hl-line :background "#151515")
   `(region :background "#2a2a2a")
   `(cursor :background "#c6ff00")
   `(line-number :foreground "#2a2a2a")
   `(line-number-current-line :foreground "#8a8a8a")
   `(vertical-border :foreground "#2a2a2a")
   `(fringe :background "#0e0e0e")

   `(font-lock-comment-face :foreground "#8a8a8a" :slant italic)
   `(font-lock-comment-delimiter-face :foreground "#8a8a8a")
   `(font-lock-string-face :foreground "#c6ff00")
   `(font-lock-keyword-face :foreground "#e8e6df" :weight bold)
   `(font-lock-function-name-face :foreground "#e8e6df")
   `(font-lock-variable-name-face :foreground "#e8e6df")
   `(font-lock-type-face :foreground "#e8e6df")
   `(font-lock-constant-face :foreground "#c6ff00")
   `(font-lock-builtin-face :foreground "#e8e6df" :weight bold)

   `(link :foreground "#c6ff00" :underline t)
   `(link-visited :foreground "#8a8a8a" :underline t)

   `(isearch :background "#c6ff00" :foreground "#0e0e0e")
   `(lazy-highlight :background "#2a2a2a" :foreground "#e8e6df")

   `(error :foreground "#e24b4a")
   `(warning :foreground "#c6ff00")
   `(success :foreground "#c6ff00")

   `(mode-line :background "#151515" :foreground "#8a8a8a"
               :box (:line-width 4 :color "#151515"))
   `(mode-line-inactive :background "#0e0e0e" :foreground "#2a2a2a"
                        :box (:line-width 4 :color "#0e0e0e"))
   `(doom-modeline-bar :background "#c6ff00")

   `(minibuffer-prompt :foreground "#c6ff00" :weight bold)

   `(company-tooltip :background "#151515" :foreground "#e8e6df")
   `(company-tooltip-selection :background "#2a2a2a")
   `(company-tooltip-annotation :foreground "#8a8a8a")

   `(vertico-current :background "#151515")

   `(treemacs-root-face :foreground "#c6ff00" :weight bold :family "JetBrains Mono")
   `(treemacs-directory-face :foreground "#e8e6df")
   `(treemacs-file-face :foreground "#8a8a8a")
   `(treemacs-git-modified-face :foreground "#c6ff00")
   `(treemacs-git-added-face :foreground "#c6ff00")

   `(which-key-key-face :foreground "#c6ff00")
   `(which-key-command-description-face :foreground "#e8e6df")
   `(which-key-group-description-face :foreground "#8a8a8a")

   `(flycheck-error :underline (:style wave :color "#e24b4a"))
   `(flycheck-warning :underline (:style wave :color "#c6ff00"))
   `(flycheck-info :underline (:style wave :color "#8a8a8a"))
   `(flymake-error :underline (:style wave :color "#e24b4a"))
   `(flymake-warning :underline (:style wave :color "#c6ff00"))

   `(magit-diff-added :foreground "#c6ff00" :background "#0e0e0e")
   `(magit-diff-added-highlight :foreground "#c6ff00" :background "#151515")
   `(magit-diff-removed :foreground "#e24b4a" :background "#0e0e0e")
   `(magit-diff-removed-highlight :foreground "#e24b4a" :background "#151515")
   `(magit-diff-context :foreground "#8a8a8a")
   `(magit-diff-context-highlight :foreground "#8a8a8a" :background "#151515")
   `(magit-section-heading :foreground "#c6ff00" :weight bold)
   `(magit-branch-local :foreground "#e8e6df" :weight bold)
   `(magit-branch-remote :foreground "#8a8a8a")
   `(magit-hash :foreground "#8a8a8a")

   `(org-roam-link :foreground "#c6ff00" :underline t)
   `(org-roam-link-current :foreground "#c6ff00" :weight bold)

   `(lsp-face-highlight-read :background "#2a2a2a")
   `(lsp-face-highlight-write :background "#2a2a2a")
   `(lsp-headerline-breadcrumb-path-face :foreground "#8a8a8a")
   `(lsp-headerline-breadcrumb-symbols-face :foreground "#e8e6df")))

;; ============================================================
;; UI CLEANUP
;; ============================================================
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(setq-default left-fringe-width 16
              right-fringe-width 0)

(setq display-line-numbers-type nil)

(add-hook! '(prog-mode-hook conf-mode-hook)
  (display-line-numbers-mode 1))

;; Default window size — adjust to taste.
(add-to-list 'default-frame-alist '(width . 200))
(add-to-list 'default-frame-alist '(height . 55))

;; ============================================================
;; SMOOTHNESS — trackpad scrolling
;; ============================================================
;; ultra-scroll handles MacBook trackpads properly.
;; Needs (package! ultra-scroll) in packages.el.
(use-package! ultra-scroll
  :init
  (setq scroll-conservatively 3
        scroll-margin 0)
  :config
  (ultra-scroll-mode 1))

(setq gc-cons-threshold (* 100 1024 1024))
(setq read-process-output-max (* 1024 1024))

(setq mouse-wheel-progressive-speed nil
      mouse-wheel-follow-mouse t
      mouse-wheel-tilt-scroll t)

(setq which-key-idle-delay 0.3)
(setq-default window-resize-pixelwise t)
(blink-cursor-mode -1)

;; ============================================================
;; TREEMACS — file explorer sidebar
;; ============================================================
;; Toggle: SPC o p
;; Auto-opens at startup so files are always on the left.
(after! treemacs
  (setq treemacs-width 30
        treemacs-show-hidden-files t
        treemacs-indentation 1
        treemacs-indentation-string " ")
  (treemacs-follow-mode 1)

  (custom-set-faces!
   `(treemacs-window-background-face :background "#0e0e0e")))

(add-hook! 'doom-init-ui-hook
  (run-at-time 1 nil
    (lambda ()
      (unless (treemacs-get-local-window)
        (treemacs)))))

;; ============================================================
;; PROJECTS — open Emacs from a folder
;; ============================================================
;; Terminal: em ~/my-project (after `alias em="open -a Emacs"` in zshrc)
;; SPC p p — switch between known projects
(setq projectile-project-search-path '("~/projects/" "~/notes/"))

(setq evil-vsplit-window-right t
      evil-split-window-below t)

;; ============================================================
;; TABS — VS Code-style tab bar
;; ============================================================
;; Needs `tabs` enabled in init.el under :ui
;;   g t / g T  — next / previous tab
;;   SPC b d    — close current tab
(after! centaur-tabs
  (setq centaur-tabs-style "bar"
        centaur-tabs-height 28
        centaur-tabs-set-icons nil
        centaur-tabs-set-bar 'under
        centaur-tabs-set-modified-marker t
        centaur-tabs-modified-marker "·"
        centaur-tabs-close-button ""
        centaur-tabs-show-new-tab-button nil)

  (custom-set-faces!
   `(centaur-tabs-default :background "#0e0e0e" :foreground "#8a8a8a"
                          :family "JetBrains Mono" :height 110)
   `(centaur-tabs-selected :background "#151515" :foreground "#e8e6df"
                           :family "JetBrains Mono" :height 110)
   `(centaur-tabs-unselected :background "#0e0e0e" :foreground "#8a8a8a"
                             :family "JetBrains Mono" :height 110)
   `(centaur-tabs-selected-modified :background "#151515" :foreground "#c6ff00"
                                    :family "JetBrains Mono" :height 110)
   `(centaur-tabs-unselected-modified :background "#0e0e0e" :foreground "#c6ff00"
                                      :family "JetBrains Mono" :height 110)
   `(centaur-tabs-active-bar-face :background "#c6ff00")))

;; ============================================================
;; ORG-MODE
;; ============================================================
(add-hook! 'org-mode-hook
  #'variable-pitch-mode
  #'visual-line-mode)

(setq org-directory "~/notes/")

(after! org
  (custom-set-faces!
   `(org-level-1 :foreground "#e8e6df" :height 1.3 :weight bold
                 :family "JetBrains Mono" :underline (:style line :color "#2a2a2a"))
   `(org-level-2 :foreground "#e8e6df" :height 1.15 :weight bold
                 :family "JetBrains Mono")
   `(org-level-3 :foreground "#8a8a8a" :height 1.05 :weight bold
                 :family "JetBrains Mono")
   `(org-level-4 :foreground "#8a8a8a" :height 1.0 :weight normal
                 :family "JetBrains Mono")

   `(org-block :background "#151515" :family "JetBrains Mono")
   `(org-block-begin-line :foreground "#8a8a8a" :background "#151515"
                          :family "JetBrains Mono" :height 0.85)
   `(org-block-end-line :foreground "#8a8a8a" :background "#151515"
                        :family "JetBrains Mono" :height 0.85)
   `(org-code :foreground "#e8e6df" :background "#151515"
              :family "JetBrains Mono")
   `(org-verbatim :foreground "#c6ff00" :family "JetBrains Mono")

   `(org-link :foreground "#c6ff00" :underline t)
   `(org-tag :foreground "#c6ff00" :weight normal :family "JetBrains Mono")

   `(org-meta-line :foreground "#2a2a2a" :family "JetBrains Mono" :height 0.85)
   `(org-document-title :foreground "#e8e6df" :height 1.4 :weight bold
                        :family "JetBrains Mono")
   `(org-document-info :foreground "#8a8a8a" :family "JetBrains Mono")
   `(org-drawer :foreground "#2a2a2a" :family "JetBrains Mono" :height 0.85)
   `(org-property-value :foreground "#2a2a2a" :family "JetBrains Mono" :height 0.85)
   `(org-special-keyword :foreground "#2a2a2a" :family "JetBrains Mono" :height 0.85)

   `(org-checkbox :foreground "#8a8a8a" :family "JetBrains Mono")
   `(org-todo :foreground "#e24b4a" :weight bold :family "JetBrains Mono")
   `(org-done :foreground "#8a8a8a" :weight normal :family "JetBrains Mono")

   `(org-table :foreground "#e8e6df" :family "JetBrains Mono")

   `(org-ellipsis :foreground "#8a8a8a" :underline nil)))

(setq org-ellipsis " ▾")
(setq org-hide-emphasis-markers t)

;; ============================================================
;; ORG-ROAM — Obsidian replacement
;; ============================================================
;;   SPC n r f  — find or create a note
;;   SPC n r i  — insert link to another note
;;   SPC n r b  — show backlinks
;;   SPC n r r  — toggle backlinks sidebar
;;   SPC n r g  — open graph view in browser
(after! org-roam
  (setq org-roam-directory "~/notes/")

  ;; Capture templates for zettelkasten folder structure.
  ;; When you SPC n r f a new note, choose: i / l / e / r
  (setq org-roam-capture-templates
        '(("i" "inbox" plain "%?"
           :target (file+head "00_inbox/%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags: \n\n")
           :unnarrowed t)

          ("l" "literature" plain
           "* Source\n  - Author: %^{Author}\n  - Year: %^{Year}\n  - Link: %^{Link}\n\n* Notes\n%?"
           :target (file+head "02_lit/%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags: :literature:\n\n")
           :unnarrowed t)

          ("e" "essays" plain "%?"
           :target (file+head "03_essays/%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags: \n\n")
           :unnarrowed t)

          ("r" "project" plain "%?"
           :target (file+head "04_proj/%<%Y%m%d%H%M%S>-${slug}.org"
                              "#+title: ${title}\n#+date: %U\n#+filetags: :project:\n\n")
           :unnarrowed t)))

  (org-roam-db-autosync-mode))

;; Let org-roam handle markdown files too.
(setq org-roam-file-extensions '("org" "md"))

;; Show folder name beside each note title in SPC n r f results.
(setq org-roam-node-display-template
      (concat "${title:60}  "
              (propertize "${file:*}" 'face 'org-roam-dim)))

;; ============================================================
;; ORG-ROAM-UI — graph view in browser
;; ============================================================
;; Needs (package! org-roam-ui) in packages.el.
;; SPC n r g toggles it; visit http://localhost:35901
(use-package! org-roam-ui
  :after org-roam
  :config
  (setq org-roam-ui-sync-theme t
        org-roam-ui-follow t
        org-roam-ui-update-on-save t
        org-roam-ui-open-on-start nil))

(map! :leader
      :desc "Roam graph UI" "n r g" #'org-roam-ui-mode)

;; ============================================================
;; MAGIT — git
;; ============================================================
;; SPC g g — open magit. Inside: s (stage), c c (commit), P p (push),
;; F p (pull), b b (branch), l l (log), q (quit).
(after! magit
  (setq magit-diff-refine-hunk 'all
        magit-commit-show-diff t
        ;; Open in a side split so your code stays visible.
        magit-display-buffer-function #'magit-display-buffer-traditional))

;; ============================================================
;; LOCAL HISTORY — VS Code-style file versioning (no git needed)
;; ============================================================
;; Every save creates a backup in ~/.emacs-backups/.
;; SPC f h — browse backups of current file.
(setq backup-directory-alist
      '((".*" . "~/.emacs-backups/"))
      backup-by-copying t
      version-control t
      delete-old-versions nil
      kept-new-versions 100
      kept-old-versions 50
      vc-make-backup-files t
      make-backup-files t)

(defun ary/force-backup-of-buffer ()
  (setq buffer-backed-up nil))
(add-hook 'before-save-hook #'ary/force-backup-of-buffer)

(map! :leader
      :desc "File history (local backups)" "f h" #'backup-walker-start)

;; ============================================================
;; LSP — language server protocol (intellisense)
;; ============================================================
;; Install servers in Terminal as needed:
;;   C/C++:        brew install llvm
;;   C#:           brew install omnisharp/omnisharp-roslyn/omnisharp-mono
;;   Python:       npm install -g pyright
;;   JS/TS:        npm install -g typescript-language-server typescript
;;   HTML/CSS:     npm install -g vscode-langservers-extracted
;;
;; Bindings (in code files):
;;   g d / g D — go to definition / references
;;   K          — hover docs
;;   SPC c a    — code actions
;;   SPC c r    — rename symbol
;;   SPC c f    — format buffer
;;   SPC c d    — diagnostics
(after! lsp-mode
  (setq lsp-headerline-breadcrumb-enable t
        lsp-headerline-breadcrumb-segments '(symbols)
        lsp-ui-sideline-enable t
        lsp-ui-sideline-show-hover nil
        lsp-ui-sideline-show-diagnostics t
        lsp-ui-doc-enable t
        lsp-ui-doc-position 'at-point
        lsp-ui-doc-max-width 80
        lsp-ui-doc-max-height 15
        lsp-signature-auto-activate t
        lsp-modeline-diagnostics-enable t
        lsp-completion-provider :capf
        lsp-idle-delay 0.3
        lsp-log-io nil
        lsp-enable-file-watchers nil
        lsp-enable-folding nil
        lsp-enable-snippet t))

(after! lsp-ui
  (custom-set-faces!
   `(lsp-ui-doc-background :background "#151515")
   `(lsp-ui-sideline-code-action :foreground "#c6ff00")))

;; ============================================================
;; GLSL — shader language support
;; ============================================================
;; Needs (package! glsl-mode) in packages.el.
(use-package! glsl-mode
  :mode (("\\.glsl\\'" . glsl-mode)
         ("\\.vert\\'" . glsl-mode)
         ("\\.frag\\'" . glsl-mode)
         ("\\.geom\\'" . glsl-mode)
         ("\\.comp\\'" . glsl-mode))
  :hook (glsl-mode . lsp!))

;; ============================================================
;; GENERAL BEHAVIOR
;; ============================================================
(auto-save-visited-mode 1)
(setq auto-save-visited-interval 30)

(save-place-mode 1)

(setq-default indent-tabs-mode nil
              tab-width 2)

;; ============================================================
;; PACKAGES — what to put in packages.el
;; ============================================================
;; (package! org-roam-ui)
;; (package! glsl-mode)
;; (package! ultra-scroll)
;; (package! backup-walker)


;; ============================================================
;; MARKDOWN — Obsidian-style in-buffer preview
;; ============================================================
;; Hides markup characters and renders headings/links/bold inline.
(after! markdown-mode
  (setq markdown-hide-markup t              ;; hide # ** _ etc, show formatting
        markdown-fontify-code-blocks-natively t  ;; syntax highlight code blocks
        markdown-header-scaling t            ;; bigger headings like Obsidian
        markdown-enable-wiki-links t         ;; support [[wiki links]]
        markdown-italic-underscore t
        markdown-asymmetric-header t
        markdown-make-gfm-checkboxes-buttons t)

  ;; Use Georgia for prose, JetBrains Mono for code blocks.
  (add-hook 'markdown-mode-hook #'variable-pitch-mode)
  (add-hook 'markdown-mode-hook #'visual-line-mode)

  ;; Style markdown like our org files for consistency.
  (custom-set-faces!
   `(markdown-header-face-1 :foreground "#e8e6df" :height 1.3 :weight bold
                            :family "JetBrains Mono")
   `(markdown-header-face-2 :foreground "#e8e6df" :height 1.15 :weight bold
                            :family "JetBrains Mono")
   `(markdown-header-face-3 :foreground "#8a8a8a" :height 1.05 :weight bold
                            :family "JetBrains Mono")
   `(markdown-header-face-4 :foreground "#8a8a8a" :weight normal
                            :family "JetBrains Mono")
   `(markdown-link-face :foreground "#c6ff00" :underline t)
   `(markdown-url-face :foreground "#8a8a8a" :family "JetBrains Mono")
   `(markdown-code-face :background "#151515" :family "JetBrains Mono")
   `(markdown-pre-face :background "#151515" :family "JetBrains Mono")
   `(markdown-inline-code-face :foreground "#c6ff00" :background "#151515"
                               :family "JetBrains Mono")))

;; Toggle markup visibility on/off — useful when editing
;;   SPC m m  — show all markup
;;   SPC m h  — hide markup again
(map! :map markdown-mode-map
      :leader
      :desc "Show markdown markup" "m m" #'markdown-toggle-markup-hiding)

;; ============================================================
;; ORG-MODERN — Obsidian-like rendering for org files
;; ============================================================
;; Replaces *bullets* and TODO keywords with icons, makes tables
;; look proper (real cells with borders), gives blockquotes a
;; visible left border, etc. The single biggest "wow" upgrade.
(use-package! org-modern
  :hook (org-mode . org-modern-mode)
  :config
  (setq org-modern-star ["◉" "○" "●" "○" "●" "○"]
        org-modern-list '((?+ . "▸") (?- . "•") (?* . "◦"))
        org-modern-checkbox '((?X . "☑") (?- . "◐") (?\s . "☐"))
        org-modern-table-vertical 1
        org-modern-table-horizontal 0.2
        org-modern-block-fringe nil
        org-modern-todo-faces
        '(("TODO" :foreground "#e24b4a" :weight bold)
          ("DONE" :foreground "#8a8a8a"))))

;; ============================================================
;; ORG-APPEAR — show markup ONLY when cursor is on it
;; ============================================================
;; This is the killer feature. With org-hide-emphasis-markers t,
;; *bold* shows as just "bold". But if your cursor moves into
;; that word, the *asterisks* reappear so you can edit them.
;; Move cursor away — they hide again. Just like Obsidian.
(use-package! org-appear
  :hook (org-mode . org-appear-mode)
  :config
  (setq org-appear-autoemphasis t       ;; show *bold* /italic/ markers
        org-appear-autolinks t           ;; show full link syntax
        org-appear-autosubmarkers t))    ;; show super/subscript chars
