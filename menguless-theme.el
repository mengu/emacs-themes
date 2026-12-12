;;; menguless-theme.el --- Menguless dark theme -*- lexical-binding: t; -*-

;; Author: Claude
;; Version: 1.0
;; Package-Requires: ((emacs "30.1"))

;;; Commentary:
;; Dark variant of menguless, ported from the Vim color scheme by
;; Zekeriya Koc (https://github.com/zekzekus/menguless).

;;; Code:

(require 'menguless-common
         (expand-file-name "menguless-common"
                           (file-name-directory (macroexp-file-name))))

(deftheme menguless
  "An almost colorless dark theme, ported from menguless for Vim.")

(menguless-common-apply
 'menguless
 '(:bg         "#053230"
   :bg-current "#133e3f"
   :bg-status  "#2d555a"
   :fg         "#e6dec6"
   :comment    "#7d989d"
   :string     "#76929b"
   :yellow     "#969c46"
   :red        "#d33934"
   :blue       "#3b80a1"
   :orange     "#83734e"
   :green      "#51a163"
   ;; Brighter accents for text, so they read at ~4.5:1 or better on bg
   :yellow-fg  "#b8bd66"
   :red-fg     "#e5605b"
   :blue-fg    "#5ea2c2"
   :orange-fg  "#a8966c"
   :green-fg   "#6fbf80"
   ;; Accents blended 30% into bg, for diff and lazy-highlight backgrounds
   :green-dim  "#1c533f"
   :red-dim    "#433431"
   :blue-dim   "#154952"
   ;; Accents blended 35-45% into bg, for selection and search backgrounds
   :region-bg  "#385738"
   :search-bg  "#276447"
   :select-bg  "#1d5563"
   :ansi ["#2d555a" "#d33934" "#51a163" "#969c46"
          "#3b80a1" "#83734e" "#76929b" "#d4cbb4"
          "#5b7a80" "#e5605b" "#6fbf80" "#b8bd66"
          "#5ea2c2" "#a8966c" "#98b3bb" "#f8efd8"]))

(provide-theme 'menguless)

;;; menguless-theme.el ends here
