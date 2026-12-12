;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Place your private configuration here! Remember, you do not need to run 'doom
;; sync' after modifying this file!


;; Some functionality uses this to identify you, e.g. GPG configuration, email
;; clients, file templates and snippets. It is optional.
;; (setq user-full-name "John Doe"
;;       user-mail-address "john@doe.com")

;; Doom exposes five (optional) variables for controlling fonts in Doom:
;;
;; - `doom-font' -- the primary font to use
;; - `doom-variable-pitch-font' -- a non-monospace font (where applicable)
;; - `doom-big-font' -- used for `doom-big-font-mode'; use this for
;;   presentations or streaming.
;; - `doom-symbol-font' -- for symbols
;; - `doom-serif-font' -- for the `fixed-pitch-serif' face
;;
;; See 'C-h v doom-font' for documentation and more examples of what they
;; accept. For example:
;;
;;(setq doom-font (font-spec :family "Fira Code" :size 12 :weight 'semi-light)
;;      doom-variable-pitch-font (font-spec :family "Fira Sans" :size 13))
;;
;; If you or Emacs can't find your font, use 'M-x describe-font' to look them
;; up, `M-x eval-region' to execute elisp code, and 'M-x doom/reload-font' to
;; refresh your font settings. If Emacs still can't find your font, it likely
;; wasn't installed correctly. Font issues are rarely Doom issues!

;; There are two ways to load a theme. Both assume the theme is installed and
;; available. You can either set `doom-theme' or manually load a theme with the
;; `load-theme' function. This is the default:
;; (setq doom-theme 'doom-one)
(setq doom-theme 'doom-ir-black-soft)
; (setq doom-theme 'compline)

;; This determines the style of line numbers in effect. If set to `nil', line
;; numbers are disabled. For relative line numbers, set this to `relative'.
(setq display-line-numbers-type t)

;; If you use `org' and don't want your org files in the default location below,
;; change `org-directory'. It must be set before org loads!
;; (setq org-directory "~/org/")


;; Whenever you reconfigure a package, make sure to wrap your config in an
;; `after!' block, otherwise Doom's defaults may override your settings. E.g.
;;
;;   (after! PACKAGE
;;     (setq x y))
;;
;; The exceptions to this rule:
;;
;;   - Setting file/directory variables (like `org-directory')
;;   - Setting variables which explicitly tell you to set them before their
;;     package is loaded (see 'C-h v VARIABLE' to look up their documentation).
;;   - Setting doom variables (which start with 'doom-' or '+').
;;
;; Here are some additional functions/macros that will help you configure Doom.
;;
;; - `load!' for loading external *.el files relative to this one
;; - `use-package!' for configuring packages
;; - `after!' for running code after a package has loaded
;; - `add-load-path!' for adding directories to the `load-path', relative to
;;   this file. Emacs searches the `load-path' when you load packages with
;;   `require' or `use-package'.
;; - `map!' for binding new keys
;;
;; To get information about any of these functions/macros, move the cursor over
;; the highlighted symbol at press 'K' (non-evil users must press 'C-c c k').
;; This will open documentation for it, including demos of how they are used.
;; Alternatively, use `C-h o' to look up a symbol (functions, variables, faces,
;; etc).
;;
;; You can also try 'gd' (or 'C-c c d') to jump to their definition and see how
;; they are implemented.
;;




;; Custom configuration

;; =============
;; Font Settings
;; =============
(setq doom-font (font-spec :family "Iosevka NF" :size 22))

;; =========================================
;; Evil Mode Setup (Inspired by Joshuablais)
;; =========================================
;; Evil-escape sequence
(setq-default evil-escape-key-sequence "jj")
(setq-default evil-escape-delay 0.5)
; Don't move cursor back when exiting insert mode
(setq evil-move-cursor-back nil)
;; granular undo with evil mode
(setq evil-want-fine-undo t)
;; Enable paste from system clipboard with C-v in insert mode
(evil-define-key 'insert global-map (kbd "C-v") 'clipboard-yank)

;; ============
;; Org Settings
;; ============
(setq deft-directory "~/Nextcloud/org/"
      deft-extensions '("org" "txt")
      deft-recursive t)

(setq org-directory "~/Nextcloud/org/")

(setq org-agenda-files '("~/Nextcloud/org/"
                         "~/Nextcloud/org/journal/"))

;; auto-tangle after saving file
(after! org
        (add-hook 'after-save-hook #'org-babel-tangle))

