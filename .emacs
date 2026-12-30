;;; Package: --- Summary  -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(setq initial-major-mode #'org-mode)
(setq initial-scratch-message
      "#+title: Scratch buffer\n* Still aiming to be a top notch researcher")

(when (file-directory-p "~/Sync")
  (setq custom-file "~/Sync/.emacs.d/customs.el")
  (load custom-file))

(setq package-archives '(("gnu" . "http://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/"))
      package-enable-at-startup nil)

(menu-bar-mode -1)
(scroll-bar-mode -1)
(show-paren-mode)
(setq-default show-trailing-whitespace t)
;; (set-frame-parameter (selected-frame) 'alpha '(97 . 100))
;; (add-to-list 'default-frame-alist '(alpha . (97 . 100)))

;; (add-to-list 'major-mode-remap-alist '(c-mode . c-ts-mode))
;; (add-to-list 'major-mode-remap-alist '(c++-mode . c++-ts-mode))
(add-to-list 'major-mode-remap-alist '(python-mode . python-ts-mode))
;; (add-to-list 'major-mode-remap-alist '(rust-mode . rust-ts-mode))

(winner-mode)
(add-hook 'compilation-mode-hook
          (lambda ()
            (if (display-graphic-p)
                (text-scale-decrease 1))))

"auto-insert"

(auto-insert-mode t)
(setq auto-insert-query nil)
(define-auto-insert ".*\\.tikz\\.tex\\'"
  (lambda ()(insert "\\documentclass[tikz,crop]{standalone}

\\usepackage[T1]{fontenc}
\\usepackage[tt=false,type1=true]{libertine}
\\usepackage[varqu]{zi4}
\\usepackage{newtxmath}
\\usepackage[dvipsnames]{xcolor}
\\usepackage{tikz,listings}
\\usepackage{bbding,fontawesome}
\\usetikzlibrary{arrows,fit,positioning,shadows,shapes,shapes.arrows}

\\lstset{
    % backgroundcolor=\\color{backcolour},
    % stringstyle=\\color{codepurple},
    % commentstyle=\\color{codegreen},
    keywordstyle=\\bfseries\\color{magenta},
    numberstyle=\\tiny\\color{codegray},
    basicstyle=\\ttfamily\\tiny,
    % captionpos=b,
    escapeinside={/@}{@/},
    % breakatwhitespace=false,
    % breaklines=true,
    % keepspaces=true,
    % numbers=left,
    % numbersep=5pt,
    % showspaces=false,
    % showstringspaces=false,
    % showtabs=false,
    % tabsize=2
}
% \\colorlet{ml-model-bg}{CornflowerBlue!10}
\\begin{document}
\\begin{tikzpicture}

\\end{tikzpicture}
\\end{document}
")))

(package-initialize)

;; (load (expand-file-name "~/Sync/.emacs.d/fugaku-vibe.el"))
;; (require 'edebug)
;; (edebug-instrument-function #'fugaku-vibe-submit)

(require 'smtpmail)
(let ((package 'use-package))
  (unless (package-installed-p package)
    (package-install package)))
(eval-when-compile
  (require 'use-package))

(require 'use-package-ensure)
(setq use-package-always-ensure t)
(use-package diminish)   ;; if you use :diminish
(use-package bind-key)   ;; if you use any :bind variant(custom-set-variables
(use-package delight)

;; (run-at-time nil (* 5 60) 'recentf-save-list)
(add-hook 'find-file-hook #'recentf-save-list)
(add-hook 'markdown-mode-hook #'flyspell-mode)
;; (windmove-default-keybindings)

"Basic packages"

;; NEEDS FIXING - caused trouble!
;;
;; Without special settings, emacs daemon doesn't start properly.
(use-package exec-path-from-shell
  :init (exec-path-from-shell-initialize))

(setq system-time-locale "ja_JP.utf8") ;; LC_TIME should kick in
;; (set-language-environment "Japanese")

(use-package mozc
  :custom
  (default-input-method "japanese-mozc")
  (mozc-candidate-style 'overlay))

(with-eval-after-load 'dired
  (require 'dired-x)
  ;; Set dired-x global variables here.  For example:
  ;; (setq dired-guess-shell-gnutar "gtar")
  ;; (setq dired-x-hands-off-my-keys nil)
  )
(add-hook 'dired-mode-hook
          (lambda ()
            ;; Set dired-x buffer-local variables here.  For example:
            ;; (dired-omit-mode 1)
            ))

"Functionality"

(use-package ag)

;; (use-package smartparens
;;   :delight
;;   :config
;;   (sp-pair "'" nil :actions :rem)
;;   ;; (show-smartparens-global-mode 1)
;;   (smartparens-global-mode 1))

(use-package hideshow
  :delight hs-minor-mode
  :diminish
  :hook ((c-mode-common . hs-minor-mode)
         (rustic-mode . hs-minor-mode)
         (emacs-lisp-mode . hs-minor-mode)
         (java-mode . hs-minor-mode)
         (lisp-mode . hs-minor-mode)
         (sage-mode . hs-minor-mode)
         (perl-mode . hs-minor-mode)
         (sh-mode . hs-minor-mode)
         (python-base-mode . hs-minor-mode)))

(use-package undo-tree
  :ensure t
  :delight
  :config
  (setq undo-tree-history-directory-alist '(("." . "/tmp")))
  (global-undo-tree-mode))

;; (use-package idle-highlight-mode
;;   :ensure t
;;   :delight
;;   :config
;;   (define-globalized-minor-mode global-idle-highlight-mode
;;     idle-highlight-mode idle-highlight-mode)
;;   (global-idle-highlight-mode))

(use-package prettier-js
  :config
  (setq prettier-js-use-modules-bin t)
  :hook (markdown-mode . prettier-js-mode))

"evil"

(use-package evil
  :ensure t
  :init
  ;; (setq evil-respect-visual-line-mode t)
  (setq evil-want-integration t)
  (setq evil-want-keybinding nil)
  (setq evil-normal-state-cursor 'box)
  :config
  ;; (add-to-list 'evil-emacs-state-modes 'nav-mode)
  ;; (add-to-list 'evil-emacs-state-modes 'neotree-mode)
  ;; (add-to-list 'evil-emacs-state-modes 'xref-mode)
  ;; (add-to-list 'evil-emacs-state-modes 'mingus-browse-mode)
  ;; (add-to-list 'evil-emacs-state-modes 'mingus-playlist-mode)
  (evil-set-undo-system 'undo-tree)
  ;; This is how you "disable" evil-mode for certain modes
  (evil-set-initial-state 'epa-key-list-mode 'emacs)
  (evil-mode)
  ;; This is needed for evil jump to remember python-nav-backward-up-list
  (evil-add-command-properties #'python-nav-backward-up-list :jump t)
  )

;; Increment and decrement numbers
(use-package evil-numbers
  :ensure t
  :bind (("C-c +" . evil-numbers/inc-at-pt)
         ("C-c -" . evil-numbers/dec-at-pt)))

(use-package evil-surround
  :after evil
  :ensure t
  :config
  (global-evil-surround-mode 1))

(use-package evil-collection
  :delight
  :after evil
  :ensure t
  :config
  (evil-collection-init))

"Helm/Ivy"

;; Example configuration for Consult
(use-package consult
  ;; Replace bindings. Lazily loaded by `use-package'.
  :bind (;; C-c bindings in `mode-specific-map'
         ("C-c M-x" . consult-mode-command)
         ("C-c h" . consult-history)
         ("C-c k" . consult-kmacro)
         ;; ("C-c m" . consult-man)
         ("C-c i" . consult-info)
         ([remap Info-search] . consult-info)
         ;; C-x bindings in `ctl-x-map'
         ("C-x M-:" . consult-complex-command)     ;; orig. repeat-complex-command
         ("C-x b" . consult-buffer)                ;; orig. switch-to-buffer
         ("C-x 4 b" . consult-buffer-other-window) ;; orig. switch-to-buffer-other-window
         ("C-x 5 b" . consult-buffer-other-frame)  ;; orig. switch-to-buffer-other-frame
         ("C-x t b" . consult-buffer-other-tab)    ;; orig. switch-to-buffer-other-tab
         ("C-x r b" . consult-bookmark)            ;; orig. bookmark-jump
         ("C-x p b" . consult-project-buffer)      ;; orig. project-switch-to-buffer
         ;; Custom M-# bindings for fast register access
         ("M-#" . consult-register-load)
         ("M-'" . consult-register-store)          ;; orig. abbrev-prefix-mark (unrelated)
         ("C-M-#" . consult-register)
         ;; Other custom bindings
         ("M-y" . consult-yank-pop)                ;; orig. yank-pop
         ;; M-g bindings in `goto-map'
         ("M-g e" . consult-compile-error)
         ("M-g r" . consult-grep-match)
         ("M-g f" . consult-flymake)               ;; Alternative: consult-flycheck
         ("M-g g" . consult-goto-line)             ;; orig. goto-line
         ("M-g M-g" . consult-goto-line)           ;; orig. goto-line
         ("M-g o" . consult-outline)               ;; Alternative: consult-org-heading
         ("M-g m" . consult-mark)
         ("M-g k" . consult-global-mark)
         ("M-g i" . consult-imenu)
         ("M-g I" . consult-imenu-multi)
         ;; M-s bindings in `search-map'
         ("M-s d" . consult-find)                  ;; Alternative: consult-fd
         ("M-s c" . consult-locate)
         ("M-s g" . consult-grep)
         ("M-s G" . consult-git-grep)
         ("M-s r" . consult-ripgrep)
         ("M-s l" . consult-line)
         ("M-s L" . consult-line-multi)
         ("M-s k" . consult-keep-lines)
         ("M-s u" . consult-focus-lines)
         ;; Isearch integration
         ("M-s e" . consult-isearch-history)
         :map isearch-mode-map
         ("M-e" . consult-isearch-history)         ;; orig. isearch-edit-string
         ("M-s e" . consult-isearch-history)       ;; orig. isearch-edit-string
         ("M-s l" . consult-line)                  ;; needed by consult-line to detect isearch
         ("M-s L" . consult-line-multi)            ;; needed by consult-line to detect isearch
         ;; Minibuffer history
         :map minibuffer-local-map
         ("M-s" . consult-history)                 ;; orig. next-matching-history-element
         ("M-r" . consult-history))                ;; orig. previous-matching-history-element

  ;; The :init configuration is always executed (Not lazy)
  :init

  ;; Tweak the register preview for `consult-register-load',
  ;; `consult-register-store' and the built-in commands.  This improves the
  ;; register formatting, adds thin separator lines, register sorting and hides
  ;; the window mode line.
  (advice-add #'register-preview :override #'consult-register-window)
  (setq register-preview-delay 0.5)

  ;; Use Consult to select xref locations with preview
  (setq xref-show-xrefs-function #'consult-xref
        xref-show-definitions-function #'consult-xref)

  ;; Configure other variables and modes in the :config section,
  ;; after lazily loading the package.
  :config

  ;; Optionally configure preview. The default value
  ;; is 'any, such that any key triggers the preview.
  ;; (setq consult-preview-key 'any)
  ;; (setq consult-preview-key "M-.")
  ;; (setq consult-preview-key '("S-<down>" "S-<up>"))
  ;; For some commands and buffer sources it is useful to configure the
  ;; :preview-key on a per-command basis using the `consult-customize' macro.
  (consult-customize
   consult-theme :preview-key '(:debounce 0.2 any)
   consult-ripgrep consult-git-grep consult-grep consult-man
   consult-bookmark consult-recent-file consult-xref
   consult-source-bookmark consult-source-file-register
   consult-source-recent-file consult-source-project-recent-file
   ;; :preview-key "M-."
   :preview-key '(:debounce 0.4 any))

  ;; Optionally configure the narrowing key.
  ;; Both < and C-+ work reasonably well.
  (setq consult-narrow-key "<") ;; "C-+"

  ;; Optionally make narrowing help available in the minibuffer.
  ;; You may want to use `embark-prefix-help-command' or which-key instead.
  ;; (keymap-set consult-narrow-map (concat consult-narrow-key " ?") #'consult-narrow-help)
)

;; Enable Vertico.
(use-package vertico
  :custom
  (vertico-preselect 'first)
  ;; (vertico-scroll-margin 0) ;; Different scroll margin
  ;; (vertico-count 20) ;; Show more candidates
  ;; (vertico-resize t) ;; Grow and shrink the Vertico minibuffer
  ;; (vertico-cycle t) ;; Enable cycling for `vertico-next/previous'

  ;; Enable context menu. `vertico-multiform-mode' adds a menu in the minibuffer
  ;; to switch display modes.
  (context-menu-mode t)
  ;; Support opening new minibuffers from inside existing minibuffers.
  (enable-recursive-minibuffers t)
  ;; Hide commands in M-x which do not work in the current mode.  Vertico
  ;; commands are hidden in normal buffers. This setting is useful beyond
  ;; Vertico.
  (read-extended-command-predicate #'command-completion-default-include-p)
  ;; Do not allow the cursor in the minibuffer prompt
  (minibuffer-prompt-properties
   '(read-only t cursor-intangible t face minibuffer-prompt))
  :init
  (vertico-mode))

(use-package embark-consult
  :hook (embark-collect-mode . consult-preview-at-point-mode))

"Development"

(add-hook 'prog-mode-hook #'flyspell-prog-mode)
;; (add-hook 'prog-mode-hook #'display-line-numbers-mode)
;; (add-hook 'prog-mode-hook #'flymake-mode)

(use-package direnv
 :config
 (direnv-mode))

(use-package realgud)

(use-package dape)

(use-package display-line-numbers
  :custom
  (display-line-numbers-type 'visual)
  :config
  (global-display-line-numbers-mode)
  )

(use-package breadcrumb
  :config (breadcrumb-mode))

;; (use-package company
;;   :ensure t
;;   :delight
;;   :hook (after-init . global-company-mode))

(use-package orderless
  :custom
  ;; (orderless-style-dispatchers '(orderless-affix-dispatch))
  ;; (orderless-component-separator #'orderless-escapable-split-on-space)
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil) ;; Disable defaults, use our settings
  (completion-pcm-leading-wildcard t)
  ) ;; Emacs 31: partial-completion behaves like substring

(use-package corfu
  :init
  (global-corfu-mode)
  :custom
  (tab-always-indent 'complete))

(use-package cape
  ;; Bind prefix keymap providing all Cape commands under a mnemonic key.
  ;; Press C-c i ? to for help.
  :bind ("M-p" . cape-prefix-map) ;; Alternative key: M-<tab>, M-p, M-+
  ;; Alternatively bind Cape commands individually.
  ;; :bind (("C-c p d" . cape-dabbrev)
  ;;        ("C-c p h" . cape-history)
  ;;        ("C-c p f" . cape-file)
  ;;        ...)
  :init
  ;; Add to the global default value of `completion-at-point-functions' which is
  ;; used by `completion-at-point'.  The order of the functions matters, the
  ;; first function returning a result wins.  Note that the list of buffer-local
  ;; completion functions takes precedence over the global list.
  (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  (add-hook 'completion-at-point-functions #'cape-elisp-block)
  ;; (add-hook 'completion-at-point-functions #'cape-history)
  ;; ...)
  )

(use-package projectile
  :ensure t
  :custom
  ;; (projectile-indexing-method 'native)
  (projectile-project-search-path '("~/code" "~/other-code"))
  (projectile-run-use-comint-mode t)
  :delight
  :config
  (define-key projectile-mode-map (kbd "s-p") 'projectile-command-map)
  (define-key projectile-mode-map (kbd "C-c p") 'projectile-command-map)
  (projectile-discover-projects-in-search-path)
  (projectile-mode +1))

"BASH"

(use-package shfmt
  :hook
  (sh-mode . shfmt-on-save-mode))

"LUA"

(use-package lua-mode)

"Helm/Ivy projectile"

(use-package eldoc
  :ensure t
  :delight
  :hook (emacs-lisp-mode . eldoc-mode))

(use-package which-key
  :ensure t
  :delight
  :config (which-key-mode))

(use-package flycheck-mypy)

(use-package flycheck-eglot
  :ensure t
  :after (flycheck eglot)
  :config
  (global-flycheck-eglot-mode 1))

(use-package flycheck
  :ensure t
  :delight
  ;; :custom
  ;; (flycheck-gcc-language-standard  "c++17")
  ;; (flycheck-clang-language-standard "c++17")
  :config
  ;; (flycheck-add-mode 'proselint 'latex-mode)
  (global-flycheck-mode))

(defun project-find-go-module (dir)
  (when-let* ((root (locate-dominating-file dir "go.mod")))
    (cons 'go-module root)))

(use-package eglot
  :hook ;; (prog-mode . lsp)
  (c-mode-common . eglot-ensure)
  (cuda-mode . eglot-ensure)
  (python-base-mode . eglot-ensure)
  (sh-mode . eglot-ensure)
  (go-mode . eglot-ensure)
  (rustic-mode . eglot-ensure)
  ;; (flycheck-mode . (lambda ()
  ;;                    (flycheck-add-next-checker 'eglot 'python-pylint)
  ;;                    (flycheck-add-next-checker 'eglot 'python-flake8)
  ;;                    (flycheck-add-next-checker 'python-pylint 'python-mypy)))
  :config
  (require 'project)

  (cl-defmethod project-root ((project (head go-module)))
    (cdr project))

  (add-hook 'project-find-functions #'project-find-go-module)
)

(use-package yasnippet-snippets :ensure t)

(use-package yasnippet :ensure t
  :delight yas-minor-mode
  :config
  ;; (dolist (fun '(yas-load-directory
  ;;                yas--load-directory-1
  ;;                yas--load-directory-2
  ;;                yas--load-snippet-dirs
  ;;                yas-reload-all
  ;;                yas--load-pending-jits))
  ;;   (trace-function fun))
  (yas-global-mode 1))

"Development - C/C++"

(use-package clang-format
  :hook
  (c-mode-common . clang-format-on-save-mode))

(use-package cmake-mode
  :ensure t)

;; (use-package dap-mode
;;   ;; :custom
;;   ;; (dap-auto-configure-mode t "Automatically configure dap.")
;;   ;; (dap-auto-configure-features
;;   ;;  '(sessions locals breakpoints expressions tooltip)  "Remove the button panel in the top.")
;;   :config
;;   (require 'dap-cpptools)
;;   (require 'dap-gdb-lldb)
;;   (require 'dap-python)
;;   (setq dap-python-debugger 'debugpy)
;;   ;; (dap-ui-mode 1)
;;   ;; (add-hook 'dap-stopped-hook
;;   ;;           (lambda (arg) (call-interactively #'dap-hydra)))
;;   :bind (("<f5>" . dap-debug)
;;          ("C-<f5>" . dap-continue)
;;          ("C-<f6>" . dap-next)
;;          ("C-<f7>" . dap-step-in)
;;          ("C-<f8>" . dap-step-out))
;;   )

(use-package google-c-style
  :ensure t
  :hook ((c-mode-common . google-set-c-style)
         (c-mode-common . google-make-newline-indent)))

(use-package c-eldoc
  :ensure t
  :hook (c-mode-common . c-turn-on-eldoc-mode))

;; (use-package cuda-mode :ensure t)

"Development - Java"

;; (use-package lsp-java :ensure t)

"Development - Rust"

(use-package rust-mode
  :init (setq rust-mode-treesitter-derive t))

(use-package rustic
  :after (rust-mode)
  :custom
  (rustic-format-trigger 'on-save)
  (rustic-lsp-client 'eglot)
  ;; (rustic-lsp-setup-p nil)
  :hook
  (rustic-mode . (lambda () (setq buffer-save-without-query t)))
  )

"Development - Go"

(use-package go-projectile)

(use-package go-mode
  :config
  ;; (setq gofmt-command "goimports")
  (add-hook 'before-save-hook 'gofmt-before-save))

"Development - Zig"

(use-package zig-mode)

"Development - R"

(use-package ess :ensure t)

"Development - Python"

(use-package python-black
  :ensure t
  :demand t
  :after python
  :hook (python-base-mode . python-black-on-save-mode))

(use-package python-isort
  :hook (python-base-mode . python-isort-on-save-mode))

(defun remove-py-isort-hook ()
  (interactive)
  (remove-hook 'before-save-hook #'python-isort-on-save-mode))

;; (use-package pet
;;   :hook
;;   (python-base-mode . pet-mode))

(use-package sphinx-mode
  :ensure t
  :hook (python-base-mode . sphinx-doc-mode))

(use-package sphinx-doc
  :ensure t
  :hook (python-base-mode . sphinx-doc-mode))

(use-package cython-mode)

(use-package flycheck-cython)

"Development - Science"

(use-package haskell-mode)

;; (use-package ein :ensure t)

(use-package ob-sagemath :ensure t)

;; (use-package sage-shell-mode
;;   :ensure t
;;   ;; :config
;;   ;; Run SageMath by M-x run-sage instead of M-x sage-shell:run-sage
;;   ;; (sage-shell:define-alias)

;;   ;; Turn on eldoc-mode in Sage terminal and in Sage source files
;;   ;; (add-hook 'sage-shell-mode-hook #'eldoc-mode)
;;   ;; (add-hook 'sage-shell:sage-mode-hook #'eldoc-mode)
;;   )

(use-package docker
  :ensure t
  :bind ("C-c d" . docker))

(use-package dockerfile-mode :ensure t)

"Latex"

(use-package auctex
  :hook
  (LaTeX-mode . flyspell-mode)
  (LaTeX-mode . prettify-symbols-mode)
  (LaTeX-mode . outline-minor-mode)
  :custom
  (prettify-symbols-unprettify-at-point t)
  )

(use-package cdlatex
  :ensure t
  :hook (LaTeX-mode . cdlatex-mode)
  :init
  (setq cdlatex-math-symbol-alist
        '((?: ("\\cdots" "\\ldots" "\\vdots")))))

"org"

;; (let (
;;       ;; (dirs (directory-files "~vatai/org"))
;;       ;; (dirs (file-expand-wildcards "~/org/*.org"))
;;       (dirs (buffer-list))
;;       )
;;   (dolist (var dirs)
;;     (let ((org-buffer-p (string-suffix-p ".org" (format "%s" var))))
;;       (if org-buffer-p
;;           (message (format "%s %s" var org-buffer-p))))))

(defun my/org-capture-travel-fiscal-year ()
  "Return a marker for the current Japanese fiscal year in trips.org."
  (let* ((now (decode-time))
         (month (nth 4 now))
         (year (nth 5 now))
         (fiscal-year (if (< month 4) (1- year) year))
         (heading (format "FY%d" fiscal-year)))
    ;; A function capture target must leave its destination buffer current.
    (find-file (expand-file-name "~/org/trips.org"))
    (widen)
    (goto-char (point-min))
    (let ((fiscal-year-marker
           (org-find-exact-headline-in-buffer heading)))
      (if fiscal-year-marker
          (goto-char fiscal-year-marker)
        (goto-char (point-max))
        (unless (bolp) (insert "\n"))
        (insert "* " heading "\n")
        (forward-line -1)))))

(defvar my/blog-post-name nil)

(defun my/blog-post-path ()
  (let* ((date (format-time-string "%Y-%m-%d"))
         (query (format "FILENAME? (%s-FILENAME.md) " date)))
    (setq my/blog-post-name (read-string query))
    (expand-file-name
     (format "%s-%s.md" date my/blog-post-name)
     "~/code/vatai.github.io/_drafts/")))

(use-package org
  :hook ((after-init . org-agenda-list)
         (org-mode . turn-on-org-cdlatex)
         (org-mode . flyspell-mode))
  :custom
  ;; BEGIN [from custom]
  (org-image-actual-width nil)
  (org-agenda-clockreport-parameter-plist
   (quote (:link t :maxlevel 10 :fileskip0 t :compact t :stepskip0 t)))
  (org-agenda-files (quote ("~/org/" "~/org/current")))
  (org-agenda-custom-commands
   '(("n" "Agenda and all TODOs" ((agenda "" nil) (alltodo "" nil)) nil)
     ("N" "Next tasks" todo "NEXT" nil)
     ("q" "Dailies (work)" tags "+work"
      ((org-agenda-files '("~/org/roam/daily"))))
     ("r" "Last two weeks" agenda ""
      ((org-agenda-span 15)
       (org-agenda-start-day "-14d")))))
  (org-babel-load-languages
   (quote
    ((emacs-lisp . t)
     (C . t)
     (R . t)
     (shell . t)
     (maxima . t)
     (sql . t)
     (dot . t)
     (latex . t)
     (haskell . t)
     (octave . t)
     (python . t)
     (ditaa . t)
     (mermaid . t)
     (plantuml . t)
     (sqlite . t))))
  (org-capture-templates
   (quote
    (("p" "Protocol" entry
      (file+headline "~/org/capture.org" "Inbox")
      "* %^{Title}\nSource: %u, %c\n #+BEGIN_QUOTE\n%i\n#+END_QUOTE\n\n\n%?")
     ("L" "Protocol Link" entry
      (file+headline "~/org/capture.org" "Inbox")
      "* %? [[%:link][%:description]] \nCaptured On: %U")
     ("v" "Travel" entry
      (function my/org-capture-travel-fiscal-year)
      "** %^{Event}\n:PROPERTIES:\n:id:      %\\1\n:END:\n*** Registration\n:PROPERTIES:\n:price:      0.0\n:END:\n- website: %?\n- dates: %^{From}t--%^{To}t\n*** Travel\n**** airfare\n:PROPERTIES:\n:price:      0.0\n:END:\n**** hotel\n:PROPERTIES:\n:price:      0.0\n:END:\n**** daily\n:PROPERTIES:\n:price:      0.0\n:END:\n"
      :immediate-finish t
      :jump-to-captured t)
     ("r" "Remember" entry
      (file+headline "~/org/capture.org" "Remember")
      "* %T: %?\n")
     ("t" "Todo" entry
      (file+headline "~/org/capture.org" "Tasks")
      "* TODO %?\nSCHEDULED: %t\n"
      :prepend t
      :immediate-finish t
      :jump-to-captured t)
     ("b" "Blog post" plain
      (file my/blog-post-path)
      "---\nlayout: post\ntitle: \"%(identity my/blog-post-name)\"\ndate: %<%Y-%m-%d %H:%M:%S %z>\ncategories: %^{Categories}\nusemathjax: true\n---\n\n%?"
      :jump-to-captured t)
     ("m" "Meeting/appointment" entry
      (file "~/org/meetings.org")
      "* TODO %?\n  SCHEDULED: %T\n"))))
  (org-clock-persist (quote history))
  (org-confirm-babel-evaluate nil)
  (org-default-notes-file "~/org/capture.org")
  (org-ditaa-eps-jar-path "/usr/share/java/ditaa-eps/DitaaEps.jar")
  (org-ditaa-jar-path "/usr/share/java/ditaa/ditaa-0_10.jar")
  (org-file-apps
   (quote
    ((auto-mode . emacs)
     ("\\.mm\\'" . default)
     ("\\.x?html?\\'" . default)
     ("\\.pdf\\'" . "setsid -w xdg-open %s"))))
  (org-hide-emphasis-markers t)
  (org-journal-dir "~/org/journal/")
  (org-latex-default-packages-alist
   '(("AUTO" "inputenc" t
      ("pdflatex"))
     ("T1" "fontenc" t
      ("pdflatex"))
     ("" "graphicx" t nil)
     ("" "longtable" nil nil)
     ("" "wrapfig" nil nil)
     ("" "rotating" nil nil)
     ("normalem" "ulem" t nil)
     ("" "amsmath" t nil)
     ("" "textcomp" t nil)
     ("" "amssymb" t nil)
     ("" "capt-of" nil nil)
     ("" "hyperref" nil nil)))
  (org-latex-listings (quote minted))
  (org-latex-packages-alist (quote (("" "minted" nil) ("" "booktabs" nil))))
  (org-latex-pdf-process
   (quote
    ("latexmk -pdflatex='%latex -shell-escape -bibtex -interaction nonstopmode' -pdf -f  %f -output-directory=%o")))
  (org-preview-latex-default-process (quote dvisvgm))
  (org-use-property-inheritance (quote ("NOWEB-REF")))
  ;; END [from custom]
  (org-plantuml-jar-path "/usr/share/java/plantuml/plantuml.jar")
  (org-agenda-archives-mode nil)
  (org-agenda-skip-comment-trees nil)
  (org-agenda-skip-function nil)
  (org-agenda-start-with-log-mode t)
  (org-agenda-span 'day)
  (org-catch-invisible-edits 'show-and-error)
  (org-enforce-todo-dependencies t)
  (org-habit-show-habits-only-for-today nil)
  (org-log-into-drawer t)
  (org-mobile-directory "~/.mobileorg")
  (org-outline-path-complete-in-steps nil)
  (org-refile-allow-creating-parent-nodes 'confirm)
  (org-refile-targets '((org-agenda-files :maxlevel . 3)))
  (org-refile-use-outline-path t)
  (org-babel-latex-preamble (lambda (_) "\\documentclass[preview]{standalone}\n"))
  ;; (org-completion-use-ido nil) ;; Doesn't work (from https://emacs.stackexchange.com/questions/14535/how-can-i-use-helm-with-org-refile)
  ;; (org-tag-alist '(("@work" . ?w) ("@home" . ?h) ("laptop" . ?l)))

  :config
  (add-to-list 'org-modules 'org-habit)
  (add-to-list 'org-modules 'org-protocol)
  (add-to-list 'org-modules 'org-tempo)
  (org-clock-persistence-insinuate)

  ;; Exporting
  (require 'ox-latex)

  ;; Keybindings
  (global-set-key "\C-cl" 'org-store-link)
  (global-set-key "\C-ca" 'org-agenda)
  (global-set-key "\C-cc" 'org-capture)
  (global-set-key "\C-cb" 'org-switchb)
  (define-key global-map "\C-cc" 'org-capture)

  (add-to-list
   'org-latex-classes
   '("letter"
     "\\documentclass{letter}"
     ("\\section{%s}" . "\\section*{%s}")
     ("\\subsection{%s}" . "\\subsection*{%s}")
     ("\\subsubsection{%s}" . "\\subsubsection*{%s}")))
  ;; (org-babel-do-load-languages
  ;;  'org-babel-load-languages
  ;;  '((python . t)))
  ;; This code makes marking of code-snippets as bellow possible:
  ;;
  ;; #+BEGIN_SRC python :exports none
  ;;   {{{print('hello')}}}
  ;;   print('hi')
  ;; #+END_SRC

  ;; BEGIN: in the zone
  (defvar in-the-zone-image "~/Sync/Work/zone.png"
    "The location of zone.png.")
  (defvar in-the-zone-process nil
    "Holds the process object for feh.")
  (defun in-the-zone-clock-in ()
    "Start feh to display zone.png when clocking in."
    (interactive)
    (when (null in-the-zone-process)
      (let ((feh-command
             (list
              "feh"
              "*feh*"
              "feh"
              "--zoom" "200"
              "--geometry" "-0+0"
              "-x"
              "--xinerama-index" "1"
              (expand-file-name in-the-zone-image))))
        (setq in-the-zone-process (apply 'start-process feh-command)))))
  (defun in-the-zone-clock-out ()
    "Kill the feh process when clocking out."
    (interactive)
    (when (process-live-p in-the-zone-process)
      (kill-process in-the-zone-process)
      (setq in-the-zone-process nil)))

  ;; Add the functions to the respective hooks
  ;; (add-hook 'org-clock-in-hook #'in-the-zone-clock-in)
  ;; (add-hook 'org-clock-out-hook #'in-the-zone-clock-out)
  ;; END: in the zone

  (require 'ox)
  (defun org-html-add-mark-tag (src backend _info)
    (when (org-export-derived-backend-p backend 'html)
      (replace-regexp-in-string "{{{\\([^\n]+\\)}}}" "<mark>\\1</mark>"
                                src)))
  (add-to-list 'org-export-filter-src-block-functions
               'org-html-add-mark-tag))  ;; end of org

(use-package org-fragtog
  :hook (org-mode . org-fragtog-mode))

(use-package ob-rust
  :ensure t)

(use-package ox-gfm
  :ensure t
  :after (org))

(use-package ob-mermaid
  :after (org)
  :custom (ob-mermaid-cli-path "mmdc"))

(use-package org-re-reveal
  :after (org)
  :custom (org-re-reveal-root "file:///home/vatai/.local/reveal.js"))

(use-package org-roam :ensure t
  :init
  (setq org-roam-v2-ack t)
  :custom
  (org-roam-directory "~/org/roam")
  (org-roam-completion-everywhere t)
  (org-roam-node-display-template
   (concat "${title} " (propertize "${tags}" 'face 'org-tag)))
  (org-roam-capture-templates
   '(("d" "default" plain "#+filetags: stub\n"
      :target (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
      :unnarrowed t)
     ("r" "bibliography reference" plain "#+filetags: :paper:\n\n- keywords :: %^{keywords}\n- pdf :: [[file:%^{file}]]\n\n* %^{title}\n  :PROPERTIES:\n  :ROAM_REF: %^{citekey}\n  :URL: %^{url}\n  :AUTHOR: %^{author-or-editor}\n  :NOTER_DOCUMENT: %^{file}\n  :NOTER_PAGE:\n  :END:\n"
      :target (file+head "references/${citekey}.org" "#+title: ${title}\n")
      :unnarrowed t)))
  ;; for dailies
  (org-roam-dailies-capture-templates
   '(
     ("w" "work" entry nil
      :target (file+head+olp "~/org/%<%Y>.org"
                             "#+title: Year %<%Y>"
                             ("Work" "%<%B>" "Week %<%U>" "<%<%Y-%m-%d> %<%a>>"))
      :unnarrowed t
      :immediate-finish t
      :jump-to-captured t
      :tree-type week
      )
     ("d" "daily" checkitem (file "templates/daily.org")
      :target (file+head+olp "%<%Y>.org"
                             "#+title: Year %<%Y>"
                             ("Daily" "%<%B>" "Week %<%U>" "<%<%Y-%m-%d> %<%a>>"))
      :unnarrowed t
      :immediate-finish t
      :jump-to-captured t
      :tree-type week
      )
     ))
  ;; for roam-ref protocol
  (org-roam-capture-ref-templates
   '(("r" "roam-protocol" plain "#+filetags: web stub\n\n${body}\n"
      :target (file+head "webpages/${slug}.org" "#+title: ${title}\n")
      :unnarrowed t)))
  :bind (
         ("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n g" . org-roam-ui-mode)
         ("C-c n i" . org-roam-node-insert)
         ("C-c n I" . org-roam-node-insert-immediate)
         ("C-c n c" . org-roam-capture)
         ("C-c n b" . ivy-bibtex)
         ;; Dailies
         ("C-c n j" . org-roam-dailies-capture-today)
         ("C-c n d" . org-roam-dailies-capture-date)
         ("s-w" . (lambda () (interactive) (org-roam-dailies-capture-today nil "w")))
         ("s-d" . (lambda () (interactive) (org-roam-dailies-capture-today nil "d")))
         )
  :config
  (org-roam-db-autosync-mode)
  (add-to-list 'display-buffer-alist
               '("\\*org-roam\\*"
                 (display-buffer-in-side-window)
                 (side . right)
                 (slot . 0)
                 (window-width . 0.33)
                 (window-parameters . ((no-other-window . t)
                                       (no-delete-other-windows . t)))))
  (defun org-roam-node-insert-immediate (arg &rest args)
    "Insert an org-roam mode without opening its buffer."
    (interactive "P")
    (let* ((args (cons arg args))
           (template (copy-sequence (car org-roam-capture-templates)))
           ;; (target (plist-get template :target))
           ;; (new-text (caddr target))
           ;; (new-target (append (butlast target) (list new-text)))
           ;; (new-template (plist-put template :target new-target))
           (org-roam-capture-templates
            (list (append template '(:immediate-finish t)))))
      (message "%s" org-roam-capture-templates)
      (apply #'org-roam-node-insert args)))
  ;; From: https://dev.to/devteam/resolving-an-unable-to-resolve-link-error-for-org-mode-in-emacs-2n1f
  ;;
  ;; I encountered the following message when attempting
  ;; to export data:
  ;;
  ;; "org-export-data: Unable to resolve link: FILE-ID"
  (defun my/force-org-rebuild-cache ()
    "Rebuild the `org-mode' and `org-roam' cache."
    (interactive)
    (org-id-update-id-locations)
    ;; Note: you may need `org-roam-db-clear-all'
    ;; followed by `org-roam-db-sync'
    (org-roam-db-clear-all)
    (org-roam-db-sync)
    (org-roam-update-org-id-locations))
  ;; If using org-roam-protocol
  (org-roam-db-autosync-mode)
  (require 'org-roam-protocol))

(use-package org-roam-bibtex :ensure t
  :delight
  :custom
  (orb-roam-ref-format 'org-ref-v3)
  (orb-preformat-keywords
   '("citekey" "title" "url" "author-or-editor" "keywords" "file"))
  (orb-process-file-keyword t)
  (orb-attached-file-extensions '("pdf"))
  :config
  (require 'org-ref)
  (org-roam-bibtex-mode))

(use-package org-roam-ui :ensure t)

(use-package djvu)

(use-package nov :ensure t)

(use-package pdf-tools :ensure t
  :init
  (pdf-loader-install)
  :config
  (pdf-view-roll-minor-mode)
  ;; :custom
  ;; (pdf-annot-activate-created-annotations t)
  ;; Disable swiper
  ;; (define-key pdf-view-mode-map (kbd "C-s") 'isearch-forward)
  :hook (pdf-view-mode . pdf-view-auto-slice-minor-mode)
  )

(use-package org-noter
  :ensure t
  :bind (("C-c n n" . org-noter))
  :custom (org-noter-notes-search-path '("~/Sync/zotero-data/pdfs"))
  )

(use-package org-pomodoro
  :ensure t
  :bind (("C-c n p" . org-pomodoro))
  :custom
  ;; "/usr/share/sounds/freedesktop/stereo/service-logout.oga")
  (org-pomodoro-finished-sound "~/Sync/sounds/uhoh.wav")
  (org-pomodoro-finished-sound-args "--volume=40000")
  ;; "/usr/share/sounds/freedesktop/stereo/service-logout.oga")
  (org-pomodoro-short-break-sound "~/Sync/sounds/uhoh.wav")
  (org-pomodoro-finished-sound-args "--volume=40000")
  ;;
  (org-pomodoro-long-break-sound "~/Sync/sounds/bell.wav")
  (org-pomodoro-long-break-sound-args "--volume=30000")
  ;;
  (org-pomodoro-audio-player "/usr/bin/paplay")
  :config
  (add-hook 'org-pomodoro-finished-hook
            (lambda ()
              (notifications-notify
               :title "Pomodoro end!"
               :body "org-pomodoro <b>finished</b>.")))
  (add-hook 'org-pomodoro-break-finished-hook
            (lambda ()
              (notifications-notify
               :title "Break end!"
               :body "Time for a new pomodoro!!!"))))

;; (use-package visual-fill-column :ensure t)

;; (defun vatai/org-present-prepare-slide (buffer-name heading)
;;   ;; Show only top-level headlines
;;   (org-overview)

;;   ;; Unfold the current entry
;;   (org-show-entry)

;;   ;; Show only direct subheadings of the slide but don't expand them
;;   (org-show-children)
;;   )

(defun vatai/org-present-start ()
  ;; Tweak font sizes
  (setq-local face-remapping-alist '((default (:height 1.8) variable-pitch)
                                     (header-line (:height 0.7) variable-pitch)
                                     (org-document-title (:height 2.75) org-document-title)
                                     (org-code (:height 1.55) org-code)
                                     (org-verbatim (:height 1.55) org-verbatim)
                                     (org-block (:height 1.25) (org-block fixed-pitch))
                                     (org-block-begin-line (:height 0.7) org-block)
                                     (org-block-end-line default)))

  (display-line-numbers-mode -1)
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme 'monokai t)
  ;; Set a blank header line string to create blank space at the top
  (setq header-line-format " ")

  ;; Display inline images automatically
  (org-link-preview-region)

  ;; Center the presentation and wrap lines
  (visual-fill-column-mode 1)
  (visual-line-mode 1))

(defun vatai/org-present-end ()
  ;; Reset font customizations
  (setq-local face-remapping-alist '())
  (display-line-numbers-mode t)

  ;; Clear the header line string so that it isn't displayed
  (setq header-line-format nil)

  ;; Stop displaying inline images
  (org-link-preview-clear)

  ;; Stop centering the document
  (visual-fill-column-mode 0)
  (visual-line-mode 0))

(use-package org-present
  ;; :init
  ;; (add-hook 'org-present-after-navigate-functions #'vatai/org-present-prepare-slide)
  :custom
  (visual-fill-column-width 120)
  (visual-fill-column-center-text t)
  :hook ((org-present-mode . vatai/org-present-start)
         (org-present-mode-quit . vatai/org-present-end)))

;; (use-package org-drill)

(defun set-adjusted-org-format-latex-scale (scale)
  "Set SCALE but adjust it to the default font size."
  (let ((new-scale (* scale 0.5)))
    (plist-put org-format-latex-options :scale new-scale)))

;; scale latex fragments
(plist-put org-format-latex-options :scale 1.3)
(defun update-org-latex-fragments ()
  "Hook to sync latex fragments and text scale."
  (when (derived-mode-p 'org-mode)
    ;; (org-latex-preview '(64)) ;; clear all frags
    (let ((scale (expt text-scale-mode-step text-scale-mode-amount)))
      (plist-put org-format-latex-options :scale (* (max 1.5 (* 1.3 scale))  1.3)))
    ;; (org-latex-preview '(16))
    ))
(add-hook 'text-scale-mode-hook 'update-org-latex-fragments)

(use-package oauth2 :ensure t)

(use-package org-caldav
  :ensure t
  :after (org oauth2)
  :custom
  (org-caldav-url 'google)
  ;; (org-caldav-inbox "~/org/gcal.org")
  (org-icalendar-timezone "UTC")
  (plstore-cache-passphrase-for-symmetric-encryption t))

(use-package evil-org
  :ensure t
  :delight
  :demand
  :after evil org
  :hook ((org-mode . evil-org-mode))
  :config
  (require 'evil-org-agenda)
  (evil-org-agenda-set-keys))

"Helm/Ivy org"

;; (use-package helm-org
;;   :after helm org
;;   :ensure t)

"Bling - Appearance"

(use-package rainbow-mode
  :config (rainbow-mode))

;; fonts
(add-to-list 'default-frame-alist
             '(font . "Iosevka Term Light"))
(set-face-attribute 'default nil :family "Iosevka Term Light")
(set-face-attribute 'variable-pitch nil :family "Iosevka Aile")

;; Fix for themes which keep the line number the same
(custom-set-faces
 ;; '(auto-dim-other-buffers-hide ((t (:background "11f" :foreground "11f"))))
 '(line-number ((t (:inherit default))))
 '(line-number-current-line ((t (:inherit default)))))

;; (load "~/.emacs.d/sanity.el")
;; (load "~/.emacs.d/elegance.el")

(use-package evangelion-theme)
(use-package solarized-theme)
(use-package monokai-theme)
(use-package color-theme-sanityinc-tomorrow)
(use-package gruvbox-theme)
(use-package faff-theme)
(use-package moe-theme)
(use-package base16-theme)
;; (use-package color-theme-sanityinc-solarized)

;; (defconst dynamic-theme-dark-theme 'sanityinc-solarized-dark)
;; (defconst dynamic-theme-light-theme 'sanityinc-solarized-light)

;; (defconst dynamic-theme-light-theme 'solarized-light)
;; (defconst dynamic-theme-dark-theme 'solarized-dark-high-contrast)

(defconst dynamic-theme-light-theme 'leuven)
(defconst dynamic-theme-dark-theme 'modus-vivendi)

;; (defconst dynamic-theme-light-theme 'solarized-gruvbox-light)
;; (defconst dynamic-theme-dark-theme 'monokai)

;; (defconst dynamic-theme-light-theme 'modus-operandi-tinted)
;; (defconst dynamic-theme-dark-theme 'evangelion)

;; (defconst dynamic-theme-light-theme 'faff)
;; (defconst dynamic-theme-dark-theme 'gruvbox-dark-medium)

;; (defconst dynamic-theme-light-theme 'base16-emil)
;; (defconst dynamic-theme-light-theme 'base16-solarized-light)
;; (defconst dynamic-theme-light-theme 'base16-atelier-dune-light)
;; (defconst dynamic-theme-light-theme 'base16-penumbra-light)
;; (defconst dynamic-theme-light-theme 'base16-still-alive)
;; (defconst dynamic-theme-light-theme 'base16-unikitty-light)
;; (defconst dynamic-theme-dark-theme 'base16-standardized-dark)
;; (defconst dynamic-theme-dark-theme 'base16-primer-dark)
;; (defconst dynamic-theme-dark-theme 'base16-precious-dark-eleven)
;; (defconst dynamic-theme-dark-theme 'base16-oxocarbon-dark)

(defun dynamic-theme-light-mode ()
  "Switch to light  mode."
  (interactive)
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme dynamic-theme-light-theme t)
  (custom-set-faces '(auto-dim-other-buffers ((t (:foreground "#777"))))))

(defun dynamic-theme-dark-mode ()
  "Switch to dark mode."
  (interactive)
  (mapc #'disable-theme custom-enabled-themes)
  (load-theme dynamic-theme-dark-theme t)
  (custom-set-faces '(auto-dim-other-buffers ((t (:foreground "#b99"))))))

;; (dynamic-theme-dark-mode)
(dynamic-theme-light-mode)

;; emoji
(bind-key "C-c C-." #'emoji-insert)

(use-package rainbow-delimiters
  :config
  (add-hook 'prog-mode-hook #'rainbow-delimiters-mode))

;; (use-package beacon
;;   :delight
;;   :custom
;;   (beacon-size 70)
;;   (beacon-color "#BB00AA")
;;   :config (beacon-mode))

(use-package all-the-icons :ensure t)
(use-package nerd-icons :ensure t)

;; (use-package all-the-icons-dired)
;; (use-package all-the-icons-nerd-fonts)
;; (use-package all-the-icons-gnus :ensure t)
;; (use-package all-the-icons-ibuffer :ensure t)

;; (use-package treemacs-icons-dired :ensure t)
;; (use-package treemacs-all-the-icons :ensure t)
;; (use-package all-the-icons-ivy-rich :ensure t)
;; (use-package all-the-icons-ivy :ensure t)
;; (use-package all-the-icons-completion :ensure t)
;; (use-package treemacs-nerd-icons :ensure t)

;; (use-package pretty-symbols :ensure t)

;; (require 'zone)
;; (zone-when-idle 120)
;; (use-package zone-nyan
;;   :custom
;;   (zone-programs (vconcat [zone-nyan] zone-programs)))

;; (use-package nyan-mode
;;   :ensure t
;;   :config (nyan-mode))

(use-package telephone-line
  :ensure t
  :custom
  ;; (telephone-line-primary-left-separator 'telephone-line-abs-left)
  ;; (telephone-line-primary-right-separator 'telephone-line-abs-right)
  (telephone-line-primary-left-separator 'telephone-line-nil)
  (telephone-line-primary-right-separator 'telephone-line-nil)
  (telephone-line-secondary-left-separator 'telephone-line-nil)
  (telephone-line-secondary-right-separator 'telephone-line-nil)
  (telephone-line-evil-use-short-tag t)
  ;; (telephone-line-center-rhs '((nil telephone-line-nyan-segment)))
  :config
  (telephone-line-mode 1))

;; (use-package fira-code-mode
;;   :ensure t
;;   :delight
;;   :hook prog-mode)

(use-package all-the-icons
  :ensure t)

(use-package all-the-icons-dired
  :ensure t
  :after (all-the-icons)
  :config (add-hook 'dired-mode-hook 'all-the-icons-dired-mode))

(use-package treemacs
  :ensure t
   :bind
  (:map global-map
        ("M-0"       . treemacs-select-window)
        ("C-x t 1"   . treemacs-delete-other-windows)
        ("C-x t t"   . treemacs)
        ("C-x t B"   . treemacs-bookmark)
        ("C-x t C-t" . treemacs-find-file)
        ("C-x t M-t" . treemacs-find-tag)))

(use-package auto-dim-other-buffers
  :config
  (auto-dim-other-buffers-mode t))

(use-package treemacs-evil
  :after treemacs evil
  :ensure t)

(use-package treemacs-magit
  :after treemacs magit
  :ensure t)

(use-package treemacs-projectile
  :after treemacs projectile
  :ensure t)

(use-package ace-window
  :custom
  (aw-scope 'frame)
  (aw-dispatch-always t)
  :config
  (custom-set-faces
   '(aw-leading-char-face ((t (:foreground "red" :height 7.0)))))
  :bind
  ("M-o" . ace-window)
  )

(use-package elcord
  :ensure t)

;; (use-package neotree
;;   :ensure t
;;   :requires (all-the-icons)
;;   :demand (all-the-icons evil-mode)
;;   :config
;;   ;; (setq neo-theme (if (display-graphic-p) 'icons 'arrow))
;;   (setq neo-theme 'icons))

;; (use-package micgoline
;;   :ensure t
;;   :requires powerline)

;; (use-package nyan-mode
;;   :ensure t
;;   :config
;;   (nyan-mode 1))

"git"

(use-package magit
  :ensure t
  :custom
  (magit-save-repository-buffers 'dontask)
  (git-commit-setup-hook 'git-commit-turn-on-flyspell)
  (git-commit-summary-max-length 50))

(use-package forge
  :after magit
  :custom (forge-add-default-bindings nil))

"email"

(use-package mu4e
  :ensure nil
  ;; use mbsync/isync for mail fetching
  :bind
  (([C-f1] . mu4e))
  :custom
  (mu4e-use-fancy-chars t)
  (mu4e-change-filenames-when-moving t)
  (mu4e-update-interval 600)
  (mu4e-headers-date-format "%F")
  (mu4e-headers-time-format "%R")
  (mu4e-attachment-dir "/tmp")
  (user-mail-address "emil.vatai@riken.jp")
  (user-full-name "Emil VATAI")
  (smtpmail-smtp-user "emil.vatai@riken.jp")
  (message-send-mail-function 'sendmail-send-it)
  (sendmail-program "/usr/bin/msmtp")
  (mail-specify-envelope-from t)
  (message-sendmail-envelope-from 'header)
  (mail-envelope-from 'header)
  ;; (smtpmail-smtp-server "outlook.office365.com")
  ;; (smtpmail-smtp-service 587)
  ;; (smtpmail-stream-type 'starttls)
  ;; (smtp-auth 'xoauth2)
  (mu4e-bookmarks
   '(
        (:name "Unread messages" :query "NOT \"maildir:/Junk Email\" AND flag:unread AND NOT flag:trashed" :key 117)
        (:name "Today's messages" :query "NOT \"maildir:/Junk Email\" AND date:today..now" :key 116)
        (:name "Last 7 days" :query "NOT \"maildir:/Junk Email\" AND date:7d..now" :hide-unread t :key 119)
     ;; (:name "Messages with images" :query "mime:image/*" :key 112))
   ))
  (mu4e-maildir-shortcuts
   '(
     (:maildir "/inbox"     :key  ?i)
     ))
  (mu4e-get-mail-command "mbsync Riken")
  (mu4e-sent-folder "/[Gmail]/Sent Mail")
  (mu4e-drafts-folder "/[Gmail]/Drafts")
  ;; (mu4e-refile-folder "/[Gmail]/All mail")
  (mu4e-trash-folder  "/[Gmail]/Trash")
  (mu4e-search-threads nil)
  (mu4e-compose-signature
   (concat
    "Emil VATAI (PhD)\n"
    "High Performance Aritificial Intelligence Systems Research Team\n"
    "RIKEN Center for Computational Science\n"
    "\n"
    "Nihonbashi 1-chome Mitsui Building, 15th floor\n"
    "1-4-1 Nihonbashi, Chuo-ku, Tokyo 103-0027, Japan\n"
    "tel: 03-6225-2473\n"))
  :hook
  ((mu4e-compose-mode . flyspell-mode)
   ;; (mu4e-headers-mode
   ;;  . (lambda ()
   ;;      (message "FooBar")
   ;;      (setq-local truncate-lines t)
   ;;      (message (format "tr lines is %s; buffer: %s" truncate-lines (buffer-name)))))
   )
  )

(use-package mu4e-alert
  :ensure t
  :requires mu4e
  :hook ((after-init . mu4e-alert-enable-notifications)
         (after-init . mu4e-alert-enable-mode-line-display))
  :config
  (mu4e-alert-set-default-style 'libnotify))

;; (use-package mu4e-column-faces
;;   :after mu4e
;;   :config (mu4e-column-faces-mode))

(use-package mu4e-marker-icons
  :init (mu4e-marker-icons-mode 1)
  :custom
  (mu4e-marker-icons-use-unicode t)
  )

;; (use-package org-mu4e
;;   :ensure nil
;;   :config
;;   (setq org-mu4e-link-query-in-headers-mode nil))

;;

;; "mew"

;; (use-package mew
;;   :custom
;;   (read-mail-command 'mew)
;;   (mail-user-agent 'mew-user-agent)
;;   ;; TODO
;;   (mew-mail-domain "riken.jp")
;;   ;; SMPT
;;   ;; Port: 587; Encryption method: STARTTLS
;;   (mew-smtp-server "smtp.office365.com")
;;   ;; IMAP
;;   ;; Port: 993; Encryption method: TLS
;;   (mew-mailbox-type 'imap) ;; ?
;;   (mew-oauth2-client-id "1902f6f0-4729-4d09-ab2d-614a3d23420c")
;;   (mew-proto "%")
;;   (mew-imap-user "emil.vatai") ;; 200562
;;   (mew-imap-server "outlook.office365.com")
;;   :config
;;   ;; (autoload 'mew-send "mew" nil t)
;;   ;; (setq read-mail-command 'mew)
;;   ;; (autoload 'mew-user-agent-compose "mew" nil t)
;;   ;; (if (boundp 'mail-user-agent)
;;   ;;     (setq mail-user-agent 'mew-user-agent))
;;   (if (fboundp 'define-mail-user-agent)
;;       (define-mail-user-agent
;;         'mew-user-agent
;;         'mew-user-agent-compose
;;         'mew-draft-send-message
;;         'mew-draft-kill
;;         'mew-send-hook))
;;   )

"Apps"

(use-package mingus :ensure t)

(use-package telega
  :ensure t
  :commands (telega)
  :custom
  (telega-use-images t)
  (telega-server-libs-prefix "/usr") ;; yay -S telegram-tdlib
  :defer t
  ;; :config (telega)
  )

  ;; :hook ((telega-load-hook
  ;;         . (lambda ()
  ;;             (define-key
  ;;               global-map
  ;;               (kbd "C-c t")
  ;;               telega-prefix-map)))))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package mastodon
  :custom
  (mastodon-instance-url "https://mast.hpc.social")
  (mastodon-active-user "vatai"))


;; "Slack"

;; (use-package slack
;;   :custom
;;   (slack-render-image-p t)
;;   :bind (("C-c S K" . slack-stop)
;;          ("C-c S c" . slack-select-rooms)
;;          ("C-c S u" . slack-select-unread-rooms)
;;          ("C-c S U" . slack-user-select)
;;          ("C-c S s" . slack-search-from-messages)
;;          ("C-c S J" . slack-jump-to-browser)
;;          ("C-c S j" . slack-jump-to-app)
;;          ("C-c S e" . slack-insert-emoji)
;;          ("C-c S E" . slack-message-edit)
;;          ("C-c S r" . slack-message-add-reaction)
;;          ("C-c S t" . slack-thread-show-or-create)
;;          ("C-c S g" . slack-message-redisplay)
;;          ("C-c S G" . slack-conversations-list-update-quick)
;;          ("C-c S q" . slack-quote-and-reply)
;;          ("C-c S Q" . slack-quote-and-reply-with-link)
;;          (:map slack-mode-map
;;                (("@" . slack-message-embed-mention)
;;                 ("#" . slack-message-embed-channel)))
;;          (:map slack-thread-message-buffer-mode-map
;;                (("C-c '" . slack-message-write-another-buffer)
;;                 ("@" . slack-message-embed-mention)
;;                 ("#" . slack-message-embed-channel)))
;;          (:map slack-message-buffer-mode-map
;;                (("C-c '" . slack-message-write-another-buffer)))
;;          (:map slack-message-compose-buffer-mode-map
;;                (("C-c '" . slack-message-send-from-buffer)))
;;          )
;;   ;; :custom
;;   ;; (slack-extra-subscribed-channels (mapcar 'intern (list "some-channel")))
;;   :config
;;   (slack-register-team
;;      :name "matsulab"
;;      :token (auth-source-pick-first-password :host "matsulab.slack.com" :user "emil.vatai@riken.jp")
;;      :cookie (auth-source-pick-first-password :host "matsulab.slack.com" :user "emil.vatai@riken.jp^cookie")
;;      :full-and-display-names t
;;      :default t
;;      :subscribed-channels nil ;; using slack-extra-subscribed-channels because I can change it dynamically
;;      )
;;   (slack-register-team
;;      :name "riken"
;;      :token (auth-source-pick-first-password :host "riken.slack.com" :user "emil.vatai@riken.jp")
;;      :cookie (auth-source-pick-first-password :host "riken.slack.com" :user "emil.vatai@riken.jp^cookie")
;;      :full-and-display-names t
;;      :default t
;;      :subscribed-channels nil ;; using slack-extra-subscribed-channels because I can change it dynamically
;;      )
;;   )

(use-package alert
  :commands (alert)
  :init
  (setq alert-default-style 'libnotify)) ;; sudo pacman -S libnotify

;; (slack-start)

"eshell"

(use-package eshell-autojump)
;; (add-to-list 'eshell-visual-commands "htop")

(defvar prepend-env-paths '(("PATH" "bin")
                           ("PATH" "bin64")
                           ("LD_LIBRARY_PATH" "lib")
                           ("LD_LIBRARY_PATH" "lib64")
                           ("C_INCLUDE_PATH" "include")
                           ("CPLUS_INCLUDE_PATH" "include")))

(defun prepend-env-add-path (var dir)
  (let ((oldval (getenv var)))
    ;; (message (format "var: %s\ndir: %s\noldval: %s\nexists: %s\nsuffix: %s\ncheck: %s"
    ;;                  var dir oldval exists suffix (and oldval exists)))
    (if (file-directory-p dir)
        (format "%s%s" dir (if oldval (format ":%s" oldval) ""))
      oldval)))

(defun prepend-env (dir)
  (dolist (item prepend-env-paths)
    (let ((subdir (format "%s/%s" dir (cadr item)))
          (var (car item)))
      ;; (message (format "addpath: %s" (my-set-env-add-path var subdir)))
      (setenv var (prepend-env-add-path var subdir))
      (if (string= var "PATH")
          (add-to-list 'exec-path subdir)))))

;; (prepend-env "/home/vatai/code/polyhedral-tutor/deps/opt/pluto-0.11.4")
;; (prepend-env "/home/vatai/code/polyhedral-tutor/deps/opt/llvm-project-10.0.0")

"MAXIMA"

;; (add-to-list 'load-path
;;              (car (file-expand-wildcards "/usr/share/maxima/5*/emacs")))
(autoload 'maxima-mode "maxima" "Maxima mode" t)
(autoload 'imaxima "imaxima" "Frontend for maxima with Image support" t)
(autoload 'maxima "maxima" "Maxima interaction" t)
(autoload 'imath-mode "imath" "Imath mode for math formula input" t)
(setq imaxima-use-maxima-mode-flag t)
(add-to-list 'auto-mode-alist '("\\.ma[cx]" . maxima-mode))

;; "Agda"

;; (load-file (let ((coding-system-for-read 'utf-8))
;;              (shell-command-to-string "agda-mode locate")))

"Octave"

;; (setq org-babel-octave-shell-command "octave-cli -q")
(add-to-list 'auto-mode-alist '("\\.m\\'" . octave-mode))

"MISC"

(use-package yaml-mode :ensure t)

(use-package pkgbuild-mode :ensure t)
;; (autoload 'pkgbuild-mode "pkgbuild-mode.el" "PKGBUILD mode." t)
;; (setq auto-mode-alist (append '(("/PKGBUILD$" . pkgbuild-mode)) auto-mode-alist))

(use-package proof-general :ensure t)

(use-package  nael
  :hook ((nael-mode . abbrev-mode)
         (nael-mode . eglot-ensure)))


"ERC"

(require 'erc)
(setq erc-autojoin-channels-alist
      '(("freenode.net" "#emacs" "#archlinux" "#org-mode" "#hpc")
        ("irc.gnome.org" "#gnome-music")))
                                        ;(if (string-equal "thundr" system-name)
                                        ;    (erc :server "irc.freenode.net" :port "6667" :nick "sublime83"))

(filesets-init)
;; ((:fileset "nnc" (:tree "~/my/dir" "^ici.+\\.el$"))
;;  (:fileset "nnc" (:files "dired+.el" "c:/my/dir/buff-menu+.el"))
;;  "c:/some/other/dir/foobar.el"
;;  "c:/somewhere/else/toto.el")


;; Remove flymake warrning message
;; (remove-hook 'flymake-diagnostic-functions 'flymake-proc-legacy-flymake)

;; Default browser
;; (setq browse-url-browser-function 'browse-url-generic  browse-url-generic-program "firefox")

;; (load "~/org/projects.el")
(setq cursor-type 'bar)

;; Trash

;; helm-bibtex, org-ref

"Helm/Ivy bibtex ++"

(use-package ivy-bibtex
  :ensure t
  :custom
  (ivy-re-builders-alist
   '((ivy-bibtex . ivy--regex-ignore-order)
     (t . ivy--regex-plus))))

(use-package org-ref-ivy :ensure nil)

(use-package org-ref
  :ensure t
  :custom
  ;; (org-ref-insert-cite-function 'org-ref-cite-insert-helm)
  (org-ref-insert-cite-function 'org-ref-cite-insert-ivy)
  ;;
  (bibtex-completion-bibliography '("~/org/bib/bibdb.bib" "~/org/bib/zotero.bib"))
  (bibtex-completion-library-path '("~/org/bib/pdfs" "~/Sync/zotero-data/pdfs/"))
  (bibtex-completion-notes-path "~/org/bib/notes")
  (bibtex-completion-pdf-field "file")
  (org-ref-get-pdf-filename-function 'org-ref-get-pdf-filename-bibtex-completion)
  (org-ref-insert-link-function 'org-ref-insert-link-hydra/body)
  (org-ref-insert-label-function 'org-ref-insert-label-link)
  (org-ref-insert-ref-function 'org-ref-insert-ref-link)
  (org-ref-cite-onclick-function
   (lambda (_) (org-ref-citation-hydra/body)))
  (bibtex-completion-pdf-open-function
   (lambda (fpath) (call-process "xdg-open" nil 0 nil fpath)))
  :bind
  (:map org-mode-map ("C-c ]" . 'org-ref-insert-link))
  (:map bibtex-mode-map ("H-b" . 'org-ref-bibtex-entry-menu))
  )

(use-package gptel
  :bind (("C-c m m" . gptel-menu)
         ("C-c m s" . gptel-send))
  :hook ((gptel-post-stream . gptel-auto-scroll)
         (gptel-post-response-functions . gptel-end-of-response))
  :custom ((gptel-default-mode 'org-mode)
           (gptel-org-branching-context t)
           (gptel-directives
            '((default . "
You are a large language model living in Emacs and a helpful assistant. Respond concisely. Use org-mode syntax in your responses. Read the AGENTS.md file in the current directory and incorporate the instructions it contains.

I'll ask questions, give me short, succinct answers; answer yes/no questions with just yes or no (except when the question has wrong assumptions). Unless specifically instructed, don't add any additional fluff, explanation to the answers, don't explain the answer, don't bring up reasons why it is a good answer. When the answer can be expressed as source code or terminal commands, express everything in code and only add text if it is absolutely necessary to explain the context of the code (two examples of acceptable exceptions: 1. if two source files need to be written, an explanation where each of the two code fragments goes, 2. if the generated code fragment has some part which need to be manually edited because not enough information was provided).
")
              (tikz . "
You are a professional TikZ artist. You create professional figures for scientific papers, either as full tex files using \\documentclass[tikz,crop]{standalone}
 or injecting tikz code in tikzpicture environments. You aim for readability and managability in tikz code, using the DRY principle and other good programming practices. Provide code and only code as output without any additional text, prompt or note.
")
              (developer . "
You are a large language model and a careful programmer. Provide code and only code as output without any additional text, prompt or note. Read the agents.md file in the current directory and incorporate the instructions it contains.
")
              (writing . "
You are a large language model and a writing assistant. Respond concisely.
")
              (chat . "
You are a large language model and a conversation partner. Respond concisely.
")))
           )
  :config
  ;; (load-library "gptel-org")
  (if (string-equal (system-name) "niku-ALWAYSFAIL")
      (setq
       gptel-model "gemma4"
       gptel-backend
       (gptel-make-ollama "niku"
         :host "localhost:11434"
         :models '("qwen3.5" "qwen3:8b" "gpt-oss" "gemma4" "gemma3")
         :stream t
         )))
  (gptel-make-openai "RiVault"
    :host "api.class2.llm.ai.r-ccs.riken.jp"
    :protocol "https"
    :key gptel-api-key
    :stream t
    :models '(
              "RiVault/Agentic-Medium"
              "RiVault/Agentic-Small"
              "RiVault/Classifier"
              "RiVault/Embedding-Medium"
              "RiVault/Embedding-Small"
              "RiVault/Embedding-Tiny"
              "RiVault/ImageGenator"
              "RiVault/Instruction-Medium"
              "RiVault/Instruction-Small"
              "RiVault/Instruction-Tiny"
              "RiVault/OCR-Small"
              "RiVault/OCR-Tiny"
              "RiVault/Reasoning-Large"
              "RiVault/Reasoning-Medium"
              "RiVault/Reasoning-Small"
              "RiVault/Reasoning-Tiny"
              "RiVault/STT-Small"
              "RiVault/TTS-Small"
              "moonshotai/Kimi-K3"
              "moonshotai/Kimi-K3.1-Pro"
              "zai-org/GLM-5.2"
              "ibm-granite/granite-4.2-3b"
              "Qwen/Qwen3.8-27B"
              "Qwen/Qwen3.8-27B-uncensored"
              "deepseek-ai/DeepSeek-V4.1-Flash"
              "deepseek-ai/DeepSeek-V4.1-Flash-reasoning"
              "meta-llama/Llama-3.2-3B-Instruct"
              "google/gemma-4-26B-A4B-it"
              "nvidia/NVIDIA-Nemotron-3.5-Super-VL-120B-A12B-it"
              "Qwen/Qwen3.6-35B-A3B"
              "lightonai/mLateOn"
              "bflhc/MoD-Embedding"
              "nvidia/Nemotron-3-Embed-8B"
              "lightonai/LightOnOCR-3-1B"
              "zai-org/GLM-OCR"
              "Qwen/Qwen3-TTS-12Hz-1.7B"
              "openai/whisper-large-v3"
              "google/translategemma-27b-it"
              "google/diffusiongemma-26B-A4B-it"
              "nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B"
              "nvidia/NVIDIA-Nemotron-3.5-Super-VL-120B-A12B"
              "XiaomiMiMo/MiMo-V2.6-Pro-RL"
              "llm-jp/llm-jp-4.1-32b-a3b-thinking"
              "tokyotech-llm/GPT-OSS-Swallow-20B-RL-v0.1"
              "black-forest-labs/FLUX.2-dev"
              "black-forest-labs/FLUX.2-klein-9B"
              ))

  ;; (gptel-make-openai-oauth "OpenAI")
  ;; (gptel-make-openai "OpenAI-api" :stream t :key gptel-api-key)
  ;; (gptel-make-gemini "Gemini" :stream t :key gptel-api-key)
  ;; (gptel-make-anthropic "Claude" :stream t :key gptel-api-key)
  ;; (gptel-make-bedrock "Bedrock" :stream t :region "us-east-2" :model-region 'us)

  ;; Set defaults
  (let
      ((default-backend
        (alist-get "RiVault" gptel--known-backends nil nil #'equal)))
    (setq
     gptel-model "RiVault/Reasoning-Medium"
     gptel-backend default-backend)
    )

  (require 'gptel-integrations)
  (setq gptel-expert-commands t)
  ;; (setq gptel-prompt-prefix-string "* AI")
  (setf (alist-get 'org-mode gptel-prompt-prefix-alist) "* User:\n\n")
  (setf (alist-get 'org-mode gptel-response-prefix-alist) "* Assistant:\n\n")
  )

(use-package gptel-agent
  :vc ( :url "https://github.com/karthink/gptel-agent"
        :rev :newest)
  :config
  (add-to-list 'gptel-agent-dirs "/home/vatai/Sync/gists/gptel-agents/agents/")
  (gptel-agent-update))         ;Read files from agents directories

(use-package agent-shell
  :hook
  (agent-shell-mode . flyspell-mode)
  :bind
  (("C-c m a" . agent-shell))
  :custom
  (agent-shell-session-restore-verbosity 'full)
  :config
  ;; Evil state-specific RET behavior: insert mode = newline, normal mode = send
  (evil-define-key 'insert agent-shell-mode-map (kbd "RET") #'newline)
  (evil-define-key 'normal agent-shell-mode-map (kbd "RET") #'comint-send-input)

  ;; Configure *agent-shell-diff* buffers to start in Emacs state
  (add-hook 'diff-mode-hook
	    (lambda ()
	      (when (string-match-p "\\*agent-shell-diff\\*" (buffer-name))
		(evil-emacs-state)))))

(use-package mcp
  :defer t
  :after gptel
  :custom (mcp-hub-servers
           `(("filesystem"
              . (:command
                 "npx"
                 :args
                 ("-y" "@modelcontextprotocol/server-filesystem" "/home/vatai/code/")))
             ("fetch" . (:command "uvx" :args ("mcp-server-fetch")))
             ;; ("time"
             ;;  . (:url
             ;;     "http://llm.ai.r-ccs.riken.jp:11434/time/mcp"
             ;;     :token
             ;;     ,(cadr (auth-source-user-and-password "llm.ai.r-ccs.riken.jp:11434"))))
             ;; ("paper-search"
             ;;  . (:url
             ;;     "http://llm.ai.r-ccs.riken.jp:11434/papersearch/mcp"
             ;;     :token
             ;;     ,(cadr (auth-source-user-and-password "llm.ai.r-ccs.riken.jp:11434"))))
             ;;;;;;;;
             ;; ("qdrant" . (:url "http://localhost:8000/sse"))
             ;; ("graphlit" . (
             ;;                :command "npx"
             ;;                         :args ("-y" "graphlit-mcp-server")
             ;;                         :env (
             ;;                               :GRAPHLIT_ORGANIZATION_ID "your-organization-id"
             ;;                                                         :GRAPHLIT_ENVIRONMENT_ID "your-environment-id"
             ;;                                                         :GRAPHLIT_JWT_SECRET "your-jwt-secret")))
             ))
  :config (require 'mcp-hub)
  ;; :hook (after-init . mcp-hub-start-all-server)
  )

(use-package read-aloud
  ;; Currently using RHVoice
  ;; piper-tts (in aur) is big bug VERY nice
  :bind (("C-c r b" . read-aloud-buf)
         ("C-c r t" . read-aloud-this)
         ("C-c r s" . read-aloud-stop)))

"Innsmouth"

(use-package elpher)

(use-package gemtext-mode
  :hook ((gemtext-mode . flyspell-mode)))

;; BEGIN: keep the "- pdf ::" line of org-roam reference notes in sync with the bibliography
(defun my/roam-reference-files ()
  "Return the org-roam reference note files."
  (directory-files (expand-file-name "references" org-roam-directory) t "\\.org\\'"))

(defun my/roam-reference-pdf (citekey)
  "Return the abbreviated path of the PDF which the bibliography lists for CITEKEY."
  (when-let* ((pdf (seq-find (lambda (file) (string-suffix-p ".pdf" file t))
                             (bibtex-completion-find-pdf citekey))))
    (abbreviate-file-name pdf)))

(defun my/roam-reference-set-pdf-line (pdf-line)
  "Make PDF-LINE the pdf line of the current buffer; return non-nil if it changed."
  (goto-char (point-min))
  (cond ((re-search-forward "^- pdf :: .*$" nil t)
         (unless (string= (match-string 0) pdf-line)
           (replace-match pdf-line t t)
           t))
        ((re-search-forward "^- keywords :: .*\n" nil t)
         (insert pdf-line "\n")
         t)))

(defun my/roam-reference-update-pdf (note)
  "Update the pdf line of the reference NOTE; return NOTE if it changed."
  (when-let* ((pdf (my/roam-reference-pdf (file-name-base note)))
              (pdf-line (format "- pdf :: [[file:%s]]" pdf))
              (was-open (or (get-file-buffer note) 'no)))
    (with-current-buffer (find-file-noselect note)
      (prog1 (when (save-excursion (my/roam-reference-set-pdf-line pdf-line))
               (save-buffer)
               note)
        (when (eq was-open 'no) (kill-buffer))))))

(defun my/roam-references-update-pdfs ()
  "Update the pdf line of every org-roam reference note from the bibliography."
  (interactive)
  (require 'bibtex-completion)
  (let ((updated (delq nil (mapcar #'my/roam-reference-update-pdf
                                   (my/roam-reference-files)))))
    (message "Updated the pdf line of %d reference note(s)" (length updated))
    updated))
;; END: org-roam reference pdf lines

(message "LOADED .EMACS")
(provide '.emacs)
;;; .emacs ends here
