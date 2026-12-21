;; loko-flonum-texts.sls
;; Loko Scheme version (Loko Scheme 0.13)
;; The flonums of Loko are in IEEE single precision : the reader of a parser of Scheme+ makes 0.1 the single
;; 0.100000001490116... , that Loko writes .10000000149011612 , and 2.718281828459045 becomes 2.7182817459106445. The
;; converted code must keep the numbers of the source (Racket and the other Schemes read them in double precision) :
;; the readers of SRFI 105 and SRFI 110 give the text of each flonum they read to number-with-text , and the writer of
;; the converted code (write-form of (SRFI-105 parser-common)) writes a flonum with flonum-text : the text read , or ,
;; for a flonum made by the parser , the shortest decimal text that Loko reads as the same single flonum.
;; The annotation computes the operations on literals at conversion time ({1.1 * 1.1} -> 1.2100000000000002) :
;; fold-in-double computes them as Racket , in double precision (exactly , then rounded to the nearest double) , and
;; exact->double-flonum gives the flonum of an exact number with the text of its double.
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

(library (Scheme+ loko-flonum-texts)

  (export number-with-text string->number-with-text flonum-text complex-text exact->double-flonum fold-in-double)

  (import (rnrs))

;; the flonum (or the inexact complex : 1.13+1.765i) read -> the text read (the first one , when two texts give the same
;; number)
(define texts (make-eqv-hashtable))

;; n : the number read from text (or #f) ; returns n
(define (number-with-text n text)
  (when (and (number? n) (inexact? n) (not (hashtable-contains? texts n)))
    (hashtable-set! texts n text))
  n)

(define (string->number-with-text text) (number-with-text (string->number text) text))

;; the text of the flonum x for the converted code
(define (flonum-text x)
  (or (hashtable-ref texts x #f)
      (shortest-text x)))

;; the text of the inexact complex z (not real) for the converted code : the text read , or made of the texts of its
;; parts (1.13+1.765i , 0.0-2.5i , +inf.0+nan.0i)
(define (complex-text z)
  (or (hashtable-ref texts z #f)
      (let* ((re (real-part z)) (im (imag-part z))
	     (im-text (flonum-text (inexact im))))
	(string-append (flonum-text (inexact re))
		       (if (memv (string-ref im-text 0) '(#\+ #\-)) "" "+")
		       im-text "i"))))

(define (expt10 p) (expt 10 p)) ; exact , p can be negative

;; the shortest decimal text read by Loko as the flonum x (at most 9 significant digits for a single) , written as
;; Racket writes a flonum : 0.1 , 3.0 , 1e-08 , 1e+21
(define (shortest-text x)
  (cond ((nan? x) "+nan.0")
	((infinite? x) (if (> x 0) "+inf.0" "-inf.0"))
	((= x 0) (if (eqv? x -0.0) "-0.0" "0.0"))
	(else
	 (let* ((e (abs (exact x)))
		(p (let loop ((p 0)) ; 10^p <= e < 10^(p+1)
		     (cond ((< e (expt10 p)) (loop (- p 1)))
			   ((>= e (expt10 (+ p 1))) (loop (+ p 1)))
			   (else p)))))
	   (let loop ((k 1))
	     (let* ((q (expt10 (- p k -1)))
		    (m (round (/ e q))))
	       (if (or (>= k 17) (= (inexact (* m q)) (abs x)))
		   (decimal-text (< x 0) m (- p k -1))
		   (loop (+ k 1)))))))))

;; the text of the value m * 10^E (m a positive exact integer) , with a sign
(define (decimal-text negative? m E)
  (let strip ((m m) (E E)) ; the trailing zeros of m in the exponent
    (if (and (> m 0) (= 0 (mod m 10)))
	(strip (div m 10) (+ E 1))
	(let* ((d (number->string m))
	       (n (string-length d))
	       (point (+ n E)) ; the place of the decimal point in d
	       (sign (if negative? "-" ""))
	       (text
		(cond ((and (>= E 0) (<= point 21)) ; an integer : 3.0 , 100.0
		       (string-append d (make-string E #\0) ".0"))
		      ((and (< E 0) (> point 0)) ; 123.456
		       (string-append (substring d 0 point) "." (substring d point n)))
		      ((and (< E 0) (> point -7)) ; 0.001
		       (string-append "0." (make-string (- point) #\0) d))
		      (else ; 1.5e-08 , 1e+21
		       (let ((exponent (- point 1)))
			 (string-append (substring d 0 1)
					(if (> n 1) (string-append "." (substring d 1 n)) "")
					"e" (if (< exponent 0) "-" "+")
					(let ((s (number->string (abs exponent))))
					  (if (< (string-length s) 2) (string-append "0" s) s))))))))
	  (string-append sign text)))))

;; ---------- the doubles of IEEE 754 , emulated by exact rationals

;; the nearest double of the exact rational q (ties to even) , an exact rational , or +inf.0 / -inf.0
(define (round-to-double q)
  (if (= q 0)
      0
      (let* ((a (abs q))
	     (e0 (- (bitwise-length (numerator a)) (bitwise-length (denominator a)) 53))
	     (e (let loop ((e e0)) ; 2^52 <= a / 2^e < 2^53
		  (cond ((< (/ a (expt 2 e)) (expt 2 52)) (loop (- e 1)))
			((>= (/ a (expt 2 e)) (expt 2 53)) (loop (+ e 1)))
			(else e))))
	     (e (max e -1074)) ; the subnormals
	     (r (* (round (/ a (expt 2 e))) (expt 2 e))))
	(cond ((>= r (expt 2 1024)) (if (> q 0) +inf.0 -inf.0))
	      ((> q 0) r)
	      (else (- r))))))

;; the value of the flonum x as a double , exact : the double of its text when it was read , else itself (a single
;; is a double)
(define (double-of x)
  (let ((t (hashtable-ref texts x #f)))
    (or (and t (let ((q (string->number (string-append "#e" t)))) (and q (round-to-double q))))
	(exact x))))

;; the shortest decimal text read as the double d (an exact rational) , written as Racket writes a flonum
(define (double-text d)
  (if (= d 0)
      "0.0"
      (let* ((e (abs d))
	     (p (let loop ((p 0)) ; 10^p <= e < 10^(p+1)
		  (cond ((< e (expt10 p)) (loop (- p 1)))
			((>= e (expt10 (+ p 1))) (loop (+ p 1)))
			(else p)))))
	(let loop ((k 1))
	  (let* ((q (expt10 (- p k -1)))
		 (m (round (/ e q))))
	    (if (or (>= k 17) (= (round-to-double (* m q)) e))
		(decimal-text (< d 0) m (- p k -1))
		(loop (+ k 1))))))))

;; the flonum of Loko for the double d (exact rational or infinity) , with the text of d ; #f when d is finite but out
;; of the singles (1e40 : Loko would write +inf.0)
(define (double->flonum d)
  (if (and (flonum? d) (infinite? d))
      d
      (let ((f (inexact d)))
	(and (finite? f)
	     (begin
	       (unless (hashtable-contains? texts f)
		 (hashtable-set! texts f (double-text d)))
	       f)))))

;; the flonum of the exact number q , rounded as a double (#f : out of the singles)
(define (exact->double-flonum q) (double->flonum (round-to-double q)))

;; the operations folded by the annotation , computed as in double precision : + - * / (and · , the * of Scheme+) ,
;; expt and ** with an integer exponent , % ; the name of the operation , its procedure , the arguments (numbers) ;
;; returns (list result) , or #f when the operation is not folded (then the converted code computes it)
(define (result f) (and f (list f)))
(define (fold-in-double name proc args)
  (cond ((not (exists inexact? args)) (list (apply proc args))) ; exact : computed by proc
	((not (for-all (lambda (x) (and (real? x) (or (exact? x) (finite? x)))) args)) #f) ; complex , +inf.0 , +nan.0
	(else
	 (let ((qs (map (lambda (x) (if (exact? x) x (double-of x))) args)))
	   (cond ((memq name '(+ - * · %))
		  (guard (c (#t #f)) (result (exact->double-flonum (apply proc qs)))))
		 ((memq name '(/))
		  (and (not (exists zero? (cdr qs)))
		       (result (exact->double-flonum (apply / qs)))))
		 ((and (memq name '(expt **)) (= (length qs) 2) (integer? (cadr qs))
		       (not (and (zero? (car qs)) (negative? (cadr qs))))
		       (< (abs (cadr qs)) 100000))
		  (result (exact->double-flonum (expt (car qs) (cadr qs)))))
		 (else #f))))))

) ; end library