;; Headings Settings (inspired by DT's config)
(custom-theme-set-faces!
'doom-one
'(org-level-5 :inherit outline-3 :height 1.0)
'(org-level-4 :inherit outline-3 :height 1.0)
'(org-level-3 :inherit outline-3 :height 1.1)
'(org-level-2 :inherit outline-2 :height 1.2)
'(org-level-1 :inherit outline-1 :height 1.3)
'(org-document-title  :height 1.4 :bold t :underline nil))

(setq org-journal-date-prefix "#+TITLE: "
      org-journal-time-prefix ""
      org-journal-time-format ""
      org-journal-date-format "%a, %Y-%m-%d"
      org-journal-file-format "%Y-%m-%d.org")

;; set roam directory
(setq org-roam-directory "~/Nextcloud/org/roam")

;; org-pomodoro configuration
(after! org-pomodoro
  (setq

        ;; cnfigure timer duration
        org-pomodoro-length 25
        org-pomodoro-short-break-length 5
        org-pomodoro-long-break-length 15

        ;; configure sounds for timeouts
        org-pomodoro-finished-sound "sounds/pomodo-sound-emacs.mp3"
        org-pomodoro-short-break-sound "sounds/pomodo-sound-emacs.mp3"
        org-pomodoro-long-break-sound "sounds/pomodo-sound-emacs.mp3"

        ;; enable sound playback
        org-pomodoro-finished-sound-p t
        org-pomodoro-short-break-sound-p t
        org-pomodoro-long-break-sound-p t))


;; ===========================================
;; Markdown Settings (inspired by DT's config)
;; ===========================================
(custom-set-faces
 '(markdown-header-face ((t (:inherit font-lock-function-name-face :weight bold :family "variable-pitch"))))
 '(markdown-header-face-1 ((t (:inherit markdown-header-face :height 1.3))))
 '(markdown-header-face-2 ((t (:inherit markdown-header-face :height 1.2))))
 '(markdown-header-face-3 ((t (:inherit markdown-header-face :height 1.1))))
 '(markdown-header-face-4 ((t (:inherit markdown-header-face :height 1.0))))
 '(markdown-header-face-5 ((t (:inherit markdown-header-face :height 1.0)))))

;; ========================================
;; Dired Settings
;; ========================================
;; set trash directory
(setq delete-by-moving-to-trash t
      trash-directory "~/.local/share/Trash/files/")
;; set default programs
(use-package dired-open
  :config
  (setq dired-open-extensions '(
                                ;; media
                                ("gif" . "sxiv")
                                ("jpg" . "sxiv")
                                ("png" . "sxiv")
                                ("mkv" . "mpv")
                                ("mp4" . "mpv")
                                ;; pdfs
                                ;; ("pdf" . "okular")
                                ("pdf" . "zathura")
                                ;; office
                                ("docx" . "libreoffice")
                                ("odt" . "libreoffice")
                                ("pptx" . "libreoffice")
                                ("odp" . "libreoffice")
                                ("xlsx". "libreoffice"))))

;; ===========
;; P4 Settings
;; ===========
;; enable p4 syntax support
(use-package p4-ts-mode)

;; ==================
;; Tabs Configuration
;; ==================
;; Moving between tabs configuration (inspired by Joshuablais)
(map! :ni "<C-tab>"   #'centaur-tabs-forward
      :ni "<C-iso-lefttab>" #'centaur-tabs-backward)


;; Org Latex Configuration
;; (setq org-latex-listings 't)
;; (setq org-latex-src-block-backend 'listings)
;; (with-eval-after-load 'ox-latex
;; (add-to-list 'org-latex-classes
;;              '("org-plain-latex"
;;                "\\documentclass{article}
;;            [NO-DEFAULT-PACKAGES]
;;            [PACKAGES]
;;            [EXTRA]"
;;                ("\\section{%s}" . "\\section*{%s}")
;;                ("\\subsection{%s}" . "\\subsection*{%s}")
;;                ("\\subsubsection{%s}" . "\\subsubsection*{%s}")
;;                ("\\paragraph{%s}" . "\\paragraph*{%s}")
;;                ("\\subparagraph{%s}" . "\\subparagraph*{%s}"))))
;; (setq TeX-engine 'luatex)

;; Latex template by GeneKao on GitHub
(setq org-latex-pdf-process
      '("latexmk -pdflatex='pdflatex -interaction nonstopmode' -pdf -bibtex -f %f"))



(unless (boundp 'org-latex-classes)
  (setq org-latex-classes nil))

(add-to-list 'org-latex-classes
             '("article"
               "\\documentclass[11pt,a4paper]{article}
\\usepackage[utf8]{inputenc}
\\usepackage[T1]{fontenc}
\\usepackage{fixltx2e}
\\usepackage{graphicx}
\\usepackage{longtable}
\\usepackage{float}
\\usepackage{wrapfig}
\\usepackage{rotating}
\\usepackage[normalem]{ulem}
\\usepackage{amsmath}
\\usepackage{textcomp}
\\usepackage{marvosym}
\\usepackage{wasysym}
\\usepackage{amssymb}
\\usepackage{hyperref}
\\usepackage{mathpazo}
\\usepackage{color}
\\usepackage{enumerate}
\\usepackage{listings} % custom
\\definecolor{bg}{rgb}{0.95,0.95,0.95}
\\tolerance=1000
      [NO-DEFAULT-PACKAGES]
      [PACKAGES]
      [EXTRA]
\\linespread{1.1}
\\hypersetup{pdfborder=0 0 0}"
               ("\\section{%s}" . "\\section*{%s}")
               ("\\subsection{%s}" . "\\subsection*{%s}")
               ("\\subsubsection{%s}" . "\\subsubsection*{%s}")
               ("\\paragraph{%s}" . "\\paragraph*{%s}")))

(global-visual-line-mode) ;; wrap text everywhere

(setq avy-all-windows 't) ;; enable avy for all visible windows

;; ===============
;; Centered Cursor
;; ===============
;; enable everywhere
(global-centered-cursor-mode)
;; fix cursor getting stuck after pressing C-u/C-d at the end/beginning of the file
(after! centered-cursor-mode
  (put 'evil-scroll-down 'scroll-command nil)
  (put 'evil-scroll-up   'scroll-command nil)
  (setq ccm-recenter-at-end-of-file t))

;; ========
;; Calendar
;; ========
;; set first day of the week to Monday
(setq calendar-week-start-day 1)

;; =====================================
;; fontaine setup (switch between fonts)
;; =====================================
;; define fonts
(use-package fontaine
  :demand t
  :config
  ;; read this first: https://protesilaos.com/emacs/fontaine
  ;; NOTE: You may need to run nerd-icons-install-fonts to make icons work on Doom Emacs
    (setq fontaine-presets
        '((writing
            :default-family "Inter"
            :default-height 165
            :line-spacing 1
            )
            (coding
            :default-family "Iosevka NF"
            :default-height 165
            :line-spacing 1
            ))))
;; set default font
(fontaine-set-preset 'coding)
;; keybinding to toggle font change
(map! :leader
      :desc "Toggle fontaine preset" "e f" #'fontaine-toggle-preset) ;; shortcut to switch between different fonts

;; =============
;; Olivetti mode
;; =============
(map! :leader
       :desc "Enable Olivetti Mode" "e o" #'olivetti-mode)


;; ==================
;; VHDL Mode
;; ==================
(after! vhdl-mode
  (setq vhdl-compiler "GHDL")
  (setf (nth 2 (assoc "GHDL" vhdl-compiler-alist))
        "-i --workdir=\\1 --ieee=synopsys -fexplicit --std=08 "))


;; ====================
;; RSS Reader (elfeed)
;; ====================
(require 'elfeed-goodies)
(elfeed-goodies/setup)
(setq elfeed-goodies/entry-pane-size 0.99)
(add-hook 'elfeed-show-mode-hook #'olivetti-mode)
;; keybindings
;; open elfeed
(map! :leader
       :desc "Open elfeed" "e r" #'elfeed)
;; update feeds
(map! :leader
      :desc "Update feeds" "r u" #'elfeed-update)


;; feeds
(after! elfeed
    (setq elfeed-feeds
          '(
            ;; ("https://planet.emacslife.com/atom.xml" blog)
            ("https://mkaz.blog/rss.xml" blog)
            ("https://tarneo.fr/posts/index.xml" blog)
            ("https://notnapoleon.net/index.xml" blog)
            ("https://gabevenberg.com/index.xml" blog)
            ("https://port19.xyz/rss.xml" blog)
            ("https://joshblais.com/index.xml" blog)
            ("https://theprivacydad.com/feed/" blog)
            ("https://nic-olas.me/rss.xml" blog)
            ("https://lukesmith.xyz/rss" blog)
            ("https://www.ssp.sh/index.xml" blog)
            ("https://www.dedoimedo.com/rss_feed.xml" blog)
            ("https://scottnesbitt.net/ossmusings/feed.xml" blog)
            ("https://angelos.sh/blog/index.xml" blog)

            ("https://feeds.bbci.co.uk/news/rss.xml" news top_stories)
            ("https://feeds.bbci.co.uk/news/technology/rss.xml" news tech)
            ("https://www.theregister.com/?lab_viewport=rss" news tech)))

    (setq-default elfeed-search-filter "@6-months-ago"))
