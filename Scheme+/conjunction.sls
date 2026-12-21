;; Translated from Scheme+ for Chez Scheme (conjunction.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (conjunction.rkt) for Guile.

(library (Scheme+ conjunction)

  (export
	&&)

  (import
	(only (rnrs)
	      apply define else null?)
	(Scheme+ loko-compat))

	

	(define (&& f . r)
	     
	   (cond ((null? r) f)
		 (f (apply && r))
		 (else #f)))
	



 ;  end library

) ; end library
