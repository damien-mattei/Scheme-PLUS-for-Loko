;; Translated from Scheme+ for Chez Scheme (modulo.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (modulo.rkt) for Guile.



(library (Scheme+ modulo)

  (export
	%
	orig-%)

  (import
	(only (rnrs)
	      define)
	(only (loko)
	      modulo)
	(Scheme+ loko-compat))


  


  (define % modulo)
  (define orig-% modulo)
  




 ;  end library

) ; end library
