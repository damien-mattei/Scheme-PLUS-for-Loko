;; loko-datum.sls
;; Loko Scheme version (Loko Scheme 0.13)
;; The datum of a syntax object at run time , for the libraries of Scheme+ that a compiled program calls (datum=? and
;; member-generic of (Scheme+ syntax) , used by the infix parser and the overloads) : a compiled program of Loko has no
;; expander , and a reference to syntax->datum stops its compilation ("No closure defined for primitive syntax->datum").
;; The syntax objects of Loko (psyntax) are records of the type stx (expr mark* subst* ae*) , the source annotations of
;; its reader records of the type annotation (expression source stripped) : syntax-object? and syntax-object->datum
;; find them by the name of their type , without syntax->datum (the marks are not needed for a datum). In a compiled
;; program there is no syntax object : syntax-object? is #f.
;; syntax-object->list : the list of the syntax objects of a syntax list (syntax->list of Racket) needs the marks : it
;; calls the syntax->list of (Scheme+ loko-syntax) , that this library registers when it is loaded (at expansion time ,
;; and in a program run by loko --program) ; a compiled program has no syntax object , and does not call it.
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

(library (Scheme+ loko-datum)

  (export syntax-object? syntax-object->datum syntax-object->list set-syntax-object->list!
	  syntax? syntax-e ; syntax? and syntax-e of Racket , exported by (Scheme+ loko-compat)
	  (rename (syntax-object->datum syntax->datum))) ; imported by the libraries of Scheme+ (chez2loko.rkt)

  (import (rnrs))

(define (record-of-type? x name)
  (and (record? x) (eq? (record-type-name (record-rtd x)) name)))

(define (syntax-object? x) (record-of-type? x 'stx))

(define (field x k) ((record-accessor (record-rtd x) k) x))

;; the datum of x : the syntax objects and the annotations inside x replaced by their data
(define (syntax-object->datum x)
  (cond ((syntax-object? x) (syntax-object->datum (field x 0))) ; expr
	((record-of-type? x 'annotation) (field x 2)) ; stripped
	((pair? x) (let ((a (syntax-object->datum (car x))) (d (syntax-object->datum (cdr x))))
		     (if (and (eq? a (car x)) (eq? d (cdr x))) x (cons a d))))
	((vector? x) (let ((l (map syntax-object->datum (vector->list x))))
		       (if (for-all eq? l (vector->list x)) x (list->vector l))))
	(else x)))

;; syntax? and syntax-e of Racket , for the libraries of Scheme+ (the parser uses syntax-e only on identifiers and
;; literals) : here , not in (Scheme+ loko-syntax) , that a compiled program can not load (its syntax->list is written
;; with syntax-case , and Loko compiles a library loaded at run time as a whole)
(define (syntax? x) (syntax-object? x))
(define (syntax-e s) (if (syntax-object? s) (syntax-object->datum s) s))

;; the syntax->list of (Scheme+ loko-syntax) , registered by it
(define registered-syntax->list #f)
(define (set-syntax-object->list! p) (set! registered-syntax->list p))

;; the list of the syntax objects of the syntax list s , #f when it is not a list ; a list stays itself
(define (syntax-object->list s)
  (cond ((not (syntax-object? s)) (and (list? s) s))
	(registered-syntax->list (registered-syntax->list s))
	(else (assertion-violation 'syntax-object->list "a syntax object , and (Scheme+ loko-syntax) not loaded" s))))

) ; end library
