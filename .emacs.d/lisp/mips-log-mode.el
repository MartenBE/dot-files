
;; MIPS translator log mode
;; Written by Martijn Saelens 21/05/2015 14:43

;; http://emacswiki.org/emacs/ModeTutorial

(defvar mips-log-mode-hook nil)

;; (defvar mips-log-mode-map
;;   (let ((map (make-keymap)))
;;     (define-key map "\C-c r" 'mips-log-remove-clutter)
;;     map)
;;   "Keymap for MIPS log mode")

(add-to-list 'auto-mode-alist '("\\.log\\'" . mips-log-mode))

;; GEBRUIK REGEX-OPT !!!! BELANGRIJK
(defconst mips-log-font-lock-keywords
  (list
   '("^Xmt\\|^Rdl" . font-lock-function-name-face)
   '("^Operating hardware\\|^Operating system\\|^Command line\\|^Kit\\|^User\\|^Host\\|^Process id" . font-lock-builtin-face)
   '("error\\|ERROR\\|Terminating\\|terminated" . font-lock-warning-face)
   )
  "Highlighting expressions for MIPS log mode")

(defvar mips-log-mode-syntax-table
  (let ((st (make-syntax-table)))
	(modify-syntax-entry ?* ". 12" st)
	(modify-syntax-entry ?\n ">" st)
	;; (modify-syntax-entry ? "|" st)
	;; (modify-syntax-entry ? "|" st)
	(modify-syntax-entry ?< "|" st)
	(modify-syntax-entry ?> "|" st)
	(modify-syntax-entry ?- "\\" st)
    st)
  "Syntax table for mips-log-mode")

(defun mips-log-mode ()
  "Major mode for editing MIPS translator log files"
  (interactive)
  (kill-all-local-variables)
  (set-syntax-table mips-log-mode-syntax-table)
  (set (make-local-variable 'font-lock-defaults) '(mips-log-font-lock-keywords))
  (setq major-mode 'mips-log-mode)
  (setq mode-name "MIPSLog")
  (run-hooks 'mips-log-mode-hook))

(provide 'mips-log-mode)
