SUBJECT      := $(notdir $(CURDIR))
OUTPUT_DIR   := ../../../docs/subjects/$(SUBJECT)
TARGET_PDF   := $(OUTPUT_DIR)/$(SUBJECT).pdf
TARGET_HTML  := $(OUTPUT_DIR)/index.html
TOOLS_DIR    := ../../../tools
BUILD_DIR    := .build

LATEX_CMD    := pdflatex -shell-escape -interaction=nonstopmode \
                -output-directory=$(OUTPUT_DIR) -jobname=$(SUBJECT)

.PHONY: all pdf html clean

# ─── Modo container (CM42_IN_DOCKER=1): build real ─────────────────────────────
ifeq ($(CM42_IN_DOCKER),1)

all: pdf html

pdf: main.tex includes.tex resourcers.tex subject.tex
	@mkdir -p $(OUTPUT_DIR)
	cp -r resources/* $(OUTPUT_DIR)/ 2>/dev/null || true
	-$(LATEX_CMD) main.tex
	-$(LATEX_CMD) main.tex
	rm -f $(OUTPUT_DIR)/*.aux $(OUTPUT_DIR)/*.log $(OUTPUT_DIR)/*.toc \
	      $(OUTPUT_DIR)/*.out $(OUTPUT_DIR)/*.nav $(OUTPUT_DIR)/*.snm
	rm -rf svg-inkscape

html: main.tex includes.tex resourcers.tex subject.tex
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

endif

# ═══════════════════════════════════════════════════════════════════════════════
#  MODO HOST — TUDO centralizado no Docker. No host este Makefile apenas
#  reexecuta o build dentro do container (provedor de libs e ambiente);
#  nenhuma build é executada no host.
# ═══════════════════════════════════════════════════════════════════════════════
ifeq ($(CM42_IN_DOCKER),)

CM42_DOCKER_IMAGE ?= cm42-knowledge-base-builder
CM42_REPO_ROOT := $(abspath $(CURDIR)/../../..)
CM42_IN_REPO   := $(CURDIR:$(CM42_REPO_ROOT)/%=%)

all: _cm42_docker_run
pdf: _cm42_docker_run
html: _cm42_docker_run
clean: _cm42_docker_run

.PHONY: _cm42_docker_run

_cm42_docker_run:
	@if ! docker image inspect $(CM42_DOCKER_IMAGE) >/dev/null 2>&1; then \
		echo "  [Docker] imagem não encontrada — construindo a partir de $(CM42_REPO_ROOT)/Dockerfile..."; \
		docker build -t $(CM42_DOCKER_IMAGE) $(CM42_REPO_ROOT); \
	fi
	@echo "  [Docker] executando o make dentro do container..."
	@docker run --rm --user "$(shell id -u):$(shell id -g)" \
		-e CM42_IN_DOCKER=1 -e HOME=/tmp \
		-v "$(CM42_REPO_ROOT)":/data \
		$(CM42_DOCKER_IMAGE) \
		make --no-print-directory -C /data/$(CM42_IN_REPO) $(or $(MAKECMDGOALS),all)

endif