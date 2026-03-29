# Beamer Presentation Makefile
# ============================
#
# Targets:
#   make pdf    — full build (pdflatex x 2, resolves cross-references)
#   make quick  — single pdflatex pass (faster, may have unresolved refs)
#   make clean  — remove build artifacts (keeps PDFs)

TEX   = pdflatex
FLAGS = -interaction=nonstopmode -halt-on-error
SRC   = presentation.tex

.PHONY: pdf quick clean cleanall

pdf: $(SRC)
	$(TEX) $(FLAGS) $(SRC)
	$(TEX) $(FLAGS) $(SRC)

quick: $(SRC)
	$(TEX) $(FLAGS) $(SRC)

clean:
	rm -f *.aux *.bbl *.blg *.fdb_latexmk *.fls *.log *.nav \
	      *.out *.snm *.synctex.gz *.toc *.vrb *.bcf *.run.xml
	@echo "Cleaned build artifacts (PDFs kept)."

cleanall: clean
	rm -f *.pdf
	@echo "Removed PDFs."
