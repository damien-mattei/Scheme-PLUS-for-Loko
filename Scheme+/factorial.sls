;; Translated from Scheme+ for Chez Scheme (factorial.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (factorial.rkt) for Guile.

(library (Scheme+ factorial)

  (export
	!)

  (import
	(only (rnrs)
	      * - = define if)
	(Scheme+ loko-compat))

  


(define (! n)
  (if (= n 0)
      1
      (* n (! (- n 1)))))

) ; end library
