<body>
  <p>
      <br>
  </p>
  <div align="center">
    <br>
  </div>
  <div align="center"><img moz-do-not-send="true" src="Scheme+io_fichiers/Scheme+.png" title="by Damien MATTEI"
        alt="Scheme+" width="290" height="65"></div>
    <h2 style="text-align: center;"><span style="color: #00cccc;"><i>Enhancing
          Scheme (and Lisp-like) language. </i></span></h2>
    <h2 style=" text-align: center;">Damien Mattei<br>
    </h2>
    <p style="text-align: center;"><i><br>
      </i></p>
    <p style="text-align: center;"><i>"Doubts are such tiny things. A mind with
        no room for doubts must have no room for thoughts either."</i> -<a href="https://www.ics.uci.edu/%7Epattis/"
        target="_blank">R. Patti</a></p>
    <p style="text-align: center;"><br>
    </p>
    <h1 style="text-align: center;"><b><span style="color: #000099;">Scheme+</span></b><b><span
          style="color: #999999;"> <font size="+2">version 23.0 for Loko Scheme<br>
          </font></span></b></h1>
    <p><br>
    </p>
    <p><b>Documentation:</b> the API of Scheme+ for Loko Scheme is almost identical to the one of Scheme+ for Racket ,
    see the <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html" target="_blank">documentation of Scheme+ for Racket</a>.
    The differences are listed below (mainly : &lt;- and := only assign , a variable is defined with &lt;+ , the programs
    are converted by a parser before Loko runs or compiles them , and <b>the flonums of Loko are in single
    precision</b>).</p>
    <p><b>Other versions:</b> Scheme+ for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket" target="_blank">Racket</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Guile" target="_blank">Guile</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kawa" target="_blank">Kawa</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chicken" target="_blank">CHICKEN</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chez" target="_blank">Chez Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gambit" target="_blank">Gambit</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-MIT" target="_blank">MIT Scheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gauche" target="_blank">Gauche</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Larceny" target="_blank">Larceny</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-s7" target="_blank">s7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Gerbil" target="_blank">Gerbil</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Cyclone" target="_blank">Cyclone</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Sagittarius" target="_blank">Sagittarius</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chibi" target="_blank">Chibi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Skint" target="_blank">Skint</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Kaappi" target="_blank">Kaappi</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-IronScheme" target="_blank">IronScheme</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Mosh" target="_blank">Mosh</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Ypsilon" target="_blank">Ypsilon</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-TR7" target="_blank">TR7</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Scheme48" target="_blank">Scheme48</a> , for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Foment" target="_blank">Foment</a> and for <a href="https://github.com/damien-mattei/Scheme-PLUS-for-Picrin" target="_blank">Picrin</a>.</p>

<h2><u>Version 23.0:</u></h2>
<p>The first version of Scheme+ for <a href="https://scheme.fail" target="_blank">Loko Scheme</a> , the compiler of R6RS
and R7RS into native code for x86-64 of Gwen Weinholt , at the level of
<a href="https://github.com/damien-mattei/Scheme-PLUS-for-Chez" target="_blank">Scheme+ for Chez Scheme</a> version 23.0
, from which the libraries of Scheme+ and the parsers are translated , with the same features : infix with operator
precedence (Pratt parser) , chained comparisons that evaluate a middle operand once ({0 &lt; f(x) &lt;= 3}) ,
superscripts , postfix , square brackets and slices , def with return , overloading , declare-literal , the pragmas
CARE-OF-QUOTES-ON / CARE-OF-QUOTES-OFF , the type annotation and the translation of the loops for , while and
do ... while of Scheme+ (LOOPS-OFF / LOOPS-ON) , the sweet-expressions (SRFI 110).</p>
<p>Loko has syntax-case , as Chez , Guile and Racket : the macros of Scheme+ are those of Chez , in R6RS libraries. Loko
has neither fluid-let-syntax nor syntax parameters : def , def-function and lambda+ bind return by a parameter , as in
Scheme+ for MIT Scheme , and a return written in the template of another macro used in the body of def or lambda+
returns from it , as in Racket. As in Racket , def makes its continuation only when return (or return-rec) is written in
its body. for-each-in recognizes the in-range of Scheme+ at expansion time (free-identifier=?).</p>

