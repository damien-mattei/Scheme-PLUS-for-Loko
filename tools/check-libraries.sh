#!/bin/bash
# Loads each library given (as Scheme+/x , SRFI-105/x , Scheme+ for the root) alone , by a program that imports it , run
# by loko --program , 4 at a time : the libraries are expanded and evaluated (Loko compiles them with each program).
# Prints the libraries that fail with their first error , and exits with 1 if one fails. The programs and their outputs
# are in .check-libraries/ (written again at each run).
# usage , from the repository : tools/check-libraries.sh LOKO LIBRARY ...
LOKO=$1; shift; T=.check-libraries; mkdir -p $T; export LOKO T
one() {
  local l=$1 n=${1//\//_} spec
  if [ "$l" = Scheme+ ]; then spec="(Scheme+)"; else spec="(${l%%/*} ${l#*/})"; fi
  echo "(import (only (rnrs) display newline) (only $spec)) (display \"loaded\") (newline)" > $T/$n.sps
  LOKO_LIBRARY_PATH=. timeout 300 $LOKO --program $T/$n.sps < /dev/null > $T/$n.out 2>&1
  if grep -q '^loaded$' $T/$n.out; then echo "ok $l"
  else echo "$l : $(grep -E '&who|&message|&irritants|form:|file-name|line:' $T/$n.out | head -6 | sed 's/^ *//' | tr '\n' ' ')"; fi
}
export -f one
out=$(printf '%s\n' "$@" | xargs -P 4 -I{} bash -c 'one {}')
echo "$out" | grep -v '^ok '
ok=$(echo "$out" | grep -c '^ok ')
echo "$ok of $# libraries loaded"
[ "$ok" -eq $# ]
