# Beamer Presentation Makefile
# ============================
#
# Targets:
#   make pdf      — full build (pdflatex × 2)
#   make handout  — build in handout mode (no overlays)
#   make quick    — single pdflatex pass
#   make clean    — remove build artifacts

TEX      = pdflatex
FLAGS    = -interaction=nonstopmode -halt-on-error
SRC      = presentation.tex
PDF      = presentation.pdf
HANDOUT  = presentation-handout.pdf

.PHONY: pdf handout quick clean

pdf: $(SRC)
	$(TEX) $(FLAGS) $(SRC)
	$(TEX) $(FLAGS) $(SRC)

handout: $(SRC)
	@echo "Building handout (no overlays)..."
	@sed 's/^\\\\documentclass\[12pt,aspectratio=169\]{beamer}/%\\\\documentclass[12pt,aspectratio=169]{beamer}/' $(SRC) \
	| sed 's/^%\\\\documentclass\[12pt,aspectratio=169,handout\]{beamer}/\\\\documentclass[12pt,aspectratio=169,handout]{beamer}/' \
	> _handout_tmp.tex
	$(TEX) $(FLAGS) -jobname=presentation-handout _handout_tmp.tex
	$(TEX) $(FLAGS) -jobname=presentation-handout _handout_tmp.tex
	@rm -f _handout_tmp.tex
	@echo "Created $(HANDOUT)"

quick: $(SRC)
	$(TEX) $(FLAGS) $(SRC)

clean:
	rm -f *.aux *.bbl *.blg *.fdb_latexmk *.fls *.log *.nav \
	      *.out *.snm *.synctex.gz *.toc *.vrb *.bcf *.run.xml \
	      _handout_tmp.tex
	@echo "Cleaned build artifacts (PDFs kept)."

cleanall: clean
	rm -f *.pdf
	@echo "Removed PDFs."