<h3>Requirements and build</h3>
<p>Loko Scheme 0.13 (developed and tested with Loko Scheme 0.13.1 , the archive of
<a href="https://scheme.fail" target="_blank">scheme.fail</a> , built by make and installed by make install , under
<b>Linux</b>) , and nothing else : the procedures of SRFI 1 , SRFI 69 (hash tables) , SRFI 25 (arrays) and the forms of
Racket and Chez that Scheme+ uses are given by its libraries (Scheme+ loko-compat) and (Scheme+ loko-names) , and match
by (Scheme+ match) (the portable match of Alex Shinn).</p>
<p><b>Loko has no compiled library</b> : it expands and compiles the libraries that a program imports with the program.
In the directory of Scheme+ for Loko :</p>
<pre>
make LOKO=/path/to/bin/loko
</pre>
<p>checks that Loko is version 0.13 or later , writes its full path in .loko (the scripts of the parsers , of the tests
and of the examples use it , and the next calls of make too) , makes the links of the names with + (Loko looks for the
library (Scheme+ x) in the file Scheme%2b/x.sls : the link Scheme%2b is the directory Scheme+) , and checks that each of
the 89 libraries of Scheme+ and of its parsers loads (a few seconds). <b>make clean</b> removes what make , the tests and the
examples wrote. The libraries are then found by Loko with <code>LOKO_LIBRARY_PATH=&lt;dir&gt;</code> , where &lt;dir&gt;
is the directory of Scheme+ for Loko.</p>

