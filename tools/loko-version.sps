;; displays the version of Loko (loko has no --version) : loko --program tools/loko-version.sps
(import (rnrs) (only (loko) loko-version))
(display (loko-version))
(newline)
