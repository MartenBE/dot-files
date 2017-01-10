;; .emacs --- Martijn Saelens

;;; Commentary:

;; Emacs 24 has a great profiler built in which you can use to find out where Emacs is spending time.
;; Simply start it by running profiler-start, do some of your regular tasks that you believe are performing bad and then run profiler-report to see the results.
;; Don't forget to run profiler-stop when you are done or it will keep collecting samples.
;; https://www.gnu.org/software/emacs/manual/html_node/elisp/Profiling.html

;; typ M-x eval-buffer om de huidige buffer in te stellen als .emacs (tijdelijk, bestanden worden niet beschreven)
;; typ M-x describe-unbound-keys om ongebonden keys te vinden
;; tutorial op http://www.gnu.org/software/emacs/emacs-lisp-intro/html_node/index.html

;; =============================================================================

;; HANDY FUNCTIONS
;; C-h m will reveal active major mode and all minor modes
;; M-l Convert following word to lower case (downcase-word)
;; M-u Convert following word to upper case (upcase-word)
;; M-c Capitalize the following word (capitalize-word)
;; C-x C-l Convert region to lower case (downcase-region)
;; C-x C-u Convert region to upper case (upcase-region)
;; M-= Count lines, words and chars in selection
;; M-x delete-trailing-whitespace

;; PROFILER

;; Invoke M-x profiler-start RET RET (the second RET is to confirm cpu);
;; Do some typing, preferably an entire paragraph or more;
;; Invoke M-x profiler-report.

;; =============================================================================

;; (byte-recompile-directory (expand-file-name "~/.emacs.d") 0)

;; default font

;; Added by Package.el.  This must come before configurations of
;; installed packages.  Don't delete this line.  If you don't want it,
;; just comment it out by adding a semicolon to the start of the line.
;; You may delete these explanatory comments.

;;; Code:

(defun open-dot-emacs ()
    "Open .emacs file."
    (interactive)
    (find-file "~/.emacs"))

(defun load-dot-emacs ()
    "Load .emacs file."
    (interactive)
    (load-file "~/.emacs"))

(setq gc-cons-threshold 100000000) ;; speed up by upping gc treshold

;; (byte-recompile-directory (expand-file-name "~/.emacs.d") 0)

(package-initialize)

