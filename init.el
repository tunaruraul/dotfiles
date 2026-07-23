(setq custom-file "~/.emacs.custom.el")

(add-to-list 'default-frame-alist '(undecorated . t))

(add-to-list 'default-frame-alist
	     '(font . "JetBrainsMono Nerd Font-16"))

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(add-to-list 'load-path "~/.emacs.local/")
(require 'simpc-mode)

(use-package claude-code-ide
  :vc (:url "https://github.com/manzaltu/claude-code-ide.el" :rev :newest)
  :bind ("C-c C-'" . claude-code-ide-menu) ; Set your favorite keybinding
  :config
  (claude-code-ide-emacs-tools-setup)) ; Optionally enable Emacs MCP tools

(setq claude-code-ide-cli-path
 (expand-file-name "/Users/raul/.local/bin/claude"))

(require 'lsp-mode)
(setq lsp-completion-enable t)
(setq lsp-inline-completion-enable nil)
(add-hook 'tsx-ts-mode-hook #'lsp)
(add-hook 'ts-ls-mode-hook #'lsp)

(which-key-mode)
(add-hook 'c-mode-hook 'lsp)
(add-hook 'c++-mode-hook 'lsp)

(setq gc-cons-threshold (* 100 1024 1024)
      read-process-output-max (* 1024 1024)
      company-idle-delay 0.0
      company-minimum-prefix-length 1
      create-lockfiles nil)

(with-eval-after-load 'lsp-mode
  (add-hook 'lsp-mode-hook #'lsp-enable-which-key-integration))

(tool-bar-mode 0)
(menu-bar-mode 0)

(setq ido-everywhere t)
(ido-mode 1)

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode +1)

(setq help-window-select t)

(add-to-list 'load-path "~/.emacs.local/")
(require 'simpc-mode)

(setq claude-code-ide-terminal-backend 'ghostel)

(global-set-key (kbd "M-x") 'smex)
(global-set-key (kbd "C-c C-c M-x") 'execute-extended-command)

(global-set-key (kbd "C-x t") 'claude-code-ide-toggle)
(global-set-key (kbd "C-x C-a") 'claude-code-ide)

(require 'multiple-cursors)
(global-set-key (kbd "C-S-c C-S-c") 'mc/edit-lines)
(global-set-key (kbd "C->")         'mc/mark-next-like-this)
(global-set-key (kbd "C-<")         'mc/mark-previous-like-this)
(global-set-key (kbd "C-c C-<")     'mc/mark-all-like-this)
(global-set-key (kbd "C-\"")        'mc/skip-to-next-like-this)
(global-set-key (kbd "C-:")         'mc/skip-to-previous-like-this)

(load-file custom-file)
