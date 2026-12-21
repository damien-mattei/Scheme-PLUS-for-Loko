# Scheme+ for Loko Scheme
#
# make       : checks that each library of Scheme+ (Scheme+/*.sls and the root Scheme+.sls , the library (Scheme+)) and
#              of its parsers (SRFI-105/*.sls , SRFI-110/kernel.sls) loads with Loko , each alone
#              (tools/check-libraries.sh) ; Loko has no compiled library : it expands and compiles the libraries with
#              each program
# make links : the links of the names with + (Loko looks for (Scheme+ x) in Scheme%2b/x.sls , for (Scheme+ lambda+) in
#              Scheme%2b/lambda%2b.sls) , in the repository too
# make test  : the tests (tests/run-tests.sh) : each test converted , then run by loko --program ; then the test suite
#              of the sweet-expression reader ; the known differences of Loko are counted apart
#              (tests/loko-differences.scm)
# make test-compiled : the same , each test compiled by loko --compile and run
# make examples : converts and compiles the examples (examples/Makefile)
# make clean : removes what make , the tests and the examples wrote (.loko , .libraries-checked , .check-libraries/ ,
#              tests/.out/ , examples/output_files_directory/ , examples/benchmarks/.bench/)
#
# A program in Scheme+ (curly infix) is converted by the parser (SRFI 105) , a script that runs loko --program :
#   ./curly-infix2prefix4loko program+.scm > program.sps
# and a program in sweet-expressions (SRFI 110) by ./sweet-infix2prefix4loko program-sweet+.scm > program.sps
# The test suite of the sweet-expression reader (the Readable project) : LOKO_LIBRARY_PATH=. loko --program
# tests/run-sweet-testsuite.sps
# A program in prefix Scheme+ runs from the repository , as a program or compiled :
#   LOKO_LIBRARY_PATH=/path/to/Scheme-PLUS-for-Loko loko --program program.sps
#   LOKO_LIBRARY_PATH=/path/to/Scheme-PLUS-for-Loko loko --compile program.sps ; ./program
#
# LOKO is the Loko Scheme to use , version 0.13 or later (make LOKO=/path/to/bin/loko) : by default the one of the
# previous make (written in .loko , where the scripts of the parsers , of the tests and of the examples find it) , else
# loko ; another Loko given by LOKO checks the libraries again.

LOKO ?= $(or $(shell cat .loko 2>/dev/null),loko)

# the version of LOKO , checked (except for make clean)
ifneq ($(MAKECMDGOALS),clean)
LOKO_VERSION := $(shell $(LOKO) --program tools/loko-version.sps < /dev/null 2>/dev/null)
ifneq ($(shell v='$(LOKO_VERSION)' && maj=$${v%%.*} && rest=$${v#*.} && min=$${rest%%.*} && [ "$$maj" -gt 0 -o "$$min" -ge 13 ] 2>/dev/null && echo ok),ok)
$(error Scheme+ for Loko needs Loko Scheme 0.13 or later : '$(LOKO)' gives the version '$(LOKO_VERSION)' ; give the path of a Loko 0.13 : make LOKO=/path/to/bin/loko)
endif
endif

# the libraries of Scheme+ , from the leaves to the root ; x-for-syntax : the procedures used by the macros of x at
# expansion time (meta in Chez) ; overload-runtime : the state of the overloaded procedures
ORDER = loko-names loko-datum loko-syntax loko-compat loko-known-names loko-library-exports loko-flonum-texts match srfi-9 while-do when-unless syntax \
	square-and-cubic-root source-locations slice set-values-plus return replace recursive-apply not-equal \
	multiply modulo map-nested little-greater-or-equal list int insert increment flonum-fixnum factorial \
	exponentiation exponential disjunction defvar declare conjunction condx-for-syntax condx block bitwise atom \
	alternating-parameters overload-runtime overload-for-syntax overload infix lambda+-for-syntax lambda+ \
	def-function range operators-list for-next-step-for-syntax for-next-step if-parser superscript program-type \
	operators array if-then-else type superscript-parser plus-minus-parser parser-declarations n-arity \
	infix-prefix infix-prefix-postfix in-equalities pratt-infix-parser infix-with-precedence-to-prefix \
	parse-square-brackets nfx care-of-quotes bracket-apply-for-syntax bracket-apply repeat-until-for-syntax \
	repeat-until defun def-for-syntax def def-nfx assignment

# the libraries of the parser (SRFI 105) and the reader of SRFI 110 , in the order of their dependencies
PARSER_ORDER = SRFI-105/scheme-types SRFI-105/racket-types SRFI-105/loops SRFI-105/SRFI-105-curly-infix SRFI-105/annot+ \
	SRFI-105/parser-common SRFI-110/kernel

LIBRARY_FILES = $(patsubst %,Scheme+/%.sls,$(ORDER)) Scheme+.sls $(patsubst %,%.sls,$(PARSER_ORDER))

all: .loko .libraries-checked

# the full path of LOKO , for the next make and the scripts , rewritten only when it changes (then the libraries are
# checked again)
.loko: FORCE
	@p=$$(command -v $(LOKO)) || { echo "$(LOKO) not found" ; exit 1 ; } ; \
	  p=$$(cd $$(dirname $$p) && pwd)/$$(basename $$p) ; \
	  [ "$$(cat $@ 2>/dev/null)" = "$$p" ] || echo "$$p" > $@

links:
	@tools/links.sh

.libraries-checked: $(LIBRARY_FILES) .loko | links
	tools/check-libraries.sh $(LOKO) $(patsubst %,Scheme+/%,$(ORDER)) Scheme+ $(PARSER_ORDER)
	@touch .libraries-checked

test: all
	LOKO=$(LOKO) tests/run-tests.sh

test-compiled: all
	LOKO=$(LOKO) tests/run-tests.sh --compiled

examples: all
	$(MAKE) -C examples LOKO=$(LOKO)

clean:
	rm -rf .loko .libraries-checked .check-libraries tests/.out examples/output_files_directory examples/benchmarks/.bench

FORCE:

.PHONY: all links test test-compiled examples clean FORCE
