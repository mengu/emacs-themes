;;; menguless-light-theme.el --- Menguless light theme -*- lexical-binding: t; -*-

;; Author: Claude
;; Version: 1.0
;; Package-Requires: ((emacs "30.1"))

;;; Commentary:
;; Light variant of menguless, ported from the Vim color scheme by
;; Zekeriya Koc (https://github.com/zekzekus/menguless).

;;; Code:

(require 'menguless-common
         (expand-file-name "menguless-common"
                           (file-name-directory (macroexp-file-name))))

(deftheme menguless-light
  "An almost colorless light theme, ported from menguless for Vim.")

(menguless-common-apply
 'menguless-light
 '(:bg         "#f8efd8"
   :bg-current "#ebe1c7"
   :bg-status  "#76929b"
   :fg         "#053230"
   :comment    "#557178"
   :string     "#2d555a"
   :yellow     "#969c46"
   :red        "#d33934"
   :blue       "#3b80a1"
   :orange     "#83734e"
   :green      "#51a163"
   ;; Darker accents for text, so they read at ~4.5:1 or better on bg
   :yellow-fg  "#6a6e22"
   :red-fg     "#b02a26"
   :blue-fg    "#2d6380"
   :orange-fg  "#6a5c3c"
   :green-fg   "#357243"
   ;; Accents blended 30% into bg, for diff and lazy-highlight backgrounds
   :green-dim  "#c6d8b5"
   :red-dim    "#edb8a7"
   :blue-dim   "#bfcec8"
   ;; Accents blended 35-45% into bg, for selection and search backgrounds
   :region-bg  "#d6d2a5"
   :search-bg  "#adcca3"
   :select-bg  "#b6c8c5"
   :ansi ["#053230" "#d33934" "#51a163" "#7a7f33"
          "#3b80a1" "#83734e" "#2d555a" "#d4d4d4"
          "#66848b" "#b02a26" "#3d7f4c" "#5f6328"
          "#2d6380" "#6a5c3c" "#1e3e42" "#f8efd8"]))

(provide-theme 'menguless-light)

;;; menguless-light-theme.el ends here
