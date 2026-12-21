;; Translated from Scheme+ for Chez Scheme (not-equal.scm) for Loko Scheme.
;; Translated from Scheme+ for Racket (not-equal.rkt) for Guile.



(library (Scheme+ not-equal)

  (export
	<>
	≠
	fx≠
	fl≠)

  (import
	(only (rnrs)
	      = begin define define-syntax identifier? lambda not syntax syntax-case syntax-rules)
	(only (Scheme+ loko-names)
	      fl= fx=)
	(Scheme+ loko-compat))


   ; or flonums

  


;; not equal operator for numbers

;; scheme@(guile-user)> (<> 1 2)
;; #t
;; scheme@(guile-user)> {1 <> 2}
;; #t
;; scheme@(guile-user)> {1 <> 1}
;; #f


;; In Loko , macros : called with two arguments , the code is in the program (Loko does not inline a procedure of
;; another library : the loop of the annotated Syracuse in infix , with {k ≠ 1} written fx≠ , is 1.3 times slower with
;; procedures) ; as a value (or with other arguments) , the name is the procedure.
(define-syntax define-not-equal
  (syntax-rules ()
    ((_ name procedure equal)
     (begin
       (define (procedure x y)
	 (not (equal x y)))
       (define-syntax name
	 (lambda (stx)
	   (syntax-case stx ()
	     ((_ a b) #'(not (equal a b)))
	     ((_ . args) #'(procedure . args))
	     (id (identifier? #'id) #'procedure))))))))

(define-not-equal <> <>-procedure =)

(define-not-equal ≠ ≠-procedure =)

;; specialized versions of ≠ (and <>) for fixnums and flonums
(define-not-equal fx≠ fx≠-procedure fx=)

(define-not-equal fl≠ fl≠-procedure fl=)





 ; end library

) ; end library
