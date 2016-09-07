(deftheme marten "Marten's personal theme")

(custom-theme-set-faces
    'marten

    '(default ((t (:foreground "#bebebe" :background "#1e1e1e"))))
    '(region ((t (:background "#0e4583"))))
    '(linum ((t (:foreground "#2b91af"))))

    '(font-lock-builtin-face ((t (:foreground "#569cd6"))))
    '(font-lock-preprocessor-face ((t (:foreground "#9b9b9b"))))
    '(font-lock-comment-face ((t (:foreground "#228b22"))))
    '(font-lock-constant-face ((t (:foreground "#ee8262"))))
    '(font-lock-doc-face ((t (:foreground "#228b22" :italic t))))
    '(font-lock-keyword-face ((t (:foreground "#569cd6"))))
    '(font-lock-string-face ((t (:foreground "#ff4646"))))
    '(font-lock-type-face ((t (:foreground "#569cd6"))))
    '(font-lock-variable-name-face ((t (:foreground "#ff80ff"))))
    '(font-lock-warning-face ((t (:foreground "#ff0000" :bold ultra-bold))))
    '(font-lock-function-name-face ((t (:foreground "#00bfff" :slant italic))))
    '(font-lock-operator-face ((t (:foreground "turquoise1")))) ;; Must be defined manually

    '(hl-line ((t (:background "#292929"))))

    '(whitespace-empty ((t (:foreground "#666666"))))
    '(whitespace-hspace ((t (:foreground "#666666"))))
    '(whitespace-indentation ((t (:foreground "#666666"))))
    '(whitespace-line ((t (:foreground "#666666"))))
    '(whitespace-newline ((t (:foreground "#666666"))))
    '(whitespace-space ((t (:foreground "#666666" :bold t))))
    '(whitespace-space-after-tab ((t (:foreground "#666666"))))
    '(whitespace-space-before-tab ((t (:foreground "#666666"))))
    '(whitespace-tab ((t (:foreground "#666666"))))
    '(whitespace-trailing ((t (:foreground "#666666"))))

    '(spaceline-highlight-face ((t (:background "DarkGoldenRod"))))
    '(spaceline-modified ((t (:background "DodgerBlue" :bold t))))
    '(spaceline-read-only ((t (:background "DimGray"))))
    '(spaceline-unmodified ((t (:background "ForestGreen"))))

    '(rainbow-delimiters-depth-1-face ((t (:foreground "sienna2" :bold t))))
    '(rainbow-delimiters-depth-2-face ((t (:foreground "gold1"))))
    '(rainbow-delimiters-depth-3-face ((t (:foreground "green3"))))
    '(rainbow-delimiters-depth-4-face ((t (:foreground "dodger blue"))))
    '(rainbow-delimiters-depth-5-face ((t (:foreground "MediumOrchid2"))))
    '(rainbow-delimiters-depth-6-face ((t (:foreground "violet red"))))
    '(rainbow-delimiters-depth-7-face ((t (:foreground "brown"))))
    '(rainbow-delimiters-depth-8-face ((t (:foreground "salmon4"))))
    '(rainbow-delimiters-unmatched-face ((t (:foreground "red" :bold t :underline t))))

    '(shr-link ((t (:foreground "#569cd6" :underline t))))

    '(tabbar-default ((t (:background "DimGray"))))
    '(tabbar-unselected ((t (:inherit tabbar-default))));; ((t (:background "gray50"))))
    '(tabbar-selected ((t (:inherit tabbar-default :background "SteelBlue4"))))
    '(tabbar-highlight ((t (:inherit tabbar-default :background "SteelBlue3" :bold t))))
    '(tabbar-button ((t (:inherit tabbar-default))))
    '(tabbar-button-highlight ((t (:inherit tabbar-highlight))))
    '(tabbar-separator-face ((t (:width 5))))
    )

;;;###autoload
(when load-file-name
    (add-to-list 'custom-theme-load-path
        (file-name-as-directory (file-name-directory load-file-name))))

(provide-theme 'marten)