(defun initialize-emacs-gui ()
    (if (eq system-type 'windows-nt) ;; windows
        (set-frame-font "Consolas 10")
        (set-frame-font "Inconsolata 10")) ;; linux
    (setq-default line-spacing 1)
    (setq frame-title-format "%b - Emacs")
    (scroll-bar-mode -1)
    (show-paren-mode 1) ; Licht overeenkomstige haakjes op
    (tool-bar-mode -1) ; Geen toolbar
    (toggle-truncate-lines -1)
                                        ; (global-visual-line-mode t)
    (setq scroll-conservatively 10000
        scroll-preserve-screen-position t)
    (defun display-tilde-empty-line ()
        (setq-default indicate-empty-lines t)
        (define-fringe-bitmap 'tilde [0 0 0 113 219 142 0 0] nil nil 'center)
        ;; 0   #b00000000
        ;; 0   #b00000000
        ;; 0   #b00000000
        ;; 113 #b01110001
        ;; 219 #b11011011
        ;; 142 #b10001110
        ;; 0   #b00000000
        ;; 0   #b00000000
        (setcdr (assq 'empty-line fringe-indicator-alist) 'tilde)
        (set-fringe-bitmap-face 'tilde 'font-lock-builtin-face)
        )
    ;;(display-tilde-empty-line)
    (setq next-line-add-newlines nil) ; Don't automatically add new lines when scrolling down at the bottom of a buffer
    (defalias 'yes-or-no-p 'y-or-n-p)  ; Nobody likes to have to type out the full yes or no when Emacs asks. Which it does often. Make it one character.
    (add-to-list 'default-frame-alist '(fullscreen . maximized)) ; Start maximized
    (setq ring-bell-function 'ignore) ; Disable all alarms
    (setq inhibit-startup-message t) ; Geen emacs buffer bij het openen
    (setq initial-scratch-message nil) ; Scratch is initieel leeg
    (setq initial-major-mode 'text-mode) ; Scratch starts in text-mode
    (setq compilation-scroll-output t) ; Scroll automatisch de compilatiebuffer bij nieuwe input
    (add-hook 'find-file-hooks 'goto-address-mode) ; Maak URLs aanklikbaar
    (set-face-attribute 'mode-line nil :box nil) ;"DimGray")        ; flatten modeline
    (set-face-attribute 'mode-line-inactive nil :box nil) ;"DimGray")       ; flatten modeline
    (setq search-highlight t) ; Highlight search object
    (setq query-replace-highlight t) ; Highlight query object
    )
(initialize-emacs-gui)

(add-to-list 'load-path "~/.emacs.d/lisp/")
(add-to-list 'custom-theme-load-path "~/.emacs.d/themes")

(setq custom-file "~/.emacs.d/custom.el")
(if (not (file-exists-p custom-file))
    (write-region ";; custom file\n"  nil custom-file 'append))
(load custom-file)                                              ; For settings that are autmatically set by emacs by M-x customize-...

(defun my-setup-indent (n)
    (setq-default c-basic-offset n) ; c-mode
    (setq-default cperl-indent-level n) ; perl-mode
    (setq-default lisp-indent-offset n) ; lisp-mode
    (setq-default perl-indent-level n) ; perl-mode
    (setq-default nxml-indent-level n) ; xml-mode
    (setq-default nxml-child-indent n) ; xml-mode
    (setq-default nxml-attribute-indent n) ; xml-mode
    (setq-default sgml-basic-offset n) ; HTML-mode
    (setq-default python-indent-guess-indent-offset nil)
    (setq-default python-indent-offset n) ; python-mode
    (setq-default py-indent-offset n) ; python-mode
    (setq-default python-indent n) ; python-mode
    (setq-default javascript-indent-level n) ; javascript-mode
    (setq-default js-indent-level n) ; js-mode
    (setq-default js2-basic-offset n) ; js2-mode
    (setq-default web-mode-markup-indent-offset n) ; web-mode, html tag in html file
    (setq-default web-mode-css-indent-offset n) ; web-mode, css in html file
    (setq-default web-mode-code-indent-offset n) ; web-mode, js code in html file
    (setq-default css-indent-offset n) ; css-mode
    (setq-default octave-block-offset n) ; octave-mode
    (setq-default octave-continuation-offset n) ; octave-mode
    )
(defun my-office-code-style ()
    (interactive)
    (message "Loaded office coding style")
    ;; do stuff
    )
(defun my-personal-code-style ()
    (interactive)
    (message "Loaded personal code style")
    (setq-default indent-tabs-mode nil) ; use space instead of tab
    (setq-default tab-width 4)
    (my-setup-indent 4) ; indent 4 spaces width
    (setq c-default-style "bsd")                                    ; Zet Allman style (= BSD style) voor indentatie in C++
    )
(my-personal-code-style)

(global-auto-revert-mode t) ; When something changes a file, automatically refresh the buffer containing that file so they can't get out of sync.
(setq make-backup-files nil)                                    ; Some people like to have them. I don't. Rather than pushing them to a folder, never to be used, just turn the whole thing off.
(setq backup-inhibited t)                                       ; Disable backup
(setq auto-save-default nil)                                    ; Disable auto save
(cd "~")                                                        ; Standaard directory zetten (map waar je start bij C-x C-f)
(add-hook 'after-save-hook 'executable-make-buffer-file-executable-if-script-p) ;; Make shell scrips executable on save. Good!
(setq require-final-newline 'query) ;; Emacs is a text editor, make sure your text files end in a newline
(add-hook 'before-save-hook 'whitespace-cleanup) ;;no extra whitespace after lines http://emacsredux.com/blog/2013/05/16/whitespace-cleanup/
(setq browse-url-browser-function 'eww-browse-url)              ; If you're visiting a webpage in EWW you can hit & (eww-browse-with-external-browser) to open the page in an external browser.
(setq eww-download-directory "~/Desktop/")
(add-hook 'prog-mode-hook (lambda () (interactive) (setq show-trailing-whitespace 1)))
(setq use-package-verbose t)
(define-key text-mode-map (kbd "TAB") 'tab-to-tab-stop)         ; text-mode only works with tabs at 4 spaces each
(setq-default tab-stop-list (number-sequence 4 120 4))

(defun pretend-windows-cua ()
    (cua-mode t)
    (setq cua-auto-tabify-rectangles nil)       ; Don't tabify after rectangle commands
    (transient-mark-mode 1)                     ; Highlight text selection
    (delete-selection-mode 1)                   ; Delete seleted text when typing
    (setq cua-keep-region-after-copy t)         ; Standard Windows behaviour
    (setq x-select-enable-clipboard t)          ; Cut/Copy fix Cua on Linux
    )
(pretend-windows-cua)

(setq font-lock-maximum-size 3000)

;; functions ===================================================================

(defun switch-to-scrath  ()
    "Switch to scratch buffer."
    (interactive)
    (switch-to-buffer (get-buffer-create "*scratch*")))

(defun revert-buffer-no-confirm ()
    "Revert buffer without confirmation."
    (interactive)
    (revert-buffer t t)
    (message "reverted buffer")
    )

(defun draw-line ()
    "Fill characters until column less than 80."
    (interactive)
    (setq fill-string (read-from-minibuffer "fill character: "))
    (if (length fill-string) 0)
    (progn
        (setq col (current-column))
        (setq eol (- (progn (end-of-line) (current-column)) col)
            (move-to-column col)
            (while (< (current-column) (- 80 eol))
                (insert fill-string)))))

(defun dos2unix ()
    "Convert a buffer from dos ^M end of lines to unix end of lines."
    (interactive)
    (goto-char (point-min))
    (while (search-forward "\r" nil t)
        (replace-match "")))

(defun flush-blank-lines ()
    "Convert a buffer from dos ^M end of lines to unix end of lines."
    (interactive)
    (save-excursion
        (goto-char (point-min))
        (flush-lines "^\\s-*$")
        )
    )

(defun unix2dos ()
    "Convert a buffer from linux end of lines to dos ^M end of lines."
    (interactive)
    (goto-char (point-min))
    (while (search-forward "\n" nil t)
        (replace-match "\r\n")))

(defun indent-buffer ()
    "Indent whole buffer."
    (interactive)
    (save-excursion
        (indent-region (point-min) (point-max) nil)))

(defun indent-region-or-buffer ()
    "Indent a region if selected, otherwise the whole buffer."
    (interactive)
    (save-excursion
        (if (region-active-p)
            (progn
                (indent-region (region-beginning) (region-end))
                (message "Indented selected region."))
            (progn
                (indent-buffer)
                (message "Indented buffer.")))))

(defadvice isearch-mode (around isearch-mode-default-string (forward &optional regexp op-fun recursive-edit word-p) activate)
    "Allow search of selected text."
    (if (and transient-mark-mode mark-active (not (eq (mark) (point))))
        (progn
            (isearch-update-ring (buffer-substring-no-properties (mark) (point)))
            (deactivate-mark)
            ad-do-it
            (if (not forward)
                (isearch-repeat-backward)
                (goto-char (mark))
                (isearch-repeat-forward)))
        ad-do-it))

(defun convert-filename-to-executable (file)
    "Generate executable name from FILE."
    (if (eq system-type 'windows-nt)
        (concat (file-name-sans-extension file) ".exe")
        ;; linux
        (concat "./" (file-name-sans-extension file))))


(add-hook 'c++-mode-hook
    (lambda ()
        (unless (file-exists-p "Makefile")
            (set (make-local-variable 'compile-command)
                (let* ((file (file-name-nondirectory buffer-file-name))
                          (executable (convert-filename-to-executable file)))
                    (concat "g++ -g -Wall -o "
                        (file-name-sans-extension file)
                        " "
                        file
                        " -std=c++14 && "
                        executable))))))

(add-hook 'c-mode-hook
    (lambda ()
        (unless (file-exists-p "Makefile")
            (set (make-local-variable 'compile-command)
                (let* ((file (file-name-nondirectory buffer-file-name))
                          (executable (convert-filename-to-executable file)))
                    (concat "gcc -g -ansi -Wall -Wpedantic -Wextra -Wc++-compat -Wconversion -o "
                        (file-name-sans-extension file)
                        " "
                        file
                        " && "
                        executable))))))

(add-hook 'java-mode-hook
    (lambda ()
        (set (make-local-variable 'compile-command)
            (let* ((file (file-name-nondirectory buffer-file-name))
                      (executable (convert-filename-to-executable file)))
                (concat "javac "
                    file
                    " && java "
                    (file-name-sans-extension file))))))

(add-hook 'python-mode-hook
    (lambda ()
        (set (make-local-variable 'compile-command)
            (concat "python " buffer-file-name))))

(add-hook 'perl-mode-hook
    (lambda ()
        (set (make-local-variable 'compile-command)
            (concat "perl " buffer-file-name))))

;; encodings ===================================================================

(modify-coding-system-alist 'file "\\.log\\'" 'mac)

;; packages ====================================================================

;; list the repositories containing them
(package-initialize)
(setq package-enable-at-startup nil)
(setq package-archives '(("melpa" . "https://melpa.org/packages/")
                            ("gnu" . "https://elpa.gnu.org/packages/")
                            ("marmalade" . "https://marmalade-repo.org/packages/")))

;; Bootstrap `use-package'
(unless (package-installed-p 'use-package)
    (package-refresh-contents)
    (package-install 'use-package))

;; You can update all installed packages with U x in the *Packages* buffer.

;; ELPA is the original. I don't think it's really maintained anymore, but I'm not sure. I don't use it.

;; GNU is "official". It's maintained along with Emacs, which means things should always work but
;; updates and new packages don't come very often.

;; Marmalade is basically a website where you can upload a complete package,
;; and it will be added to the marmalade repo. You don't just submit a link to the package's upstream,
;; and it doesn't quite automate the creation of the package completely.
;; Unfortunately, it has been unmaintained for a while, but someone recently took it over
;; so it should be back and better at some point.

;; Melpa takes a URL to e.g. the EmacsWiki lisp area or a github repo,
;; and builds a package automatically from it. Thus it is usually at most
;; a day behind whatever it is tracking. Although it tracks upstream,
;; I've never had a problem in practice, and this is where most of my packages are from.
;; There is also Melpa Stable, which is like Melpa but grabs tagged revisions of the upstream
;; repo instead of the latest revision. Melpa stable has fewer packages than Melpa.

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defface font-lock-operator-face '((t ()))  "Face for highlighting operators." :group 'basic-faces)
(font-lock-add-keywords 'c-mode '(("[-+/\*&|<>=!^~%]" 0 'font-lock-operator-face)))
(font-lock-add-keywords 'c-mode '(("\\<[A-Z]+[A-Z_]+\\>" 0 'font-lock-constant-face))) ;; preprocessor_constant
(font-lock-add-keywords 'c-mode '(("\\<0[xX][0-9A-Fa-f]+\\>" 0 'font-lock-constant-face))) ;; hexadecimal numbers
(font-lock-add-keywords 'c-mode '(("\\<[\\-+]*[0-9]*\\.?[0-9]+\\([ulUL]+\\|[eE][\\-+]?[0-9]+\\)?\\>" 0 'font-lock-constant-face))) ;; integer/float/scientific numbers
(font-lock-add-keywords 'c++-mode '(("[-+/\*&|<>=!^~%]" 0 'font-lock-operator-face)))
(font-lock-add-keywords 'c++-mode '(("\\<[A-Z]+[A-Z_]+\\>" 0 'font-lock-constant-face))) ;; preprocessor_constant
(font-lock-add-keywords 'c++-mode '(("\\<0[xX][0-9A-Fa-f]+\\>" 0 'font-lock-constant-face))) ;; hexadecimal numbers
(font-lock-add-keywords 'c++-mode '(("\\<[\\-+]*[0-9]*\\.?[0-9]+\\([ulUL]+\\|[eE][\\-+]?[0-9]+\\)?\\>" 0 'font-lock-constant-face))) ;; integer/float/scientific numbers
(font-lock-add-keywords 'java-mode '(("[-+/\*&|<>=!^~%]" 0 'font-lock-operator-face)))

(setq auto-revert-interval 1)

(eval-when-compile
    (require 'use-package))

;; (use-package evil
;;     :ensure t
;;     :config
;;     (progn
;;         (evil-mode 1)
;;         (blink-cursor-mode 0)
;;         ;; @see https://bitbucket.org/lyro/evil/issue/511/let-certain-minor-modes-key-bindings
;;         (eval-after-load 'ggtags
;;             '(progn
;;                  (evil-make-overriding-map ggtags-mode-map 'normal)
;;                  ;; force update evil keymaps after ggtags-mode loaded
;;                  (add-hook 'ggtags-mode-hook #'evil-normalize-keymaps)))
;;         )
;;     )

(use-package nlinum
    :ensure t
    :config
    (progn
        (global-nlinum-mode 1)
        (set-face-attribute 'linum nil :foreground "#2b91af")

        ;;(setq nlinum-highlight-current-line 1)
        ;;(set-face-attribute 'nlinum-current-line nil :foreground "yellow")

        ;; Preset `nlinum-format' for minimum width.
        (defun my-nlinum-mode-hook ()
            (when nlinum-mode
                (setq-local nlinum-format
                    (concat "%" (number-to-string
                                    ;; Guesstimate number of buffer lines.
                                    (ceiling (log (max 1 (/ (buffer-size) 80)) 10)))
                        "d"))))
        (add-hook 'nlinum-mode-hook #'my-nlinum-mode-hook)
        )
    )

;; (use-package tabbar
;;     :ensure t
;;     :config
;;     (progn
;;         (setq tabbar-use-images nil)
;;         (setq tabbar-buffer-groups-function (lambda () (list "All")))
;;         (setq tabbar-separator '(2))
;;         (defun tabbar-add-tab (tabset object &optional append_ignored)
;;             "Add to TABSET a tab with value OBJECT if there isn't one there yet. If the tab is added, it is added at the beginning of the tab list, unless the optional argument APPEND is non-nil, in which case it is added at the end."
;;             (let ((tabs (tabbar-tabs tabset)))
;;                 (if (tabbar-get-tab object tabset)
;;                     tabs
;;                     (let ((tab (tabbar-make-tab object tabset)))
;;                         (tabbar-set-template tabset nil)
;;                         (set tabset (sort (cons tab tabs)
;;                                         (lambda (a b) (string< (buffer-name (car a)) (buffer-name (car b))))))))))
;;         (tabbar-mode t)
;;         )
;;     )

(use-package spaceline-config
    :ensure spaceline
    :config
    (progn
        (setq powerline-default-separator 'arrow) ;; alternates: arrow, arrow-fade, bar, box, brace, butt, chamfer, contour, curve, rounded, roundstub, slant, wave, zigzag, nil
        (spaceline-emacs-theme)
        (setq spaceline-highlight-face-func 'spaceline-highlight-face-modified)
        ;; (set-face-attribute 'spaceline-highlight-face nil :background "DarkGoldenRod")
        ;; (set-face-attribute 'spaceline-modified nil :background "DodgerBlue" :bold t)
        ;; (set-face-attribute 'spaceline-read-only nil :background "DimGray")
        ;; (set-face-attribute 'spaceline-unmodified nil :background "ForestGreen")
        )
    )

(use-package which-key
    :ensure t
    :config
    (which-key-mode))

(use-package ido
    :ensure t
    :config
    (ido-mode t))

(use-package ido-vertical-mode
    :ensure t
    :config
    (progn
        (ido-vertical-mode t)
        (setq ido-vertical-show-count t)
        (setq ido-vertical-define-keys 'C-n-C-p-up-and-down)))

(use-package smex
    :ensure t
    :config
    (smex-initialize))

(use-package csv-mode
    :ensure t
    :defer t)

(use-package ggtags
    :ensure t
    :defer t
    :init
    (add-hook 'c-mode-common-hook
        (lambda ()
            (when (derived-mode-p 'c-mode 'c++-mode 'java-mode)
                (ggtags-mode 1)
                )
            )
        )
    :config
    (progn
        (setq-local imenu-create-index-function #'ggtags-build-imenu-index)
        (defun gtags-root-dir ()
            "Returns GTAGS root directory or nil if doesn't exist."
            (with-temp-buffer
                (if (zerop (call-process "global" nil t nil "-pr"))
                    (buffer-substring (point-min) (1- (point-max)))
                    nil)))
        (defun gtags-update ()
            "Make GTAGS incremental update"
            (call-process "global" nil nil nil "-u"))
        (defun gtags-update-hook ()
            (when (gtags-root-dir)
                (gtags-update)))
        (add-hook 'after-save-hook #'gtags-update-hook)
        )
    )

(use-package neotree
    :ensure t
    :defer t
    :config
    (progn
        (setq neo-theme 'nerd)
        (setq neo-smart-open t)
        )
    )

(use-package ascii
    :ensure t
    :defer t)

(use-package indent-guide
    :ensure t
    :defer t
    :config
    (progn
        (setq indent-guide-recursive t)
        (set-face-foreground 'indent-guide-face "#404040")
        (setq indent-guide-char "¦")))

(use-package highlight-indentation
    :ensure t
    :defer t
    :init (add-hook 'prog-mode-hook 'highlight-indentation-mode)
    ;; :config
    ;; (progn
    ;;     (set-face-background 'highlight-indentation-face "#404040")
    ;;     (set-face-background 'highlight-indentation-current-column-face "yellow")
    ;;     )
    )

;; (use-package highlight-indent-guides
;;     :ensure t
;;     :defer t
;;     :init (add-hook 'prog-mode-hook 'highlight-indent-guides-mode)
;;     :config
;;     (progn
;;         (setq highlight-indent-guides-method 'character)
;;         (setq highlight-indent-guides-character ?\|)
;;         )
;;     )

(use-package web-mode
    :ensure t
    :defer t
    :mode (("\\.htm\\'" . web-mode))
    :mode (("\\.html\\'" . web-mode))
    :mode (("\\.php\\'" . web-mode))
    :config
    (progn
        (setq web-mode-markup-indent-offset 4)
        (setq web-mode-css-indent-offset 4)
        (setq web-mode-code-indent-offset 4)
        (setq web-mode-style-padding 4)
        (setq web-mode-script-padding 4)
        (setq web-mode-markup-indent-offset 4)
        (setq web-mode-enable-current-element-highlight t)
        (setq web-mode-enable-css-colorization t)
        (setq web-mode-enable-html-entities-fontification t)
        (copy-face 'font-lock-variable-name-face 'web-mode-html-attr-name-face)
        (copy-face 'default 'web-mode-html-attr-equal-face)
        (copy-face 'region 'web-mode-current-element-highlight-face))
    (set-face-attribute 'web-mode-html-tag-face nil :foreground "#569cd6")
    (set-face-attribute 'web-mode-html-entity-face nil :foreground "#ee8262")
    (set-face-attribute 'web-mode-html-tag-bracket-face nil :foreground "#569cd6"))

(use-package mips-log-mode)
(use-package mips-astm-mode)

(use-package column-enforce-mode
    :ensure t
    :defer t
    :config
    (setq column-enforce-column 80))

(use-package company
    :ensure t
    :defer t
    :init (add-hook 'after-init-hook 'global-company-mode)
    :config
    (setq company-idle-delay .3
        company-minimum-prefix-length 2
        company-clang-arguments '("-std=gnu++11")
        )
    )

(use-package company-c-headers
    :ensure t
    :ensure company
    :defer t
    :config
    (add-to-list 'company-backends 'company-c-headers))

(use-package flycheck
    :ensure t
    :defer t
    :init (add-hook 'after-init-hook #'global-flycheck-mode)
    )

;; (use-package magit
;;   :ensure t
;;   :config
;;   (setq magit-push-always-verify nil))

(use-package whitespace
    :ensure t
    :defer t
    :config
    (progn
        (setq whitespace-display-mappings
            ;; all numbers are Unicode codepoint in decimal. try (insert-char 182 ) to see it
            '(
                 (space-mark 32 [183]) ; 32 SPACE 183  MIDDLE DOT, 46 FULL STOP
                 (newline-mark 10 [182 10]) ; 10 LINE FEED
                 (tab-mark 9 [8594 9]) ; 9 TAB, 9655 WHITE RIGHT-POINTING TRIANGLE
                 ))
        (setq whitespace-style '(face spaces tabs newline space-mark tab-mark newline-mark))
        (setq whitespace-line-column 80)
        ;; In the above, the numbers are Unicode char code in decimal. Depending on your choice of font, some glyphs may not show up or correctly. If so, you can try the following glyphs.
        ;; Glyph    Unicode
        ;; Code Point
        ;; (Decimal)  Unicode Name
        ;; 183        MIDDLE DOT
        ;; 182        PILCROW SIGN
        ;; 8629       DOWNWARDS ARROW WITH CORNER LEFTWARDS
        ;; 8617       LEFTWARDS ARROW WITH HOOK
        ;; 9166       RETURN SYMBOL
        ;; 9655       WHITE RIGHT POINTING TRIANGLE
        ;; 9654       BLACK RIGHT-POINTING TRIANGLE
        ;; 8594       RIGHTWARDS ARROW
        ;; 8614       RIGHTWARDS ARROW FROM BAR
        ;; 8677       RIGHTWARDS ARROW TO BAR
        ;; 8680       RIGHTWARDS WHITE ARROW
        (set-face-attribute 'whitespace-empty nil :foreground "#666666")
        (set-face-attribute 'whitespace-hspace nil :foreground "#666666")
        (set-face-attribute 'whitespace-indentation nil :foreground "#666666")
        (set-face-attribute 'whitespace-line nil :foreground "#666666")
        (set-face-attribute 'whitespace-newline nil :foreground "#666666")
        (set-face-attribute 'whitespace-space nil :foreground "#666666" :bold t)
        (set-face-attribute 'whitespace-space-after-tab nil :foreground "#666666")
        (set-face-attribute 'whitespace-space-before-tab nil :foreground "#666666")
        (set-face-attribute 'whitespace-tab nil :foreground "#666666")
        (set-face-attribute 'whitespace-trailing nil :foreground "#666666")
        )
    )

(use-package anzu
    :ensure t
    :defer t
    :config
    (global-anzu-mode +1)
    )

(use-package multiple-cursors
    :ensure t
    :defer t)

(use-package rainbow-delimiters
    :ensure t
    :defer t
    :config
    (progn
        (set-face-attribute 'rainbow-delimiters-depth-1-face nil :foreground "sienna2" :bold t)
        (set-face-attribute 'rainbow-delimiters-depth-2-face nil :foreground "gold1")
        (set-face-attribute 'rainbow-delimiters-depth-3-face nil :foreground "green3")
        (set-face-attribute 'rainbow-delimiters-depth-4-face nil :foreground "dodger blue")
        (set-face-attribute 'rainbow-delimiters-depth-5-face nil :foreground "MediumOrchid2")
        (set-face-attribute 'rainbow-delimiters-depth-6-face nil :foreground "violet red")
        (set-face-attribute 'rainbow-delimiters-depth-7-face nil :foreground "brown")
        (set-face-attribute 'rainbow-delimiters-depth-8-face nil :foreground "salmon4")
        (set-face-attribute 'rainbow-delimiters-unmatched-face nil :foreground "red" :bold t :underline t)
        (add-hook 'prog-mode-hook 'rainbow-delimiters-mode)
        )
    )

;; M-x describe-unbound-keys
(use-package unbound
    :ensure t
    :defer t)

(use-package highlight-symbol
    :ensure t
    :defer t
    :config
    (progn
        (setq highlight-symbol-idle-delay 0.1)
        (highlight-symbol-mode 1)
        )
    )

(use-package rainbow-mode
    :ensure t
    :defer t
    :config
    (progn
        (add-hook 'web-mode-hook 'rainbow-mode)
        (add-hook 'emacs-lisp-mode-hook 'rainbow-mode)))

(use-package eww
    :ensure t
    :defer t
    :config
    (progn
        (setq shr-blocked-images ".*")
        ;;(setq eww-header-line-format "%u: %t")
        (setq shr-use-fonts nil)
        (set-face-attribute 'shr-link nil :foreground "#569cd6" :underline t)
        ;;(add-hook 'eww-after-render-hook 'my-set-eww-buffer-title)
        )
    )

;; (require 'volatile-highlights) ;; Highlight the latest changes in the buffer
;; (volatile-highlights-mode t)

;; (use-package elfeed ;; https://github.com/skeeto/elfeed
;;   :ensure t
;;   :config
;;   (setq elfeed-feeds
;;      '("http://www.phoronix.com/rss.php"
;;        "http://feeds.feedburner.com/tweakers/mixed")))

;; ;; g: refresh view of the feed listing
;; ;; G: fetch feed updates from the servers
;; ;; s: update the search filter (see tags)
;; From the search buffer there are a number of ways to interact with entries. Entries are selected by placing the point over an entry. Multiple entries are selected at once by using an active region.

;;     RET: view selected entry in a buffer
;;     b: open selected entries in your browser (browse-url)
;;     y: copy selected entries URL to the clipboard
;;     r: mark selected entries as read
;;     u: mark selected entries as unread
;;     +: add a specific tag to selected entries
;;     -: remove a specific tag from selected entries

;; (use-package visual-regexp
;;   :ensure t)

(use-package scratch
    :ensure t
    :defer t)

;; extensies aan modes koppelen ================================================

(setq auto-mode-alist (cons '("\\.hhp" . conf-windows-mode) auto-mode-alist))
(setq auto-mode-alist (cons '("\\.rc" . c-mode) auto-mode-alist))
(setq auto-mode-alist (cons '("\\.a51" . asm-mode) auto-mode-alist))
(setq auto-mode-alist (cons '("\\.m" . octave-mode) auto-mode-alist))
(setq auto-mode-alist (cons '("\\.page" . web-mode) auto-mode-alist))

;; keys ========================================================================

;; keys
(defvar my-keys-minor-mode-map (make-keymap) "The my-keys-minor-mode keymap.")
(define-key my-keys-minor-mode-map (kbd "C-x k") 'kill-buffer-and-window)
(define-key my-keys-minor-mode-map (kbd "<f5>") 'revert-buffer-no-confirm)
(define-key my-keys-minor-mode-map (kbd "<f6>")
    (lambda ()
        (interactive)
        (setq current-prefix-arg '(4))
        (call-interactively 'compile)
        )
    )
(define-key my-keys-minor-mode-map (kbd "C-+") 'text-scale-increase)
(define-key my-keys-minor-mode-map (kbd "C--") 'text-scale-decrease)
(define-key my-keys-minor-mode-map (kbd "C-<wheel-up>") 'text-scale-increase)
(define-key my-keys-minor-mode-map (kbd "C-<wheel-down>") 'text-scale-decrease)
(define-key my-keys-minor-mode-map (kbd "<C-tab>") 'bury-buffer)
(define-key my-keys-minor-mode-map (kbd "C-c C-f")
    (lambda ()
        (interactive)
        (indent-region-or-buffer)
        (untabify (point-min) (point-max))
        (delete-trailing-whitespace)
        )
    )
(define-key my-keys-minor-mode-map (kbd "C-/") 'comment-or-uncomment-region)
(define-key my-keys-minor-mode-map (kbd "C-c ;") 'comment-box)
(define-key my-keys-minor-mode-map (kbd "C-a") 'mark-whole-buffer)
;; (define-key my-keys-minor-mode-map (kbd "C-c m") 'minimap-toggle) ;; brol
(define-key my-keys-minor-mode-map (kbd "C-c i") 'ascii-display)
(define-key my-keys-minor-mode-map (kbd "C-c g") 'goto-line)
(define-key my-keys-minor-mode-map (kbd "C-c r") 'load-dot-emacs)
(define-key my-keys-minor-mode-map (kbd "C-c o") 'occur)
(define-key my-keys-minor-mode-map (kbd "C-c v") 'visual-line-mode)
(define-key my-keys-minor-mode-map (kbd "C-c w") 'whitespace-mode)
;; (define-key my-keys-minor-mode-map (kbd "C-c l") 'list-colors-display) see M-x list-colors-...
(define-key my-keys-minor-mode-map (kbd "C-c s") 'switch-to-scrath)
(define-key my-keys-minor-mode-map (kbd "C-c C-s") 'scratch)
(define-key my-keys-minor-mode-map (kbd "C-c d") 'draw-line)
(define-key my-keys-minor-mode-map (kbd "C-c n") 'neotree-toggle)
(define-key my-keys-minor-mode-map (kbd "C-c e") 'open-dot-emacs)
(define-key my-keys-minor-mode-map (kbd "C-c b") 'flush-blank-lines)
(define-key my-keys-minor-mode-map (kbd "<backtab>") 'tab-to-tab-stop) ; Force hard tab
(define-key my-keys-minor-mode-map (kbd "C-SPC") 'company-complete)
(define-key my-keys-minor-mode-map (kbd "C-<f1>") 'replace-html-entities-region)
(define-key my-keys-minor-mode-map (kbd "C-<f2>") 'high-to-low-astm)
(define-key my-keys-minor-mode-map (kbd "C-<f3>") 'low-to-high-astm)
(define-key my-keys-minor-mode-map (kbd "C-S-m") 'mc/edit-lines)
(define-key my-keys-minor-mode-map (kbd "C-c l") 'list-packages)
(define-key my-keys-minor-mode-map (kbd "C-S-<mouse-1>")
    (lambda (event)
        (interactive "e")
        (goto-char
            (posn-point
                (event-start event)
                )
            )
        (highlight-symbol-at-point)
        )
    )
(define-key my-keys-minor-mode-map (kbd "M-x") 'smex)
(define-key my-keys-minor-mode-map (kbd "S--") 'indent-rigidly-left-to-tab-stop)
(define-key my-keys-minor-mode-map (kbd "S-+") 'indent-rigidly-right-to-tab-stop)
(define-key my-keys-minor-mode-map (kbd "C-M-<mouse-1>") 'ggtags-find-tag-dwim)
(define-key my-keys-minor-mode-map (kbd "C-c <tab>") 'indent-rigidly)
(define-key my-keys-minor-mode-map (kbd "M-/") 'ggtags-find-tag-dwim)
(define-key my-keys-minor-mode-map (kbd "M-,") 'ggtags-prev-mark)
(define-key my-keys-minor-mode-map (kbd "M-.") 'ggtags-next-mark)
(define-key my-keys-minor-mode-map (kbd "C-M-<mouse-1>") 'ggtags-find-tag-dwim)
;; (define-key dired-mode-map (kbd "RET") 'dired-find-alternate-file)
;; (define-key dired-mode-map (kbd "<mouse-1>") 'dired-mouse-find-alternate-file)
(windmove-default-keybindings 'meta) ; Springen van venster met M-<up|left|down|right>
(define-minor-mode my-keys-minor-mode
    "A minor mode so that my key settings override annoying major modes."
    t " my-keys" 'my-keys-minor-mode-map)
(my-keys-minor-mode 1)

(load-theme 'marten)

(setq gc-cons-threshold 800000) ;; reset gc treshold

;; (message "Configuration file read to end in %s" (emacs-init-time))
(provide 'emacs)

;;; .emacs ends here
