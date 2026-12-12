;;; init.el --- -*- lexical-binding: t; -*-

;;; ---------- 1. UI ----------
(use-package doom-themes
  :config
  (setopt doom-themes-enable-bold t
          doom-themes-enable-italic t)
  (load-theme 'doom-tokyo-night t))
(setopt inhibit-startup-screen t
        ring-bell-function 'ignore
        use-short-answers t)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
;; font

(defun my/setup-fonts ()
  (when (display-graphic-p)
    (let ((font (seq-find (lambda (f) (find-font (font-spec :family f)))
                          '("UDEV Gothic NFLG" "UDEV Gothic NF"
                            "JetBrains Mono" "Menlo"))))
      (when font
        (set-face-attribute 'default nil :family font :height 140)
        (set-face-attribute 'fixed-pitch nil :family font)))))

(my/setup-fonts)
(add-hook 'server-after-make-frame-hook #'my/setup-fonts)

(use-package ligature
  :if (locate-library "ligature")
  :config
  (ligature-set-ligatures '(prog-mode org-mode text-mode)
                          '("->" "=>" "<-" "<=" ">=" "==" "!=" "===" "!=="
                            "&&" "||" "::" ":=" "..." ".." "<<" ">>" "++" "--"
                            "|>" "<|" "//" "/*" "*/" "<!--" "-->"))
  (global-ligature-mode t))
;;; ---------- 2. ファイルとエンコーディング ----------
(let ((var (expand-file-name "var/" user-emacs-directory)))
  (make-directory (expand-file-name "backups/" var) t)
  (make-directory (expand-file-name "auto-save/" var) t)
  (setopt backup-directory-alist
          `(("." . ,(expand-file-name "backups/" var)))
          auto-save-file-name-transforms
          `((".*" ,(expand-file-name "auto-save/" var) t))))
(setopt create-lockfiles nil
        require-final-newline t)
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror 'nomessage)
(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)

;;; ---------- 3. 標準機能 ----------
(recentf-mode 1)
(savehist-mode 1)
(save-place-mode 1)
(global-auto-revert-mode 1)
(electric-pair-mode -1)
(delete-selection-mode 1)
(show-paren-mode 1)
(setopt show-paren-delay 0
        isearch-lazy-count t
        enable-recursive-minibuffers t)
(which-key-mode 1)
(repeat-mode 1)

;;; ---------- 4. 表示とスクロール ----------
(setq-default indent-tabs-mode nil
              fill-column 80)
(column-number-mode 1)
(global-hl-line-mode 1)
(pixel-scroll-precision-mode 1)
(setopt display-line-numbers-type 'relative
        scroll-conservatively 101
        scroll-margin 4)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(add-hook 'text-mode-hook #'visual-line-mode)
(setopt word-wrap-by-category t)

;;; ---------- 5. Mac固有 ----------
(when (eq system-type 'darwin)
  (setopt ns-alternate-modifier 'none
          ns-right-command-modifier 'meta
          dired-use-ls-dired nil))

;;; ---------- 6. evil ----------
(use-package evil
  :init
  (setq evil-want-integration t
        evil-want-keybinding nil
        evil-want-C-u-scroll t
        evil-want-C-i-jump nil
        evil-want-Y-yank-to-eol t)
  :config
  (setopt evil-undo-system 'undo-redo
          evil-split-window-below t
          evil-vsplit-window-right t)
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :config
  (evil-collection-init))
;; leader キー (SPC)
(evil-set-leader 'normal (kbd "SPC"))
(evil-define-key 'normal 'global
  (kbd "<leader>ff") #'find-file
  (kbd "<leader>fr") #'consult-recent-file
  (kbd "<leader>bb") #'consult-buffer
  (kbd "<leader>bk") #'kill-current-buffer
  (kbd "<leader>/")  #'consult-ripgrep
  (kbd "<leader>hf") #'describe-function
  (kbd "<leader>hv") #'describe-variable
  (kbd "<leader>hk") #'describe-key)
;; 検索ハイライト解除
(evil-define-key 'normal 'global (kbd "<escape>") #'evil-ex-nohighlight)

;; ウィンドウ移動(C-h conflicted)
; (evil-define-key 'normal 'global
;   (kbd "C-h") #'evil-window-left
;   (kbd "C-j") #'evil-window-down
;   (kbd "C-k") #'evil-window-up
;   (kbd "C-l") #'evil-window-right)

;; x でヤンクしない
(evil-define-key 'normal 'global "x" "\"_dl")

;; マクロは Q、q は無効
(evil-define-key 'normal 'global
  "Q" #'evil-record-macro
  "q" #'ignore
  (kbd "C-t") #'ignore)

;; leader
(evil-define-key 'normal 'global
  (kbd "<leader>:")  #'consult-complex-command)
;;; ---------- 7. 補完 ----------
(vertico-mode 1)
(marginalia-mode 1)
(setopt completion-styles '(orderless basic)
        completion-category-overrides '((file (styles basic partial-completion)))
        tab-always-indent 'complete)
;; orderless の空白区切りのため、ミニバッファで SPC を通常の入力にする
(keymap-set minibuffer-local-completion-map "SPC" #'self-insert-command)
(global-corfu-mode 1)

(keymap-global-set "C-x b" #'consult-buffer)
(keymap-global-set "M-y"   #'consult-yank-pop)


;;; ---------- 8. org ----------
(use-package org
  :init
  (setq org-directory (expand-file-name "~/org/"))
  :config
  (setopt org-agenda-files (list org-directory)
          org-startup-indented t
          org-log-done 'time
          org-todo-keywords '((sequence "TODO(t)" "NEXT(n)" "|" "DONE(d)"))
          org-capture-templates
          '(("t" "Todo" entry (file "inbox.org")
             "* TODO %?\n%U")))
  (evil-define-key 'normal 'global
    (kbd "<leader>oa") #'org-agenda
    (kbd "<leader>oc") #'org-capture))
(use-package evil-org
  :after (evil org)
  :hook (org-mode . evil-org-mode)
  :config
  (evil-org-set-key-theme '(navigation insert textobjects additional calendar todo))
  (require 'evil-org-agenda)
  (evil-org-agenda-set-keys))
;;; init.el ends here
