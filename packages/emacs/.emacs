(require 'package)
(add-to-list
 'package-archives
 '("melpa-stable" . "https://stable.melpa.org/packages/") t)

(package-initialize)
(require 'use-package)

(setq custom-file "~/.emacs.d/emacs-custom.el")

(use-package eldoc
  :config
  (setq eldoc-echo-area-prefer-doc-buffer t
	eldoc-echo-area-use-multiline-p 5))

;; Completion in minibuffers
(use-package vertico
  :ensure t
  :config
  (vertico-mode 1)
  (setq read-file-name-completion-ignore-case t
	read-buffer-completion-ignore-base t
	completion-ignore-case t))

;; Completion in buffers
(use-package corfu
  :ensure t
  :init
  (global-corfu-mode)
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.2)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  (corfu-preselect 'prompt))

;; LSP
(use-package eglot
  :ensure nil
  :hook ((python-mode . eglot-ensure)
         (c-mode . eglot-ensure)
         (c++-mode . eglot-ensure)
         (rust-mode . eglot-ensure)
         (js-mode . eglot-ensure)
         (typescript-mode . eglot-ensure)
         (python-ts-mode . eglot-ensure)
         (c-ts-mode . eglot-ensure)
         (c++-ts-mode . eglot-ensure))
  :config
  (setq eglot-autoshutdown t))

(use-package orderless
  :ensure t
  :config
  (setq completion-styles '(basic orderless))
  (setq completion-category-overrides '((ifle (styles basic partial-completion)))))

;; Better completion sources
(use-package cape
  :ensure t
  :init
  (add-to-list 'completion-at-point-functions
               #'cape-dabbrev)
  (add-to-list 'completion-at-point-functions
               #'cape-file)
  (add-to-list 'completion-at-point-functions
               #'cape-elisp-block))

;; Show keybindings when a key is pressed
(use-package which-key
  :ensure t
  :config
  (which-key-mode 1)
  (setq which-key-idle-delay 0.5))

;; Git integration
(use-package magit
  :ensure t
  :bind
  ("C-x g" . magit-status))

;; Tree-sitter
(when (treesit-available-p)
  (setq major-mode-remap-alist
        '((python-mode . python-ts-mode)
          (c-mode . c-ts-mode)
          (c++-mode . c++-ts-mode)
          (javascript-mode . javascript-ts-mode)
          (json-mode . json-ts-mode))))


(use-package marginalia
  :ensure t
  :config
  (marginalia-mode 1))

(use-package consult
  :ensure t

  :hook (completion-list-mode . consult-preview-at-point-mode))

;; Org mode
(use-package org
  :ensure nil
  :hook (org-mode . visual-line-mode)
  :config
  ;; Indentation
  (setq org-startup-indented t
        org-hide-emphasis-markers t
        org-startup-folded 'content

        ;; Code block editing
        org-src-fontify-natively t
        org-src-tab-acts-natively t
        org-src-preserve-indentation t
        org-edit-src-content-indentation 0

        org-todo-keywords
        '((sequence "TODO(t)" "IN-PROGRESS(i)" "|" "DONE(d)"))

        org-agenda-files '("~/org/agenda/")

        org-log-done 'time))

;; Org babel

(with-eval-after-load 'org
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((python . t)
     (C . t))))

;; Org export
(use-package ox-md
  :ensure nil)

(use-package ox-html
  :ensure nil)

(use-package ox-latex
  :ensure nil)

(use-package pdf-tools
  :ensure t
  :config
  (pdf-tools-install))

;; Org keybindings
(global-set-key (kbd "C-c a") #'org-agenda)
(global-set-key (kbd "C-c c") #'org-capture)

;; Disable GUI elements
(when window-system
  ; (tool-bar-mode -1)
  (scroll-bar-mode -1)
  (menu-bar-mode -1))

(global-display-line-numbers-mode t)
(setq visible-bell t)
(load-theme 'modus-vivendi t)
(hl-line-mode 1)

;; Indentation
(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)

;; Parens
(show-paren-mode 1)
(electric-pair-mode 1)

;; Scrolling
(setq scroll-conservatively 10
      scroll-margin 5)

;; Backups
(setq make-backup-files nil
      auto-save-default nil)

;; Highlight trailing whitespace
(add-hook 'prog-mode-hook
	  (lambda ()
	    (setq show-trailing-whitespace t)))

;; Always follow symlinks; don't ask
(setq vc-follow-symlinks 1)

(setq-default fill-column 80)
(add-hook 'org-mode-hook 'auto-fill-mode)
(put 'set-goal-column 'disabled nil)
