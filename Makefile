# ═══════════════════════════════════════════════════════════════════════════════
#   Clube de Matemática — Master Makefile (Orchestrator)
# ═══════════════════════════════════════════════════════════════════════════════

DOCS_DIR   := docs
CSS_FILE   := $(DOCS_DIR)/style.css
INDEX_HTML := $(DOCS_DIR)/index.html

# ─── Detection of OS ----------------──────────────────────────────────────────
ifeq ($(OS),Windows_NT)
    RM_DIR_CMD := rm -rf
    OS_NAME    := Windows
else
    UNAME_S := $(shell uname -s)
    ifeq ($(UNAME_S),Linux)
        RM_DIR_CMD := rm -rf
        OS_NAME    := Linux
    else ifeq ($(UNAME_S),Darwin)
        RM_DIR_CMD := rm -rf
        OS_NAME    := macOS
    else
        RM_DIR_CMD := rm -rf
        OS_NAME    := Unknown
    endif
endif

# Map dynamic all subdir os subjetcs
SUBJECTS_DIR := subjects
SUBJECTS := $(patsubst %/Makefile,%,$(wildcard problems/*/Makefile problems/*/*/Makefile))

.PHONY: all clean distclean html pdf index style $(SUBJECTS) check-deps install-deps

all: style html index
	@echo "  ✓ Base de conhecimento e site centralizados atualizados com sucesso!"

# ─── Verify and Install dependencies ---------------- ─────────────────────────

check-deps:
	@echo "Verificando ferramentas do sistema..."
	@command -v pandoc >/dev/null 2>&1 && echo "  [✓] Pandoc instalado" || echo "  [✗] Pandoc NÃO ENCONTRADO"
	@command -v pdflatex >/dev/null 2>&1 && echo "  [✓] LaTeX (pdflatex) instalado" || echo "  [✗] LaTeX NÃO ENCONTRADO"
	@command -v python3 >/dev/null 2>&1 && echo "  [✓] Python 3 instalado" || echo "  [✗] Python 3 NÃO ENCONTRADO"
	@command -v dvisvgm >/dev/null 2>&1 && echo "  [✓] dvisvgm instalado (necessário para SVGs)" || echo "  [✗] dvisvgm NÃO ENCONTRADO"

install-deps:
	@echo "Iniciando instalação de dependências para: $(OS_NAME)..."
ifeq ($(OS_NAME),Linux)
	sudo apt-get update
	sudo apt-get install -y --no-install-recommends \
		pandoc \
		texlive-latex-base \
		texlive-latex-recommended \
		texlive-latex-extra \
		texlive-science \
		texlive-fonts-recommended \
		python3 \
		dvisvgm
	@echo "  ✓ Todas as dependências foram instaladas via apt-get."
else ifeq ($(OS_NAME),macOS)
	@command -v brew >/dev/null 2>&1 || (echo "Erro: Homebrew não encontrado. Instale o Homebrew primeiro." && exit 1)
	brew install pandoc python dvisvgm
	@echo "Instalando ecossistema LaTeX (pode demorar)..."
	brew install --cask mactex-no-gui
	@echo "  ✓ Dependências do Mac instaladas via Homebrew."
else ifeq ($(OS_NAME),Windows)
	@echo "Executando instalador via winget (certifique-se de estar no terminal como Admin)..."
	winget install JohnMacFarlane.Pandoc
	@echo "Aviso: Para o LaTeX no Windows, baixe e instale o MiKTeX manualmente em: https://miktex.org/"
	@echo "Aviso: Instale também Python 3 e dvisvgm manualmente."
else
	@echo "Sistema operacional não suportado automaticamente. Instale o Pandoc, TexLive (completo), Python 3 e dvisvgm manualmente."
endif

