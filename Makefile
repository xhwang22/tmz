LATEXMK ?= latexmk
LATEXFLAGS := -pdf -interaction=nonstopmode -halt-on-error

.PHONY: all clean
all: main.pdf

main.pdf: main.tex preamble.tex references.bib microsoft-tech-report.sty fancyhdr.sty \
	$(wildcard sections/*.tex figures/*.tex figures/*.pdf figures/results/*.pdf figures/mining_diagnostics/*.pdf)
	$(LATEXMK) $(LATEXFLAGS) main.tex

clean:
	$(LATEXMK) -C main.tex
