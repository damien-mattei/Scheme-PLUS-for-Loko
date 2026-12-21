#!/bin/bash
# run-tests.sh : the tests of Scheme+ for Loko
# each tests/<name>+.scm (Scheme+) is converted by curly-infix2prefix4loko (sweet-infix2prefix4loko for the files
# <name>-sweet+.scm , written in sweet-expressions) , then run by loko --program (default) or compiled by loko --compile
# and run (--compiled ; the compilations at the same time , 4 at most ; with -feval when the test uses the expander at
# run time) ; the failed checks are printed
# (tests/rackunit.sls) , then the counts of each test ; the known differences of Loko (tests/loko-differences.scm) are
# counted apart. Then the test suite of the sweet-expression reader (run-sweet-testsuite.sps , compiled with
# --compiled) when all the tests are run.
# Usage : tests/run-tests.sh [--compiled] [name ...]   (default : all the tests)
# LOKO : the Loko Scheme to use (by default the one of make , written in .loko)
R=$(cd "$(dirname "$0")/.." && pwd)
LOKO=${LOKO:-$(cat "$R/.loko" 2>/dev/null || echo loko)}
export LOKO
mode=program
[ "$1" = --compiled ] && { mode=compiled; shift; }
OUT=$R/tests/.out
mkdir -p "$OUT"
export LOKO_LIBRARY_PATH="$R"
names="$*"
all=no
[ -z "$names" ] && all=yes && names=$(cd $R/tests && ls *+.scm | sed 's/+\.scm$//')
status=0
for n in $names; do
  case $n in *-sweet) parser=sweet-infix2prefix4loko ;; *) parser=curly-infix2prefix4loko ;; esac
  (cd $R/tests && $R/$parser $n+.scm > $OUT/$n.sps 2> $OUT/$n.err) || { echo "$n : conversion failed" ; tail -5 $OUT/$n.err ; status=1 ; }
done
if [ $mode = compiled ]; then
  for n in $names; do
    [ -s $OUT/$n.sps ] || continue
    # a test that uses the expander at run time (syntax objects , the reader) : compiled again with -feval
    (cd $OUT && { "$LOKO" --compile $n.sps < /dev/null > $n.comp 2>&1 ||
		    { grep -q "Eval needs -feval" $n.comp && "$LOKO" -feval --compile $n.sps < /dev/null > $n.comp 2>&1; }; }) &
    while [ $(jobs -r | wc -l) -ge 4 ]; do sleep 1; done
  done
  # the suite of the sweet-expression reader , compiled also (it reads sweet-testsuite.txt next to the program)
  if [ $all = yes ]; then
    cp $R/tests/run-sweet-testsuite.sps $R/tests/sweet-testsuite.txt $OUT/
    (cd $OUT && "$LOKO" --compile run-sweet-testsuite.sps < /dev/null > run-sweet-testsuite.comp 2>&1) &
  fi
  wait
fi
for n in $names; do
  [ -s $OUT/$n.sps ] || continue
  if [ $mode = compiled ]; then
    if [ ! -x $OUT/$n ] || [ ! $OUT/$n -nt $OUT/$n.sps ]; then echo "$n : compilation failed" ; grep -A2 "&message" $OUT/$n.comp | head -6 ; status=1 ; continue ; fi
    (cd $R/tests && $OUT/$n < /dev/null) || status=1
  else
    (cd $R/tests && "$LOKO" --program $OUT/$n.sps < /dev/null) || status=1
  fi
done
# the test suite of the sweet-expression reader (the Readable project) : the counts of its two modes
if [ $all = yes ] && [ $mode = compiled ]; then
  if [ -x $OUT/run-sweet-testsuite ] && [ $OUT/run-sweet-testsuite -nt $OUT/run-sweet-testsuite.sps ]; then
    ($OUT/run-sweet-testsuite < /dev/null 2>&1 | grep "tests ," ; exit ${PIPESTATUS[0]}) || status=1
  else
    echo "run-sweet-testsuite : compilation failed" ; grep -A2 "&message" $OUT/run-sweet-testsuite.comp | head -6 ; status=1
  fi
elif [ $all = yes ]; then
  (cd $R && "$LOKO" --program tests/run-sweet-testsuite.sps < /dev/null 2>&1 | grep "tests ," ; exit ${PIPESTATUS[0]}) || status=1
fi
exit $status