# ─── Geneartion of style (Style Dark Mode 42) ---──────────────────────────────
style:
	@mkdir -p $(DOCS_DIR)
	@echo "[Master] Atualizando CSS Global..."
	@printf '%s\n' \
	    ':root { --bg: #ffffff; --surface: #f1f5f9; --text: #1e293b; --muted: #64748b; --accent: #1F3A8A; --accent-light: #2563eb; --code-bg: #f8fafc; --code-border: #e2e8f0; --code-text: #1e293b; }' \
	    ':root.dark-mode { --bg: #0f1117; --surface: #1a1d27; --text: #e2e8f0; --muted: #94a3b8; --accent: #1F3A8A; --accent-light: #3b82f6; --code-bg: #13161f; --code-border: #2d3142; --code-text: #e2e8f0; }' \
	    'body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; background: var(--bg); color: var(--text); max-width: 900px; margin: 0 auto; padding: 2rem; line-height: 1.5; }' \
	    'h1, h2, h3 { color: var(--text); font-weight: 700; margin-top: 2rem; }' \
	    'a { color: var(--accent-light); text-decoration: none; }' \
	    'a:hover { text-decoration: underline; }' \
	    '.hero { background: var(--surface); padding: 3rem 2rem; border-radius: 8px; border-left: 4px solid var(--accent-light); margin-bottom: 2rem; }' \
	    '.hero h1 { margin: 0 0 0.5rem 0; font-size: 2.5rem; }' \
	    '.hero p { margin: 0; color: var(--muted); font-size: 1.1rem; }' \
	    '.grid { display: block; margin-top: 1.5rem; }' \
	    '.card { background: var(--surface); border: 1px solid var(--code-border); padding: 1.5rem; border-radius: 6px; margin-bottom: 1rem; }' \
	    '.card-t { font-size: 1.3rem; font-weight: bold; margin: 0 0 0.5rem 0; color: var(--text); text-transform: capitalize; }' \
	    '.card ul { margin: 0; padding-left: 1.2rem; }' \
	    '.card li { margin: 0.4rem 0; }' \
	    '.infobox { background: var(--surface); border-left: 4px solid var(--accent); padding: 1rem; margin: 1.5rem 0; border-radius: 4px; }' \
	    '.alertbox { background: rgba(239, 68, 68, 0.1); border: 1px solid #ef4444; border-left: 5px solid #ef4444; padding: 1rem; margin: 1.5rem 0; border-radius: 4px; }' \
	    '.citacao { background: rgba(255,255,255,0.02); border-left: 3px solid var(--muted); padding: 0.5rem 1rem; font-style: italic; margin: 1rem 0; }' \
	    '' \
	    '/* --- Tables --- */' \
	    'table { border-collapse: collapse; width: 100%; margin: 1.5rem 0; }' \
	    'th, td { padding: 0.5rem 1rem; border: 1px solid var(--code-border); }' \
	    'th { background: var(--surface); color: var(--text); font-weight: 700; }' \
	    'td { background: var(--bg); }' \
	    'tr:nth-child(even) td { background: rgba(255,255,255,0.02); }' \
	    '' \
	    '/* --- Code blocks --- */' \
	    'pre { background: var(--code-bg); border: 1px solid var(--code-border); border-radius: 4px; padding: 1rem; overflow-x: auto; font-size: 0.85rem; color: var(--code-text); }' \
	    'code { font-family: "Fira Code", "Cascadia Code", "JetBrains Mono", "Consolas", monospace; font-size: 0.9em; }' \
	    'pre code { background: none; padding: 0; border: none; }' \
	    '.code-caption { font-size: 0.85rem; color: var(--muted); margin-top: 0.25rem; text-align: center; }' \
	    '.code-block-wrapper { margin: 1.5rem 0; }' \
	    '' \
	    '/* --- Images --- */' \
	    'img { max-width: 100%; height: auto; }' \
	    '' \
	    '/* --- Header / theme toggle --- */' \
	    '.site-header { display: flex; align-items: center; gap: 0.75rem; font-size: 0.85rem; color: var(--muted); margin-bottom: 2rem; padding-bottom: 0.75rem; border-bottom: 1px solid var(--code-border); }' \
	    '.theme-toggle { background: var(--surface); color: var(--text); border: 1px solid var(--code-border); border-radius: 4px; cursor: pointer; font-size: 1.1rem; padding: 4px 8px; line-height: 1; }' \
	    '.theme-toggle:hover { border-color: var(--accent-light); }' \
	    '' \
	    '/* --- Center --- */' \
	    '.center { text-align: center; }' \
	    '' \
	    '/* --- Title block header --- */' \
	    'header#title-block-header { border-bottom: 2px solid var(--accent); margin-bottom: 2rem; padding-bottom: 1rem; }' \
	    '.title { font-size: 2rem; color: var(--text); }' \
	    '' \
	    '/* --- Minipage side-by-side --- */' \
	    '.minipage-wrapper { display: inline-block; vertical-align: top; width: 45%; margin: 0.5rem 2%; }' \
	    > $(CSS_FILE)

