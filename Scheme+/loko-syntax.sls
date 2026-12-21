;; loko-syntax.sls
;; Loko Scheme version (Loko Scheme 0.13)
;; The syntax objects of Racket for the libraries of Scheme+ for Loko , taken out of loko-compat.sls : with-syntax of
;; Racket (a raw symbol is converted with datum->syntax) , syntax? , syntax-e , syntax->list (#f when not a list) ,
;; datum->syntax with any syntax object as context (R6RS wants an identifier).
;; A compiled program of Loko has no expander at run time (no syntax-case , no datum->syntax) : the procedures of this
;; library are used at expansion only , and Loko leaves it out of the executable. (Scheme+ loko-compat) exports them again.
;;
;; This file is part of Scheme+

;; Copyright 2026 Damien MATTEI

;; This program is free software: you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

(library (Scheme+ loko-syntax)

  (export with-syntax syntax? syntax-e syntax->list datum->syntax)

  (import (except (rnrs) with-syntax datum->syntax)
	  (rename (only (rnrs) datum->syntax) (datum->syntax loko:datum->syntax))
	  (only (Scheme+ loko-datum) set-syntax-object->list!))

;; ---------- the syntax objects of Loko are records of the type stx (#<rtd stx>)

(define syntax-object-rtd (record-rtd #'syntax-object))

(define (syntax? x) (and (record? x) (eq? (record-rtd x) syntax-object-rtd))) ; record? of R6RS takes one argument

;; (datum->syntax context datum) : the context can be any syntax object , as in Racket and Guile (R6RS and Chez want an
;; identifier) : the first identifier of the syntax object (the keyword of a form) gives the context
(define (datum->syntax context datum)
  (loko:datum->syntax (if (identifier? context) context (first-identifier context)) datum))

(define (first-identifier s)
  (let search ((s s))
    (cond ((identifier? s) s)
	       ((syntax? s) (syntax-case s () ((a . b) (or (search #'a) (search #'b))) (#(a ...) (search #'(a ...))) (_ #f)))
	       ((pair? s) (or (search (car s)) (search (cdr s))))
	       ((vector? s) (search (vector->list s)))
	       (else #f))))

;; syntax-e : the datum of an identifier or of a literal (the parser uses it only on them)
(define (syntax-e s) (if (syntax? s) (syntax->datum s) s))

;; syntax->list : the list of the syntax objects of a syntax list , #f when it is not a list
(define (syntax->list s)
  (if (syntax? s)
      (syntax-case s () ((x ...) #'(x ...)) (_ #f))
      (and (list? s) s)))

;; registered for the procedures that a compiled program calls (var-syntax2list of (Scheme+ syntax))
(define registration (begin (set-syntax-object->list! syntax->list) #t))

;; with-syntax of Racket : a value that is not a syntax object is converted with datum->syntax , in the lexical
;; context of the with-syntax form ; only the raw symbols are converted : the syntax objects inside the value are kept ,
;; and the lists stay lists
(define (->syntax-like-racket ctx v)
  (let convert ((v v))
    (cond ((syntax? v) v)
	       ((symbol? v) (datum->syntax ctx v))
	       ((pair? v) (cons (convert (car v)) (convert (cdr v))))
	       ((vector? v) (list->vector (map convert (vector->list v))))
	       (else v))))

(define-syntax with-syntax
  (lambda (x)
    (syntax-case x ()
      ((k ((p e) ...) b1 b2 ...)
       #'(syntax-case (list (->syntax-like-racket #'k e) ...) ()
	   ((p ...) (let () b1 b2 ...)))))))

) ; end library