<h3>Converting and running a program</h3>
<p><b>The programs are converted by the parser curly-infix2prefix4loko</b> (a script that runs the parser by
loko --program) , then run by loko --program (Loko evaluates them : about 30 times slower) or compiled by loko --compile
into an executable (about 7 s ; a static executable of 2.5 MB) :</p>
<pre>
&lt;dir&gt;/curly-infix2prefix4loko program+.scm &gt; program.sps
LOKO_LIBRARY_PATH=&lt;dir&gt; loko --program program.sps
LOKO_LIBRARY_PATH=&lt;dir&gt; loko --compile program.sps
./program
</pre>
<p>A program begins with <code>(import (rnrs) (Scheme+))</code>. The options of the parser : <b>--verbose</b> ,
<b>--help</b>. The comments are not copied into the converted file. The parser gives the same code as the parser of
Racket (curly-infix2prefix4racket.rkt) , checked on the 46 programs of Scheme+ in curly infix of its tests , and on their
21 programs with the type annotation , before the final pass of Loko (one difference : the literal 1e300 , beyond the
flonums of Loko , is +inf.0) :</p>
<ul>
<li><b>the imports</b> : R6RS refuses two bindings for one name , the names given by the libraries of Scheme+ (define , if
, do , when , unless , break ...) are excluded from the other imports (<code>(except (rnrs) define do if ...)</code>) ,
except those of the same binding ; the names that the program defines and the imported names that it overloads are
excluded too ;</li>
<li><b>the bodies</b> : an expression before a definition , in a body of procedure , is made a definition
(<code>(define scheme+-dummy-1 (begin expr (if #f #f)))</code>) ;</li>
<li>the literal vectors are quoted ; the keywords #:k of Racket are symbols (Loko refuses #:) ;</li>
<li>the operations fx+ , fx* and fx- with more than two arguments are written with two (R6RS : fx+ and fx* take two
arguments , fx- one or two) ;</li>
<li>the inexact numbers keep the text of the source (the flonums of Loko would lose their digits).</li>
</ul>
<p>Example :</p>

<pre>
(import (rnrs) (Scheme+))

(def (g n)
  (when {n &gt; 2} (return 'big))
  'small)

{v &lt;+ (vector 1 2 3)}
{v[0] &lt;- 9}
(display (list {3 * 2 + 1} (g 5) v {v[1 :]} {2 ** 10}))
</pre>
<p>displays <code>(7 big #(9 2 3) #(2 3) 1024)</code> , run by loko --program or compiled.</p>

<h3 id="type-annotation">The type annotation</h3>
<p>In a region ANNOTATION-ON , with the forms <code>(type flonum? x)</code> , <code>(type fixnum? i)</code> ... , the
annotation of Scheme+ (the same as in Racket) specializes the operations : {x * y} of two flonums , {i + 1} of a
fixnum , v[i] of a vector ... into the operations of R6RS on flonums and fixnums (fl+ fl* fl- fl/ flsqrt flexp ... ,
fx+ fx* fxquotient fxmodulo ...) , with the names of Racket and Chez where R6RS has other ones (fl&lt; , fx= ... are given by
(Scheme+)). A wrong type is an error of Loko , as in Racket (<code>fl*</code> : « Type error: expected a flonum »). The
constants that the annotation computes when it converts the program (1.0 / 3.0 ...) are computed in double precision ,
as in Racket.</p>
<p>For example :</p>
<pre>
(define (horner x)
  (type flonum? x)
  {1.0 + x * {2.0 + x * 3.0}})
</pre>
<p>is converted into :</p>
<pre>
(define (horner x)
  (fl+ 1.0 (fl* x (fl+ 2.0 (fl* x 3.0)))))
</pre>
<p>In a region ANNOTATION-ON the parser translates also the loops for , while and do ... while of Scheme+ , whose
variables are modified by an assignment at each turn , into loops with arguments , as the do of R7RS (SRFI-105/loops) :
see <a href="https://damien-mattei.github.io/Scheme-PLUS-for-Racket/Scheme-PLUS-for-Racket.html#%28part._loops-annotation%29" target="_blank">the manual</a>.
The test <code>tests/test-loops+.scm</code> (29 checks).</p>
<p>The times of the benchmarks of Scheme+ (examples/benchmarks , translated from Scheme+ for Chez ,
<b>examples/benchmarks/run-benchmarks.sh</b>) compiled by loko --compile , in ms (the median of 7 process times) ,
without the annotation and with it (prefix source / infix source) :</p>
<table>
<tr><th></th><th>flonums</th><th>product of matrices</th><th>fixnums (Syracuse)</th><th>trapezoids</th></tr>
<tr><td>Scheme (without Scheme+)</td><td>10317</td><td>899</td><td>489</td><td>532</td></tr>
<tr><td>Scheme+ without the annotation</td><td>10355 / 10342</td><td>891 / 1587</td><td>487 / 526</td><td>529 / 516</td></tr>
<tr><td>Scheme+ with the annotation</td><td>10010 / 10069</td><td>424 / 451</td><td>498 / 531</td><td>88 / 106</td></tr>
</table>
<p>The annotation makes the product of matrices 2.1 times faster and the trapezoids 6 times. The benchmark of the
flonums spends more than 90 % of its time in exp (about 850 ns a call in Loko) , and the one of the fixnums gains
nothing. All the versions give the same results , those of the single precision.</p>

<h3 id="sweet-expressions">Sweet-expressions (SRFI 110)</h3>
<p>A program can be written with the indentation instead of the parenthesis , as with
<a href="https://github.com/damien-mattei/Scheme-PLUS-for-Racket/tree/main/SRFI-110" target="_blank">SRFI 110 for Racket</a> (its reader is
translated for Loko : SRFI-110/kernel.sls) , with the curly infix and all of Scheme+ , the type annotation included.
It is converted by the parser sweet-infix2prefix4loko , with the same options (--verbose , --help) :</p>
<pre>
&lt;dir&gt;/sweet-infix2prefix4loko program-sweet+.scm &gt; program.sps
</pre>
<p>Example :</p>

<pre>
import (rnrs) (Scheme+)

define (fib n)
  if {n &lt; 2}
    n
    {fib{n - 1} + fib{n - 2}}

display fib(25)
</pre>
<p>is <code>(import (rnrs) (Scheme+)) (define (fib n) (if (&lt; n 2) n (+ (fib (- n 1)) (fib (- n 2))))) (display (fib 25))</code>.
An empty line ends an expression. As specified by SRFI 110 , a directive written alone at the beginning of a line
changes the reading from the next datum : <code>#!curly-infix</code> reads the rest of the file with the rules of SRFI
105 , <code>#!sweet</code> goes back to the sweet-expressions , <code>#!no-sweet</code> reads with the read of Loko. The
parser gives the same code as the one of SRFI 110 for Racket , checked on its 9 programs (and the 7 annotated ones , with
the annotation). The Makefile of examples/ converts the files named *-sweet+.scm with this parser , the other ones with
curly-infix2prefix4loko.</p>

<h3>Differences with Scheme+ for Racket</h3>
<ul>
<li><b>The flonums of Loko are in single precision</b> (24 bits , as written in the README of Loko) : the results in
flonums are not those of the other Schemes after the 7th digit , and a test of convergence must be written for them (in
examples/example-sweet+.scm the method of Newton stops at 1e-6 , not at 1e-12 , never reached). The literals of the
source and the constants computed by the annotation are read and computed in double precision , then rounded by Loko.</li>
<li><b>&lt;- and := only assign</b> (set!) , they never define a variable : a variable is defined with <b>&lt;+</b> (or
define , declare). In Racket := and &lt;- define a name not yet bound. The parser writes a warning on stderr for an
assignment to a name defined nowhere in the program.</li>
<li>The procedures known by the infix parser (a procedure is not an operand) are those of Loko and of (Scheme+).</li>
<li>The overloaded operator gets its original from the current binding of its name , from (rnrs) for a name of R6RS , or
from a library given by its name : <code>(overload-operator * (rnrs) multiply-matrix-matrix (matrix? matrix?))</code>.</li>
<li><b>error is the one of R6RS</b> : its first argument names the procedure ,
<code>(error 'dim-matrix "not a matrix" M)</code>.</li>
<li>R6RS has no keywords (#:nbiter , #!key) : the examples name the arguments by quoted symbols
(<code>(make-ReseauRetroPropagation 'nbiter 5000 ...)</code>).</li>
<li>The records are those of R6RS (define-record-type with fields).</li>
<li>The arrays of SRFI 25 (make-array , shape , array-ref ...) , that the square brackets read , are given by
(Scheme+).</li>
<li>No source locations (the converted file is a new file).</li>
</ul>

<h3>Rules of Loko Scheme</h3>
<ul>
<li><b>A compiled program has no expander</b> : the procedures of the syntax objects (syntax-&gt;datum , syntax-case ...)
can not be called at run time. The libraries of Scheme+ do not need them in a compiled program. A program that uses the
expander at run time (eval , syntax objects built by the program) is compiled with <code>loko -feval --compile</code>
(a larger executable) , or run by loko --program.</li>
<li><b>A library that overloads an operator excludes it from its imports</b> : the overload then defines a new binding ,
that the library can export and the programs import (instead of the one of R6RS) :
<pre>
(library (matrix-by-vectors)
  (export * · ...)
  (import (except (rnrs) *)
          (except (Scheme+) ·))
  ...
  (overload-operator * (rnrs) multiply-matrix-matrix (matrix-vect? matrix-vect?))
  (overload-operator * multiply-matrix-vector (matrix-vect? vector?))
  ...)
</pre>
The next overloads of a name add to its overloaded procedure , without assigning the name (an exported variable can not
be assigned in R6RS).</li>
<li><b>In a program , the overload of an imported name (as + , * or length) defines a new binding of the program</b> ,
as in Racket and Guile : the final pass of the parser excludes the name from the imports.</li>
<li><b>A + in the name of a library</b> is %2b in the name of its file : the library (matrix-by-vectors+) would be
in the file matrix-by-vectors%2b.sls (the library of the matrices in examples/ is named (matrix-by-vectors)).</li>
<li><b>Loko does not inline a procedure imported from another library</b> : the small operations of Scheme+ that the
annotation writes in loops (fxquotient , fxremainder , fxmodulo , fxabs , ≠ , fx≠ , fl≠ ...) are macros (their name
alone is a procedure).</li>
<li>Differences with Racket found by the tests : the generic division of a flonum by the exact 0 (<code>(/ 1.5 0)</code>)
is an infinity or a NaN , not an error ; the generic <code>(log -0.0)</code> is the complex -inf.0+πi (fllog : -inf.0) ;
the generic <code>(min +nan.0 1)</code> run by loko --program is 1 (compiled , and flmin : +nan.0) ; fx+ applied to more
than two arguments is an error (R6RS).</li>
</ul>

<h3>Tests</h3>
<p><b>make test</b> (or tests/run-tests.sh) converts and runs by loko --program the tests of Scheme+ for Chez , translated
for Loko , tests/test-return+.scm (return and return-rec written in the template of another macro) , tests/test-defun+.scm
(defun , the old name of def , with return) , the test written in sweet-expressions tests/sweet-expressions-sweet+.scm
(converted by sweet-infix2prefix4loko) , then the test suite of the sweet-expression reader of the
<a href="https://sourceforge.net/p/readable/code" target="_blank">Readable project</a> (tests/run-sweet-testsuite.sps ,
455 tests : in the strict SRFI 105 mode the 455 pass ; one more test is not run , its expected result
<code>(hi \\)</code> is not readable by the read of Loko ; in the mode of Scheme+ 448 pass , the 7 others are the curly
brackets read as infix with precedence , as in Chez , Guile , Kawa and CHICKEN) ; <b>make test-compiled</b>
(tests/run-tests.sh --compiled) compiles each converted test by loko --compile and runs it (with -feval for the two tests
that use the expander at run time : test-curly-infix+.scm , test-declare-literal+.scm). The checks of rackunit are
counted by the library (tests rackunit) of tests/rackunit.sls , each failed check is displayed with its expected and
actual values. 771 checks : 749 pass with loko --program , 754 compiled ; the others are the known differences of Loko ,
listed with their reasons in <a href="tests/loko-differences.scm">tests/loko-differences.scm</a> and counted apart (8 of
the single precision , 7 divisions by the exact 0 , 5 min of a NaN with loko --program only , 1 log of -0.0 , 1 fx+ of
four arguments) : a check that fails with another value is a failure.</p>

<h3>Examples</h3>
<p>In <a href="examples">examples/</a> , converted and compiled by <b>make</b> (the <a href="examples/Makefile">Makefile</a>)
, or by <b>make examples</b> in the directory of Scheme+ for Loko : the converted files and the compiled programs are in
output_files_directory/.</p>
<ul>
<li><a href="examples/SssDyna%2B.scm">SssDyna+.scm</a> : the subset sum problem by dynamic programming (an array of
SRFI 25) , <b>make sssdyna</b> (compiled) or <b>make sssdyna-script</b> (loko --program).</li>
<li><a href="examples/example-sweet%2B.scm">example-sweet+.scm</a> : a small program written with the sweet-expressions
(SRFI 110) and the type annotation (the sieve of Eratosthenes , Fibonacci , a product of matrices , Newton ...) ,
<b>make sweet</b> (compiled) or <b>make sweet-script</b>.</li>
<li><a href="examples/exo_retropropagationNhidden_layers_matrix_v3_by_vectors4loko%2B.scm">exo_retropropagationNhidden_layers_matrix_v3_by_vectors4loko+.scm</a>
: the neural network with N hidden layers and its back propagation , translated from Scheme+ for Racket (by the way of
Guile and Chez) , with the library <a href="examples/matrix-by-vectors%2B.scm">(matrix-by-vectors)</a> (* and ·
overloaded for the matrices , the square brackets of the matrices overloaded in the library and used by the program) and
the type annotation : the network is a record built by a procedure with named arguments
(<code>(make-ReseauRetroPropagation 'nc #(1 2 1) 'nbiter 5000 ...)</code>) , its methods are procedures , with a fixed
seed (Loko has no SRFI 27 : the generator of Park and Miller is written in the program) : the results are the same at
each run. <b>make retro</b> (compiled) or <b>make retro-script</b> (loko --program , much slower).</li>
<li><a href="examples/benchmarks">benchmarks/</a> : the benchmarks of Scheme+ , <b>./run-benchmarks.sh</b> (see
<a href="#type-annotation">The type annotation</a>).</li>
</ul>
  </body>