# ─── Recursive call of all subjects ---- ──────────────────────────────────────
html: $(SUBJECTS)

$(SUBJECTS):
	@if [ -f $@/Makefile ]; then \
		$(MAKE) -C $@ all; \
	fi

# ─── PDF only ---- ────────────────────────────────────────────────────────────
pdf: $(SUBJECTS)
index:
	@echo "[Master] Construindo página de índice principal..."
	@{ \
	printf '<!DOCTYPE html>\n<html lang="pt-BR">\n<head>\n'; \
	printf '  <meta charset="utf-8">\n  <title>Knowledge Base — Clube de Matemática</title>\n'; \
	printf '  <link rel="stylesheet" href="style.css">\n</head>\n<body>\n'; \
	printf '  <div class="hero"><h1>Clube de Matemática</h1><p>42 São Paulo — Base de Conhecimento</p></div>\n'; \
	printf '  <h2>Sessões Disponíveis</h2>\n  <div class="grid">\n'; \
	} > $(INDEX_HTML)
	@for dir in $(wildcard $(DOCS_DIR)/subjects/*); do \
		sub=$$(basename $$dir); \
		printf '    <div class="card">\n' >> $(INDEX_HTML); \
		printf '      <div class="card-t">%s</div>\n' "$$sub" >> $(INDEX_HTML); \
		printf '      <ul>\n' >> $(INDEX_HTML); \
		if [ -f $$dir/index.html ]; then printf '        <li><a href="subjects/%s/index.html">Versão Web (HTML)</a></li>\n' "$$sub" >> $(INDEX_HTML); fi; \
		if [ -f $$dir/$$sub.pdf ]; then printf '        <li><a href="subjects/%s/%s.pdf" target="_blank">Versão Caderno (PDF)</a></li>\n' "$$sub" "$$sub" >> $(INDEX_HTML); fi; \
		printf '      </ul>\n    </div>\n' >> $(INDEX_HTML); \
	done
	@{ \
	printf '  </div>\n</body>\n</html>\n'; \
	} >> $(INDEX_HTML)
	@echo "  ✓ $(INDEX_HTML) atualizado."

# ─── Clean (keeps output in docs/ — only removes intermediates) ──────────────
clean:
	@for dir in $(SUBJECTS); do $(MAKE) -C $$dir clean; done
	rm -rf tools/__pycache__/ problems/*/*/__pycache__/
# ─── Distclean (removes all generated output) ─────────────────────────────────
distclean: clean
	$(RM_DIR_CMD) $(DOCS_DIR)

DOCKER_IMAGE := cm42-knowledge-base-builder

docker-build:
	@echo "[Docker] Construindo a imagem com Pandoc, TeXLive e dvisvgm..."
	docker build -t $(DOCKER_IMAGE) .

docker-make:
	@echo "[Docker] Executando a compilação completa dentro do container..."
	docker run --rm -v "$(CURDIR)":/data $(DOCKER_IMAGE) sh -c "make distclean && make"

docker-clean:
	@echo "[Docker] Executando o distclean dentro do container..."
	docker run --rm -v "$(CURDIR)":/data $(DOCKER_IMAGE) make distclean
