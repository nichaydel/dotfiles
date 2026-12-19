(require "nrepl.hx/nrepl.scm")
(nrepl-set-timeout 120)
;; init.scm
(require "context/context.scm")

;; add context to the left side of the statusbar
(context-enable 'right)
