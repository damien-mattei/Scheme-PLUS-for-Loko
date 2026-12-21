#!/bin/bash
# Loko looks for the library (Scheme+ x) in Scheme%2b/x.sls and (Scheme+ lambda+) in Scheme%2b/lambda%2b.sls : the + of
# a library name is written %2b in the file name. This script makes the links Scheme%2b -> Scheme+ and x%2b.sls -> x+.sls
# (they are in the repository too) ; usage , from the repository : tools/links.sh
[ -e Scheme%2b ] || ln -s Scheme+ Scheme%2b
find . -path ./Scheme%2b -prune -o -type f -name '*+*.sls' -print | while read -r f; do
  d=$(dirname "$f"); b=$(basename "$f"); l=${b//+/%2b}
  [ -e "$d/$l" ] || ln -s "$b" "$d/$l"
done
