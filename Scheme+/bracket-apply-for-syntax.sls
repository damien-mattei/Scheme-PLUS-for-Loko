;; Translated from Scheme+ for Chez Scheme (bracket-apply.scm) for Loko Scheme.
;; The procedures used by the macros of (Scheme+ bracket-apply) at expansion time (meta in Chez).

(library (Scheme+ bracket-apply-for-syntax)

  (export
	typed-indexes)

  (import
	(only (rnrs)
	      * + - / begin cons define fx* fx+ fx- list quote syntax)
	(only (Scheme+ loko-names)
	      fxquotient)
	(Scheme+ loko-compat)
	(Scheme+ parse-square-brackets)
	(Scheme+ for-next-step)
	(Scheme+ array)
	(Scheme+ slice)
	(Scheme+ overload)
	(Scheme+ block))

;; the indexes between [ ] , parsed as by $bracket-apply-vector$ (an infix expression in [ ] : {v[i + 1]})
  (define (typed-indexes arg-brackets)
    (parse-square-brackets-arguments-lister-syntax arg-brackets
                                                   (list (cons '* #'fx*)
                                                         (cons '- #'fx-)
                                                         (cons '+ #'fx+)
                                                         (cons '/ #'fxquotient))))

) ; end library
