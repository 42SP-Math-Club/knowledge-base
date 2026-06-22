# Makefile template for new subjects.
# Copy this file into problems/<area>/<subject>/Makefile.
# For PDF: needs --shell-escape for Inkscape (\includesvg).

SUBJECT      := $(notdir $(CURDIR))
OUTPUT_DIR   := ../../../docs/subjects/$(SUBJECT)
TARGET_PDF   := $(OUTPUT_DIR)/$(SUBJECT).pdf
TARGET_HTML  := $(OUTPUT_DIR)/index.html
TOOLS_DIR    := ../../../tools
BUILD_DIR    := .build

LATEX_CMD    := pdflatex -shell-escape -interaction=nonstopmode \
                -output-directory=$(OUTPUT_DIR) -jobname=$(SUBJECT)

.PHONY: all pdf html clean

all: pdf html

pdf: main.tex includes.tex resourcers.tex
	@mkdir -p $(OUTPUT_DIR)
	cp -r resources/* $(OUTPUT_DIR)/ 2>/dev/null || true
	-$(LATEX_CMD) main.tex
	-$(LATEX_CMD) main.tex
	rm -f $(OUTPUT_DIR)/*.aux $(OUTPUT_DIR)/*.log $(OUTPUT_DIR)/*.toc \
	      $(OUTPUT_DIR)/*.out $(OUTPUT_DIR)/*.nav $(OUTPUT_DIR)/*.snm
	rm -rf svg-inkscape

html: main.tex includes.tex resourcers.tex
	@mkdir -p $(OUTPUT_DIR) $(OUTPUT_DIR)/resources
	cp -r resources/* $(OUTPUT_DIR)/resources/ 2>/dev/null || true
	python3 $(TOOLS_DIR)/preprocess-tex.py "$(CURDIR)" "$(OUTPUT_DIR)" "$(BUILD_DIR)"
	pandoc $(BUILD_DIR)/main.tex -o $(TARGET_HTML) \
		--from latex --to html5 --standalone \
		--mathjax=https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-chtml-full.js \
		--css="../../style.css" \
		--metadata title="Clube de Matemática — $(SUBJECT)" \
		--metadata lang=pt-BR \
		--lua-filter=$(TOOLS_DIR)/html-extra.lua \
		--highlight-style=pygments
	rm -rf $(BUILD_DIR) $(CURDIR)/.tikz_build

clean:
	rm -rf $(BUILD_DIR) $(CURDIR)/.tikz_build svg-inkscape
