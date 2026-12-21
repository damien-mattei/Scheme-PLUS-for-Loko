;; Translated from Scheme+ for Chez Scheme (overload.scm) for Loko Scheme.
;; The procedures used by the macros of (Scheme+ overload) at expansion time (meta in Chez). Loko : the library names
;; are checked by environment , the default library of an existing name found by eval (both at expansion time).
;; This file is part of Scheme+

(library (Scheme+ overload-for-syntax)

  (export
	already-overloaded? current-expression definition-expansion module-name? note-overloaded!
	operator-overload-kind overload-definition overload-expansion) ; overloaded-identifiers is assigned : not exported

  (import
	(only (rnrs)
	      ... => _ and begin cons define else exact exists for-all free-identifier=? guard if lambda let list null? cdr car
	      list? memq not pair? quote set! symbol? syntax syntax-case syntax-violation)
	(only (loko)
	      import void)
	(only (rnrs eval) environment eval)
	(only (Scheme+ overload-runtime) overloaded-procedure-of overload-add!) ; in the templates
	(only (Scheme+ loko-datum)
	      syntax->datum)
	(Scheme+ loko-compat)
	(Scheme+ srfi-9))

;; Chez : the identifiers already overloaded (the next overloads of a name refer to the overloaded procedure already
  ;; defined) ; an identifier of the same binding is free-identifier=? to one of them (Guile : a table by module name)
  (define overloaded-identifiers '())

  (define (note-overloaded! id)
    (set! overloaded-identifiers (cons id overloaded-identifiers)))

  (define (already-overloaded? id)
    (exists (lambda (o) (free-identifier=? o id)) overloaded-identifiers))

  ;; in (overload-operator proc x funct (pred ...)) , is x a library name rather than the list of return values ?
  ;; a library name is a list of symbols naming a library known by Loko , as (rnrs) or (loko)
  (define (module-name? stx)
    (let ((d (syntax->datum stx)))
      (and (pair? d)
	   (list? d)
	   (for-all symbol? d)
	   (guard (c (#t #f)) (environment d) #t))))

  ;; the libraries of the existing names , in order (Chez : (chezscheme))
  (define default-libraries
    '((rnrs) (rnrs r5rs) (loko) (scheme base) (scheme char) (scheme complex) (scheme cxr) (scheme inexact)
      (scheme lazy) (scheme process-context) (scheme read) (scheme time) (scheme write) (scheme file)
      (scheme case-lambda) (scheme eval)))

  ;; the first of the default libraries that exports the variable sym , or #f
  (define (exporting-library sym)
    (let loop ((ls default-libraries))
      (cond ((null? ls) #f)
	    ((guard (c (#t #f)) (eval sym (environment (car ls))) #t) (car ls))
	    (else (loop (cdr ls))))))

  ;; the expression of the current procedure of the name proc-stx :
  ;; - the name itself when it is already overloaded (the next overloads add to it , even with a library given) ;
  ;; - the binding of the given library , by a local import : (let () (import (only library proc)) proc) (the name of
  ;;   the library and proc in the same context , here : the import binds proc in the context of the library name , a
  ;;   library name of the program would not import the proc of here : « missing import ») ;
  ;; - the binding of the first default library that exports the name , by a local import : the program that
  ;;   overloads it does not import it (except) , and defines it ;
  ;; - else the value of the name if it has one , #f for a new name (the reference to a variable not yet defined
  ;;   raises an exception , in a safe mode of Chez)
  (define (current-expression proc-stx module-stx)
    (define sym (syntax->datum proc-stx))
    (cond ((already-overloaded? proc-stx) proc-stx)
	  (module-stx (with-syntax ((proc (datum->syntax #'here sym)) (module (datum->syntax #'here (syntax->datum module-stx))))
			#'(let () (import (only module proc)) proc)))
	  ((exporting-library sym)
	   => (lambda (library)
		(with-syntax ((proc (datum->syntax #'here sym)) (library (datum->syntax #'here library)))
		  #'(let () (import (only library proc)) proc))))
	  (else (with-syntax ((proc proc-stx)) #'(guard (c (#t #f)) proc)))))

  ;; a definition of proc : (define proc expr) the first time , expr alone in a definition of a new name the next times
  ;; (Chez refuses two definitions of a name in a body or a program) : expr adds the overload to the overloaded
  ;; procedure of proc , in its state , and returns it ; proc is not assigned (a library can not export an assigned
  ;; variable , a program can not assign an imported one)
  (define (overload-definition proc-stx first? expr-stx)
    (with-syntax ((proc proc-stx) (expr expr-stx))
      (if first?
	  #'(define proc expr)
	  #'(define overload-dummy (begin expr (void))))))

  ;; (define proc (overload-add! <current> 'proc kind overload-kind funct (list pred ...)))
  (define (overload-expansion stx proc-stx module-stx kind overload-kind funct-stx preds-stx)
    (syntax-case preds-stx ()
      ((pred ...) #t)
      (_ (syntax-violation 'overload "expected a list of predicates" stx preds-stx)))
    (let ((first? (not (already-overloaded? proc-stx)))
	  (current (current-expression proc-stx module-stx)))
      (note-overloaded! proc-stx)
      (with-syntax ((proc proc-stx) (current current) (kind (datum->syntax proc-stx kind))
		    (overload-kind (datum->syntax proc-stx overload-kind))
		    (funct funct-stx) ((pred ...) preds-stx))
	(overload-definition proc-stx first?
			     #'(overload-add! current 'proc 'kind 'overload-kind funct (list pred ...))))))

  ;; the kind of an overload of an operator from its predicates : 1 predicate n-ary , 2 predicates binary
  (define (operator-overload-kind stx preds-stx)
    (syntax-case preds-stx ()
      ((pred) 'n-ary)
      ((pred1 pred2) 'exact)
      (_ (syntax-violation 'overload-operator
			   "expected 1 predicate (n-ary overload : all arguments of that type) or 2 predicates (binary overload)"
			   stx preds-stx))))

  ;; (define proc <the overloaded procedure , without overload yet>) : the first step of the old macros
  (define (definition-expansion proc-stx module-stx kind)
    (let ((first? (not (already-overloaded? proc-stx)))
	  (current (current-expression proc-stx module-stx)))
      (note-overloaded! proc-stx)
      (with-syntax ((proc proc-stx) (current current) (kind (datum->syntax proc-stx kind)))
	(overload-definition proc-stx first? #'(overloaded-procedure-of current 'proc 'kind)))))

) ; end library
