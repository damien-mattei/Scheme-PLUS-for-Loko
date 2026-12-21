;; Translated from Scheme+ for Chez Scheme (square-and-cubic-root.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (square-and-cubic-root.rkt) for Guile.

(library (Scheme+ square-and-cubic-root)

  (export
	√
	∛)

  (import
	(only (rnrs)
	      / define expt lambda sqrt)
	(Scheme+ loko-compat))


  


  ;; (√ 2)
  ;; 1.4142135623730951
  (define √ sqrt)

  ;; (∛ 7)
  ;; 1.912931182772389
  (define ∛ (lambda (x) (expt x (/ 1 3))))

) ; end library
