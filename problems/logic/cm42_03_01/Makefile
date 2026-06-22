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
	cp -r resources/* $(OUTPUT_DIR)/ #2>/dev/null || true
	$(LATEX_CMD) main.tex #> /dev/null
	$(LATEX_CMD) main.tex #> /dev/null
	rm -f $(OUTPUT_DIR)/*.aux $(OUTPUT_DIR)/*.log $(OUTPUT_DIR)/*.toc $(OUTPUT_DIR)/*.out $(OUTPUT_DIR)/*.nav $(OUTPUT_DIR)/*.snm
	rm -rf svg-inkscape

# ─── Convert to Web using Pandoc ────────────────────────────────────────────
html: main.tex includes.tex
	echo "  [TeX -> HTML] Convertendo sessão: $(SUBJECT)"
	mkdir -p $(OUTPUT_DIR)
	mkdir -p $(OUTPUT_DIR)/resources
	cp -r resources/* $(OUTPUT_DIR)/resources/ #2>/dev/null || true
	pandoc main.tex -o $(TARGET_HTML) \
		--from latex \
		--standalone \
		--mathjax=https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-chtml-full.js \
		--css="../../style.css" \
		--metadata title="Clube de Matemática — $(SUBJECT)" \
		--metadata lang=pt-BR

# ─── Convert to Web using latexml ────────────────────────────────────────────
html-latexml: main.tex includes.tex
	@echo "  [TeX -> HTML via LaTeXML] Convertendo sessão: $(SUBJECT)"
	mkdir -p $(OUTPUT_DIR)
	mkdir -p $(OUTPUT_DIR)/resources
	cp -r resources/* $(OUTPUT_DIR)/resources/ 2>/dev/null || true
	latexml --dest=$(OUTPUT_DIR)/$(SUBJECT).xml main.tex
	latexmlpost --dest=$(OUTPUT_DIR)/index.html \
		--format=html5 \
		--mathml \
		--css=../../style.css \
		--navigationtoc=context \
		$(OUTPUT_DIR)/$(SUBJECT).xml
	rm -f $(OUTPUT_DIR)/$(SUBJECT).xml

# ─── Convert to Web using make4ht ───────────────────────────────────────
html-tex4ht: main.tex includes.tex
	@echo "  [TeX -> HTML via tex4ht] Convertendo: $(SUBJECT)"
	mkdir -p $(OUTPUT_DIR)
	mkdir -p $(OUTPUT_DIR)/resources
	cp -r resources/* $(OUTPUT_DIR)/resources/ 2>/dev/null || true
	make4ht -ulm draft -s -f html5 \
		-c ../../../config.cfg \
		-d $(OUTPUT_DIR) \
		main.tex \
		"mathml,mathjax,charset=utf-8"
	mv $(OUTPUT_DIR)/main.html $(OUTPUT_DIR)/index.html
	rm -f $(OUTPUT_DIR)/*.aux $(OUTPUT_DIR)/*.log $(OUTPUT_DIR)/*.out $(OUTPUT_DIR)/*.tmp


clean:
	echo "  [Clean] Removendo saídas de $(SUBJECT)"
	rm -rf $(OUTPUT_DIR)
