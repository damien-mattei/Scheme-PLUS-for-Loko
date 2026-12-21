;; Translated from Scheme+ for Chez Scheme (repeat-until.scm) for Loko Scheme.
;; The procedures used by the macros of (Scheme+ repeat-until) at expansion time (meta in Chez).

(library (Scheme+ repeat-until-for-syntax)

  (export
	named?)

  (import
	(only (rnrs)
	      and define eq? identifier?)
	(only (Scheme+ loko-datum)
	      syntax->datum)
	(Scheme+ loko-compat)
	(Scheme+ nfx))

(define (named? id name)
  (and (identifier? id) (eq? (syntax->datum id) name)))

) ; end library
