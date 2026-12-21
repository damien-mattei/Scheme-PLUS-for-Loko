;; loko-differences.scm : the known differences of Loko Scheme in the tests of Scheme+ (with Racket , the reference)
;; Each entry is (reason form expected actual) , the texts that (tests rackunit) writes for a failed check (the texts
;; and not the data : read gives back another flonum for a literal of the form , or for a part of a complex) : the
;; form checked , the expected value (a literal of the test , the value of Racket , or the same expression without annotation run by
;; Loko) , the value given by Loko (actual). A failed check equal to an entry is counted as a known difference of Loko ,
;; not as a failure ; a check that fails with another value is a failure.
;; This file is part of Scheme+ for Loko Scheme

;; the flonums of Loko are single precision (24 bits , the README of Loko) : the annotated code computes in flonums
;; (fl* , flexpt ...) , and the expected value is the one of Racket (in double) : the results differ after the 7th
;; digit
(single-precision
 "(p23-cube 2.)"
 "9."
 "9.000000953674316")
(single-precision
 "(p34-square -.00000003331703979370104)"
 ".0000000000000011100250306737358"
 ".0000000000000011100251365528543")
(single-precision
 "(p34-typed 1.5 4)"
 "(2.25 2.25 6.25 3.375 5.0625 3.25)"
 "(2.25 2.25 6.25 3.374999523162842 5.062499046325684 3.25)")
(single-precision
 "(car (p34-typed -.00000003331703979370104 2))"
 ".0000000000000011100250306737358"
 ".0000000000000011100251365528543")
(single-precision
 "(p47-f 2. 3)"
 "9."
 "9.000000953674316")
(single-precision
 "(p47-f-nonzero 2. 3)"
 "9."
 "9.000000953674316")
(single-precision
 "(p47-f-positive 2. 3)"
 "9."
 "9.000000953674316")
(single-precision
 "(p47-f-literal 2.)"
 "9."
 "9.000000953674316")

;; (log -0.0) : the generic log of Loko gives the complex -inf.0+3.1415927410125732i , the fllog of the annotation
;; gives -inf.0 (as Racket for both)
(fllog-of-minus-zero
 "(p43-pos -0.0 +nan.0)"
 "(-0.0 -inf.0+3.1415927410125732i 0.0 +nan.0 +nan.0 +nan.0)"
 "(-0.0 -inf.0 0.0 +nan.0 +nan.0 +nan.0)")

;; (/ x 0) , x a flonum , 0 the exact zero : Racket raises exn:fail:contract:divide-by-zero , Loko returns an infinity
;; or a NaN (as (/ 1.5 0.)) , with and without annotation : the check-exn of the test fails
(no-divide-by-zero-error
 "((λ () (p46-divide-on x i)))"
 "an-error"
 "no-error")

;; (min +nan.0 i) , i an exact integer : the generic min of Loko run by loko --program returns i (the NaN is lost) , the
;; flmin of the annotation returns +nan.0 , as Racket ; a compiled program returns +nan.0 also with the generic min :
;; these checks fail only with loko --program
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 0.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 1. +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 -3. +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 9.007199254740992e15 +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")
(generic-min-and-nan
 "(p46-on x i)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 -9.007199254740992e15 +nan.0 #f #f #f #t #f +nan.0 +nan.0)"
 "(+nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 +nan.0 #f #f #f #t #f +nan.0 +nan.0)")

;; fx+ of R6RS takes two arguments (fx+ of Racket and of Chez takes any number) : the test applies fx+ to a list of four
;; numbers , in the user code (the annotation writes binary fixnum operations for Loko)
(fx+-two-arguments
 "(fx* (apply fx+ (list 1 2 3 4)) 2)"
 "20"
 "(error (\"Expected a different number of arguments\" 1 2 3 4))")
