# ═══════════════════════════════════════════════════════════════════════════════
#   Clube de Matemática — Subject Module Makefile
# ═══════════════════════════════════════════════════════════════════════════════

# Name of subject 
SUBJECT      := $(notdir $(CURDIR))

# path to docs global
OUTPUT_DIR   := ../../../docs/subjects/$(SUBJECT)
TARGET_PDF   := $(OUTPUT_DIR)/$(SUBJECT).pdf
TARGET_HTML  := $(OUTPUT_DIR)/index.html

# Command of compiler LaTeX (needs "--shell-escape" to convert SVGs on Inkscape)
LATEX_CMD    := pdflatex -shell-escape -interaction=nonstopmode -output-directory=$(OUTPUT_DIR) -jobname=$(SUBJECT)

.PHONY: all pdf html clean

all: pdf html

# ─── Compilation of PDF ---------──────────────────────────────────────────────
pdf: main.tex includes.tex
	echo "  [TeX -> PDF] Compilando sessão: $(SUBJECT)"
	mkdir -p $(OUTPUT_DIR)
	# Copy temporary resources to build/ to Latex
	cp -r resources/* $(OUTPUT_DIR)/ #2>/dev/null || true
	# Run pdfLatex twice to garantee the pages, summary and references
	$(LATEX_CMD) main.tex #> /dev/null
	$(LATEX_CMD) main.tex #> /dev/null
	# Clean subproducts of Latex
	rm -f $(OUTPUT_DIR)/*.aux $(OUTPUT_DIR)/*.log $(OUTPUT_DIR)/*.toc $(OUTPUT_DIR)/*.out $(OUTPUT_DIR)/*.nav $(OUTPUT_DIR)/*.snm

# ─── Convert to Web on Pandoc ────────────────────────────────────────────
html: main.tex includes.tex
	echo "  [TeX -> HTML] Convertendo sessão: $(SUBJECT)"
	mkdir -p $(OUTPUT_DIR)
	# Copy the recources of image to site render in web
	mkdir -p $(OUTPUT_DIR)/resources
	cp -r resources/* $(OUTPUT_DIR)/resources/ #2>/dev/null || true
	# Render on Pandoc to MathJax to perfect equations
	pandoc main.tex -o $(TARGET_HTML) \
		--from latex \
		--standalone \
		--mathjax=https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-chtml-full.js \
		--css="../../style.css" \
		--metadata title="Clube de Matemática — $(SUBJECT)" \
		--metadata lang=pt-BR

clean:
	echo "  [Clean] Removendo saídas de $(SUBJECT)"
	rm -rf svg-inkscape/
	rm -rf $(OUTPUT_DIR)
