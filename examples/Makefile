# Makefile of the examples of Scheme+ for Loko Scheme
# author: Damien Mattei

# make : converts the Scheme+ files of this directory (*+.scm) in output_files_directory/ (the files *-sweet+.scm ,
#        written in sweet-expressions (SRFI 110) , with sweet-infix2prefix4loko , the other ones with
#        curly-infix2prefix4loko) : the programs in <name>+.sps , the library (matrix-by-vectors) of
#        matrix-by-vectors+.scm in matrix-by-vectors.sls ; then compiles the programs (loko --compile) : each one in
#        output_files_directory/<name>+ , an executable , with the libraries that it imports (Loko has no compiled
#        library : it compiles them with each program)
# make sssdyna        : runs the compiled program SssDyna (the subset sum problem)
# make sssdyna-script : runs the converted program by loko --program (Loko evaluates it : slower)
# make sweet          : runs the compiled program example-sweet (written in sweet-expressions , SRFI 110)
# make sweet-script   : runs it by loko --program
# make retro          : runs the compiled program of the back propagation v3 (by vectors , translated from Scheme+ for
#                       Racket by the way of Guile and Chez , the library of matrices (matrix-by-vectors) , a record , a
#                       fixed seed) : the networks NOT , XOR and SINE (SINE : 50000 iterations of a network 1-70-70-1)
# make retro-script   : runs it by loko --program (much slower)
# make clean
# The flonums of Loko are in single precision : the results in flonums are not those of the other Schemes.
# Scheme+ for Loko is in the directory SCHEME_PLUS_FOR_LOKO (make there first : it writes the loko to use in .loko) :
#   make SCHEME_PLUS_FOR_LOKO=/path/to/Scheme+/for/Loko
# The benchmarks are in benchmarks/ (benchmarks/run-benchmarks.sh).

SHELL := /bin/bash

# the directory of Scheme+ for Loko
SCHEME_PLUS_FOR_LOKO = ..
SP := $(abspath $(SCHEME_PLUS_FOR_LOKO))

# the Loko Scheme of the make of Scheme+ for Loko (written in .loko)
LOKO ?= $(or $(shell cat $(SP)/.loko 2>/dev/null),loko)

PARSER = $(SP)/curly-infix2prefix4loko
SWEET_PARSER = $(SP)/sweet-infix2prefix4loko

# sub directory where the converted files and the compiled programs are written
MODULE_DIRECTORY = output_files_directory
MD := $(abspath $(MODULE_DIRECTORY))

# the libraries of the directory (found by Loko in the file of their name) , then the ones of Scheme+
export LOKO_LIBRARY_PATH = $(MD):$(SP)

# the programs (the other Scheme+ files of the directory are libraries)
PROGRAMS = SssDyna+ example-sweet+ exo_retropropagationNhidden_layers_matrix_v3_by_vectors4loko+
RETRO = exo_retropropagationNhidden_layers_matrix_v3_by_vectors4loko+
LIBRARIES = $(MODULE_DIRECTORY)/matrix-by-vectors.sls

CONVERTED = $(addprefix $(MODULE_DIRECTORY)/,$(addsuffix .sps,$(PROGRAMS))) $(LIBRARIES)
COMPILED = $(addprefix $(MODULE_DIRECTORY)/,$(PROGRAMS))

all: $(CONVERTED) $(COMPILED)

$(MODULE_DIRECTORY):
	mkdir $@

# an empty file after an error would stop the next calls of make
.DELETE_ON_ERROR:

# the library of the matrices : (matrix-by-vectors) in the file of its name
$(MODULE_DIRECTORY)/matrix-by-vectors.sls: matrix-by-vectors+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(PARSER) $< > $@

# a file in sweet-expressions (the rule with the shorter stem is chosen by make)
$(MODULE_DIRECTORY)/%-sweet+.sps: %-sweet+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(SWEET_PARSER) $< > $@

$(MODULE_DIRECTORY)/%+.sps: %+.scm | $(MODULE_DIRECTORY)
	@echo CONVERTING $< :
	$(PARSER) $< > $@

# a program , compiled with the libraries that it imports (in the directory of the program)
$(MODULE_DIRECTORY)/%+: $(MODULE_DIRECTORY)/%+.sps $(LIBRARIES)
	@echo COMPILING $< :
	cd $(MODULE_DIRECTORY) && $(LOKO) --compile $(notdir $<) < /dev/null

sssdyna: $(MODULE_DIRECTORY)/SssDyna+
	$< < /dev/null

sssdyna-script: $(MODULE_DIRECTORY)/SssDyna+.sps
	$(LOKO) --program $< < /dev/null

sweet: $(MODULE_DIRECTORY)/example-sweet+
	$< < /dev/null

sweet-script: $(MODULE_DIRECTORY)/example-sweet+.sps
	$(LOKO) --program $< < /dev/null

retro: $(MODULE_DIRECTORY)/$(RETRO)
	$< < /dev/null

retro-script: $(MODULE_DIRECTORY)/$(RETRO).sps $(LIBRARIES)
	$(LOKO) --program $< < /dev/null

clean:
	rm -rf $(MODULE_DIRECTORY)

.PHONY: all clean sssdyna sssdyna-script sweet sweet-script retro retro-script
