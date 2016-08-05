
;; MIPS translator astm mode
;; Written by Martijn Saelens 21/05/2015 14:43

;; http://emacswiki.org/emacs/ModeTutorial

(defvar mips-log-mode-hook nil)

(add-to-list 'auto-mode-alist '("\\.scr\\'" . mips-astm-mode))

;; GEBRUIK REGEX-OPT !!!! BELANGRIJK
(defconst mips-astm-font-lock-keywords
  (list
   '("\\(|\\|\\^\\|~\\|&\\|\\\\\\)" . font-lock-builtin-face)
   '("\\(<ENQ>\\|<EOT>\\|<STX>\\|<ETX>\\|<STB>\\|<ETb>\\|<CR>\\|<LF>\\)" . font-lock-constant-face)
   )
  "Highlighting expressions for MIPS astm mode")

(defun mips-astm-mode ()
  "Major mode for editing MIPS translator astm files"
  (interactive)
  (kill-all-local-variables)
;  (set-syntax-table mips-astm-mode-syntax-table)
  (set (make-local-variable 'font-lock-defaults) '(mips-astm-font-lock-keywords))
  (setq major-mode 'mips-astm-mode)
  (setq mode-name "MIPSAstm")
  (run-hooks 'mips-astm-mode-hook))

(defun high-to-low-astm ()
  (interactive)
  (let ((index 1))
	(beginning-of-buffer)
	(while (not (eobp))
	  ;; insert framenumber
	  (beginning-of-line)
	  (insert (number-to-string index))
	  (setq index (mod (+ index 1) 8))
	  ;; insert end chars and checksum
	  (beginning-of-line)
	  (let ((sum 16)) ;; ...<CR><ETX>... = 13 + 3
		(while (not (eolp))
		  (setq sum (mod (+ sum (get-byte)) 256))
		  (forward-char)
		  )
		(insert "<CR><ETX>" (format "%02X" sum) "<CR><LF>")
		)
	  ;; insert begin char
	  (beginning-of-line)
	  (insert "<STX>")
	  (forward-line 1)
	  )
	(end-of-buffer)
	(newline)
	(insert "<EOT>")
	(beginning-of-buffer)
	(insert "<ENQ>")
	(newline)
	)
  )

(defun low-to-high-astm ()
  (interactive)
  (beginning-of-buffer)
  (let ((begin (point)))
	(forward-line 1)
	(delete-region begin (point))
	)
  (beginning-of-buffer)
  (while (search-forward-regexp "\\(^<STX>[[:digit:]]\\)\\|\\(<CR><ETX>[[:xdigit:]]\\{2\\}<CR><LF>$\\)" nil t) 
	(replace-match "" nil t nil)
	)
  (end-of-buffer)
  (let ((end (point)))
	(forward-line -1)
	(end-of-line)
	(delete-region (point) end)
	)
  )

(provide 'mips-astm-mode)
