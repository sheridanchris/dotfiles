;;; init.el --- Editor configuration -*- lexical-binding: t; -*-

;;; Interface and editing

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(setq display-line-numbers-type 'relative)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

(setq use-short-answers t
      inhibit-startup-screen t
      initial-scratch-message nil
      initial-buffer-choice t
      ring-bell-function #'ignore
      use-dialog-box nil
      confirm-kill-processes nil
      scroll-conservatively 101
      scroll-margin 5
      sentence-end-double-space nil)

(setq-default indent-tabs-mode nil
              tab-width 4)

(electric-pair-mode 1)
(delete-selection-mode 1)
(global-auto-revert-mode 1)
(save-place-mode 1)
(savehist-mode 1)
(recentf-mode 1)

;; Catppuccin Mocha
(use-package catppuccin-theme
  :custom
  (catppuccin-flavor 'mocha)
  :config
  (load-theme 'catppuccin t))

;; Font
(set-face-attribute 'default nil
                    :family "Geist Mono"
                    :height 120
                    :weight 'regular)

(add-to-list 'default-frame-alist
             '(font . "Geist Mono-12"))

;;; Completion and navigation

(require 'consult)
(require 'consult-flymake)
(require 'consult-imenu)
(require 'consult-xref)
(autoload 'avy-goto-char-timer "avy" nil t)
(require 'vertico)
(require 'marginalia)
(require 'corfu)
(require 'project)
(require 'magit)
(require 'orderless)
(require 'which-key)

(setq completion-styles '(orderless basic)
      completion-category-defaults nil
      completion-category-overrides '((file (styles partial-completion basic)))
      xref-show-xrefs-function #'consult-xref
      xref-show-definitions-function #'consult-xref
      which-key-idle-delay 0.35
      corfu-auto t
      corfu-auto-delay 0.15
      corfu-cycle t
      corfu-preselect 'prompt
      tab-always-indent 'complete)

(vertico-mode 1)
(marginalia-mode 1)
(global-corfu-mode 1)
(which-key-mode 1)
(winner-mode 1)

;;; Project environment

(use-package envrc
  :config
  (envrc-global-mode 1))

;;; Nix

(require 'eglot)
(use-package nix-ts-mode
  :mode "\\.nix\\'"
  :custom
  (treesit-font-lock-level 4))

(add-to-list 'eglot-server-programs
             '((nix-mode nix-ts-mode) . ("nib" "lsp")))
(add-hook 'nix-mode-hook #'eglot-ensure 90)
(add-hook 'nix-ts-mode-hook #'eglot-ensure 90)

;;; Common Lisp

(add-hook 'lisp-mode-hook #'show-paren-mode)

(use-package sly
  :commands sly
  :init
  (setq inferior-lisp-program "sbcl"
        sly-net-coding-system 'utf-8-unix)
  :config
  (setq sly-description-autofocus t))

(use-package sly-asdf
  :after sly)

(use-package paredit
  :hook ((lisp-mode . paredit-mode)
         (sly-mrepl-mode . paredit-mode)))

(use-package rainbow-delimiters
  :hook (lisp-mode . rainbow-delimiters-mode))

(use-package macrostep
  :bind (:map lisp-mode-map
              ("C-c e" . macrostep-expand)))

;;; Commands and prefix maps

(defun my-find-project-file ()
  "Find a project file, falling back to `find-file' outside a project."
  (interactive)
  (call-interactively (if (project-current) #'project-find-file #'find-file)))

(defvar-keymap my-window-map
  :doc "Window commands."
  "h" #'windmove-left
  "j" #'windmove-down
  "k" #'windmove-up
  "l" #'windmove-right
  "v" #'split-window-right
  "s" #'split-window-below
  "w" #'other-window
  "q" #'delete-window
  "o" #'delete-other-windows
  "=" #'balance-windows
  "u" #'winner-undo
  "U" #'winner-redo)

(defvar-keymap my-goto-map
  :doc "Navigation commands."
  "g" #'beginning-of-buffer
  "e" #'end-of-buffer
  "h" #'beginning-of-line
  "l" #'end-of-line
  "s" #'back-to-indentation
  "d" #'xref-find-definitions
  "r" #'xref-find-references
  "i" #'eglot-find-implementation
  "y" #'eglot-find-typeDefinition
  "D" #'eglot-find-declaration
  "f" #'find-file-at-point
  "n" #'next-buffer
  "p" #'previous-buffer
  "a" #'consult-line
  "t" #'consult-goto-line
  "w" #'avy-goto-char-timer)

(defvar-keymap my-language-map
  :doc "Language tools."
  "s" #'sly
  "e" #'eglot
  "r" #'eglot-reconnect
  "q" #'eglot-shutdown
  "f" #'eglot-format-buffer
  "i" #'eglot-inlay-hints-mode)

;;; Meow

(require 'meow)

;; Meow's leader uses C-c, keeping major-mode shortcuts available via SPC.
(setq meow-cheatsheet-layout meow-cheatsheet-layout-qwerty)
(meow-motion-define-key
 '("j" . meow-next)
 '("k" . meow-prev)
 '("<escape>" . ignore))

(meow-leader-define-key
 '("SPC" . execute-extended-command)
 '("?" . meow-cheatsheet)
 '("/" . consult-ripgrep)
 '("f" . my-find-project-file)
 '("F" . find-file)
 '("b" . consult-buffer)
 '("r" . consult-recent-file)
 '("s" . consult-imenu)
 '("S" . consult-imenu-multi)
 '("d" . consult-flymake)
 '("D" . flymake-show-project-diagnostics)
 '("a" . eglot-code-actions)
 '("R" . eglot-rename)
 '("k" . eldoc-doc-buffer)
 '("W" . save-buffer)
 '("K" . kill-current-buffer)
 '("y" . consult-yank-pop)
 '("G" . magit-status)
 '("e" . dired-jump)
 (cons "w" my-window-map)
 (cons "g" my-goto-map)
 (cons "P" project-prefix-map)
 (cons "l" my-language-map))

;; Meow's suggested QWERTY layout. Normal digits expand selections,
;; while leader digits supply numeric arguments.
(dotimes (digit 10)
  (let ((key (number-to-string digit)))
    (meow-leader-define-key (cons key #'meow-digit-argument))
    (meow-normal-define-key (cons key (intern (concat "meow-expand-" key))))))

(meow-normal-define-key
 '("-" . negative-argument)
 '(";" . meow-reverse)
 '("," . meow-inner-of-thing)
 '("." . meow-bounds-of-thing)
 '("[" . meow-beginning-of-thing)
 '("]" . meow-end-of-thing)
 '("a" . meow-append)
 '("A" . meow-open-below)
 '("b" . meow-back-word)
 '("B" . meow-back-symbol)
 '("c" . meow-change)
 '("d" . meow-delete)
 '("D" . meow-backward-delete)
 '("e" . meow-next-word)
 '("E" . meow-next-symbol)
 '("f" . meow-find)
 '("g" . meow-cancel-selection)
 '("G" . meow-grab)
 '("h" . meow-left)
 '("H" . meow-left-expand)
 '("i" . meow-insert)
 '("I" . meow-open-above)
 '("j" . meow-next)
 '("J" . meow-next-expand)
 '("k" . meow-prev)
 '("K" . meow-prev-expand)
 '("l" . meow-right)
 '("L" . meow-right-expand)
 '("m" . meow-join)
 '("n" . meow-search)
 '("o" . meow-block)
 '("O" . meow-to-block)
 '("p" . meow-yank)
 '("q" . meow-quit)
 '("Q" . meow-goto-line)
 '("r" . meow-replace)
 '("R" . meow-swap-grab)
 '("s" . meow-kill)
 '("t" . meow-till)
 '("u" . meow-undo)
 '("U" . meow-undo-in-selection)
 '("v" . meow-visit)
 '("w" . meow-mark-word)
 '("W" . meow-mark-symbol)
 '("x" . meow-line)
 '("X" . meow-goto-line)
 '("y" . meow-save)
 '("Y" . meow-sync-grab)
 '("z" . meow-pop-selection)
 '("'" . repeat)
 '("<escape>" . ignore))

(meow-global-mode 1)
