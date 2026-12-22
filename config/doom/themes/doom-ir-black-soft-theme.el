;;; doom-ir-black-soft-theme.el --- a softer take on doom-ir-black -*- lexical-binding: t; no-byte-compile: t; -*-
;;
;; A Doom Emacs theme with a pure black background and softer, less saturated
;; colours.
;;
;; Inspired by `doom-ir-black' by Kevin Kainan Li:
;;   https://github.com/legendre6891
;; which is part of doom-themes:
;;   https://github.com/doomemacs/themes
;; which in turn is a port of the Vim colorscheme ir_black:
;;   https://github.com/twerth/ir_black
;;
;; Released under the MIT license, like doom-themes.
;;
;;; Commentary:
;;
;; Installation (Doom Emacs): save this file as
;; `doom-ir-black-soft-theme.el' in the `themes' folder of your Doom config
;; (e.g. ~/.config/doom/themes/), then add to config.el:
;;
;;   (setq doom-theme 'doom-ir-black-soft)
;;
;;; Code:

(require 'doom-themes)


;;
;;; Variables

(defgroup doom-ir-black-soft-theme nil
  "Options for the `doom-ir-black-soft' theme."
  :group 'doom-themes)

(defcustom doom-ir-black-soft-brighter-comments nil
  "If non-nil, comments will be highlighted in more vivid colors."
  :group 'doom-ir-black-soft-theme
  :type 'boolean)

(defcustom doom-ir-black-soft-padded-modeline doom-themes-padded-modeline
  "If non-nil, adds a 4px padding to the mode-line.
Can be an integer to determine the exact padding."
  :group 'doom-ir-black-soft-theme
  :type '(or integer boolean))


;;
;;; Theme definition

(def-doom-theme doom-ir-black-soft
  "A softer variant inspired by `doom-ir-black'."

  ;; name        default   256       16
  ((bg         '("#000000" "black"   "black"        ))
   (fg         '("#cfccc3" "#cfccc3" "brightwhite"  ))

   ;; These are off-color variants of bg/fg, used primarily for `solaire-mode',
   ;; but can also be useful as a basis for subtle highlights (e.g. for hl-line
   ;; or region), especially when paired with the `doom-darken', `doom-lighten',
   ;; and `doom-blend' helper functions.
   (bg-alt     '("#121212" "black"   "black"        ))
   (fg-alt     '("#5B6268" "#2d2d2d" "white"        ))

   ;; These should represent a spectrum from bg to fg, where base0 is a starker
   ;; bg and base8 is a starker fg. For example, if bg is light grey and fg is
   ;; dark grey, base0 should be white and base8 should be black.
   (base0      '("#1B2229" "black"   "black"        ))
   (base1      '("#1c1f24" "#1e1e1e" "brightblack"  ))
   (base2      '("#202328" "#2e2e2e" "brightblack"  ))
   (base3      '("#23272e" "#262626" "brightblack"  ))
   (base4      '("#3f444a" "#3f3f3f" "brightblack"  ))
   (base5      '("#5B6268" "#525252" "brightblack"  ))
   (base6      '("#73797e" "#6b6b6b" "brightblack"  ))
   (base7      '("#9ca0a4" "#979797" "brightblack"  ))
   (base8      '("#DFDFDF" "#dfdfdf" "white"        ))

   (white      '("#ffffff" "#ffffff" "white"))
   (grey       base4)
   (red        '("#d98a82" "#d98a82" "red"          ))
   (orange     '("#cdb078" "#cdb078" "brightred"    ))
   (orange-alt '("#dcc0a4" "#dcc0a4" "brightred"    ))
   (green      '("#a9c98a" "#a9c98a" "green"        ))
   (green-alt  '("#98b598" "#98b598" "green"        ))
   (teal       '("#4f9494" "#4f9494" "brightgreen"  ))
   (yellow     '("#d9d9ac" "#d9d9ac" "yellow"       ))
   (blue       '("#92b4d4" "#92b4d4" "brightblue"   ))
   (dark-blue  '("#2257A0" "#2257A0" "blue"         ))
   (magenta    '("#cc92cb" "#cc92cb" "magenta"      ))
   (violet     '("#a5a0c8" "#a5a0c8" "brightmagenta"))
   (cyan       '("#b4b3d6" "#b4b3d6" "brightcyan"   ))
   (dark-cyan  '("#5699AF" "#5699AF" "cyan"         ))

   ;; face categories -- required for all themes
   (highlight      blue)
   (vertical-bar   base5)
   (selection      cyan)
   (builtin        magenta)
   (comments       (if doom-ir-black-soft-brighter-comments dark-cyan base5))
   (doc-comments   (doom-lighten (if doom-ir-black-soft-brighter-comments dark-cyan base5) 0.25))
   (constants      green-alt)
   (functions      orange-alt)
   (keywords       blue)
   (methods        cyan)
   (operators      fg)
   (type           yellow)
   (strings        green)
   (variables      (doom-lighten magenta 0.4))
   (numbers        magenta)
   (region         `(,(doom-lighten (car bg-alt) 0.15) ,@(doom-lighten (cdr base0) 0.35)))
   (error          red)
   (warning        yellow)
   (success        green)
   (vc-modified    orange)
   (vc-added       green)
   (vc-deleted     red)

   ;; custom categories
   (-modeline-pad
    (when doom-ir-black-soft-padded-modeline
      (if (integerp doom-ir-black-soft-padded-modeline) doom-ir-black-soft-padded-modeline 4)))

   (modeline-fg          fg)
   (modeline-fg-alt      base5)
   (modeline-bg          base4)
   (modeline-bg-inactive base3))


  ;;;; Base theme face overrides
  (((font-lock-comment-face &override)
    :background (if doom-ir-black-soft-brighter-comments (doom-lighten bg 0.05) 'unspecified))
   ((line-number &override) :foreground base5)
   ((line-number-current-line &override) :foreground "#d9d9ac" :weight 'bold)
   (mode-line
    :background modeline-bg :foreground modeline-fg
    :box (if -modeline-pad `(:line-width ,-modeline-pad :color ,modeline-bg)))
   (mode-line-inactive
    :background modeline-bg-inactive :foreground modeline-fg-alt
    :box (if -modeline-pad `(:line-width ,-modeline-pad :color ,modeline-bg-inactive)))

   ;;;; css-mode <built-in> / scss-mode
   (css-proprietary-property :foreground orange)
   (css-property             :foreground green)
   (css-selector             :foreground blue)
   ;;;; elscreen
   (elscreen-tab-other-screen-face :background "#353a42" :foreground "#1e2022")
   ;;;; evil
   (evil-goggles-default-face :inherit 'region :background (doom-blend region bg 0.5))
   ;;;; ivy
   (ivy-current-match :background dark-blue :distant-foreground base0 :weight 'normal)
   ;;;; markdown-mode
   (markdown-markup-face :foreground base5)
   (markdown-header-face :inherit 'bold :foreground red)
   (markdown-code-face :background (doom-lighten base3 0.05)))

  ;;;; Base theme variable overrides-
  ;; ()
  )

;;; doom-ir-black-soft-theme.el ends here
