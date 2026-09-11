# ═══════════════════════════════════════════════════════════════════════════════
#   Clube de Matemática — Master Makefile (Orchestrator)
# ═══════════════════════════════════════════════════════════════════════════════

DOCS_DIR   := docs
CSS_FILE   := $(DOCS_DIR)/style.css
INDEX_HTML := $(DOCS_DIR)/index.html

SUBJECTS := $(patsubst %/Makefile,%,$(wildcard problems/*/Makefile problems/*/*/Makefile))
GUIDELINES_SRC := $(wildcard guidelines/*.md)
GUIDELINES_HTML := $(patsubst guidelines/%.md,docs/guidelines/%.html,$(GUIDELINES_SRC))

# ── Modo de execução ────────────────────────────────────────────────────────────
#  TUDO roda dentro do container Docker (provedor de libs e ambiente). No host,
#  os alvos apenas reexecutam o make no container (ver "MODO HOST" no fim do
#  arquivo); nenhuma build é executada no host.
CM42_DOCKER_IMAGE ?= cm42-knowledge-base-builder

.PHONY: all clean distclean html pdf index style guidelines-html new-subject check-subjects $(SUBJECTS)

# ═══════════════════════════════════════════════════════════════════════════════
#  MODO CONTAINER (CM42_IN_DOCKER=1) — execução real de todos os alvos.
# ═══════════════════════════════════════════════════════════════════════════════
ifeq ($(CM42_IN_DOCKER),1)

all: style html guidelines-html index
	@echo "  ✓ Base de conhecimento e site centralizados atualizados com sucesso!"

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
	    '' \
	    '/* --- Collapsible topics --- */' \
	    '.topic { margin-bottom: 1.5rem; }' \
	    '.topic-title { cursor: pointer; user-select: none; display: inline-block; padding: 0.25rem 0.75rem; background: var(--surface); border: 1px solid var(--code-border); border-radius: 4px; margin: 0 0 0.5rem 0; font-size: 1.1rem; }' \
	    '.topic-title:hover { background: var(--code-border); }' \
	    '.topic-cards { display: block; }' \
	    '.topic.collapsed .topic-cards { display: none; }' \
	    '.topic-title .arrow { margin-left: 0.5rem; font-size: 0.9rem; }' \
	    '' \
	    '/* --- Mobile responsive --- */' \
	    '@media (max-width: 640px) {' \
	    'body { padding: 1rem; }' \
	    '.hero { padding: 1.5rem 1rem; }' \
	    '.hero h1 { font-size: 1.8rem; }' \
	    '.topic-title { font-size: 1rem; padding: 0.2rem 0.5rem; }' \
	    '.card { padding: 1rem; }' \
	    '.card-t { font-size: 1.1rem; }' \
	    '}' \
	    > $(CSS_FILE)

# ─── Recursive call of all subjects ---- ──────────────────────────────────────
html: $(SUBJECTS)

$(SUBJECTS):
	@if [ -f $@/Makefile ]; then \
		$(MAKE) -C $@ all; \
	fi

# ─── PDF only ---- ────────────────────────────────────────────────────────────
pdf: $(SUBJECTS)

# ─── Convert guidelines to HTML ---- ─────────────────────────────────────────
guidelines-html: $(GUIDELINES_HTML)
	@echo "  ✓ guidelines convertidos para HTML."

docs/guidelines/%.html: guidelines/%.md
	@mkdir -p docs/guidelines
	@pandoc $< -o $@ \
		--from markdown --to html5 --standalone \
		--mathjax \
		--css="../style.css" \
		--metadata title="$(notdir $*)" \
		--metadata lang=pt-BR

index: guidelines-html
	@echo "[Master] Construindo página de índice principal..."
	@{ \
	printf '<!DOCTYPE html>\n<html lang="pt-BR">\n<head>\n'; \
	printf '  <meta charset="utf-8">\n'; \
	printf '  <meta name="viewport" content="width=device-width, initial-scale=1">\n'; \
	printf '  <title>Knowledge Base — Clube de Matemática</title>\n'; \
	printf '  <link rel="stylesheet" href="style.css">\n'; \
	printf '<script>function toggleTopic(e){var t=e.closest(".topic");t.classList.toggle("collapsed");e.querySelector(".arrow").textContent=t.classList.contains("collapsed")?"▸":"▾"}</script>\n</head>\n<body>\n'; \
	printf '  <div class="hero"><h1>Clube de Matemática</h1><p>42 São Paulo — Base de Conhecimento</p></div>\n'; \
	printf '  <h2>Sessões Disponíveis</h2>\n  <div class="grid">\n'; \
	} > $(INDEX_HTML)
	@for area_dir in problems/*/; do \
		area=$$(basename $$area_dir); \
		subs=""; \
		for sub_dir in $$area_dir*/; do \
			[ -d "$$sub_dir" ] || continue; \
			sub=$$(basename $$sub_dir); \
			[ -d $(DOCS_DIR)/subjects/$$sub ] && subs="$$subs $$sub"; \
		done; \
		if [ -n "$$subs" ]; then \
			printf '    <div class="topic collapsed">\n' >> $(INDEX_HTML); \
			printf '      <h3 class="topic-title" onclick="toggleTopic(this)">%s <span class="arrow">▸</span></h3>\n' "$$area" >> $(INDEX_HTML); \
			printf '      <div class="topic-cards">\n' >> $(INDEX_HTML); \
			for sub in $$subs; do \
				printf '        <div class="card">\n' >> $(INDEX_HTML); \
				printf '          <div class="card-t">%s</div>\n' "$$sub" >> $(INDEX_HTML); \
				printf '          <ul>\n' >> $(INDEX_HTML); \
				if [ -f $(DOCS_DIR)/subjects/$$sub/index.html ]; then printf '            <li><a href="subjects/%s/index.html">Versão Web (HTML)</a></li>\n' "$$sub" >> $(INDEX_HTML); fi; \
				if [ -f $(DOCS_DIR)/subjects/$$sub/$$sub.pdf ]; then printf '            <li><a href="subjects/%s/%s.pdf" target="_blank">Versão Caderno (PDF)</a></li>\n' "$$sub" "$$sub" >> $(INDEX_HTML); fi; \
				printf '          </ul>\n        </div>\n' >> $(INDEX_HTML); \
			done; \
			printf '      </div>\n    </div>\n' >> $(INDEX_HTML); \
		fi; \
	done
	@guidelines_list=$$(ls docs/guidelines/*.html 2>/dev/null | xargs -r -n1 basename -s .html 2>/dev/null); \
	if [ -n "$$guidelines_list" ]; then \
		printf '    <div class="topic collapsed">\n' >> $(INDEX_HTML); \
		printf '      <h3 class="topic-title" onclick="toggleTopic(this)">guias <span class="arrow">▸</span></h3>\n' >> $(INDEX_HTML); \
		printf '      <div class="topic-cards">\n' >> $(INDEX_HTML); \
		for g in $$guidelines_list; do \
			printf '        <div class="card">\n' >> $(INDEX_HTML); \
			printf '          <div class="card-t">%s</div>\n' "$$g" >> $(INDEX_HTML); \
			printf '          <ul><li><a href="guidelines/%s.html">Abrir guia (HTML)</a></li></ul>\n' "$$g" >> $(INDEX_HTML); \
			printf '        </div>\n' >> $(INDEX_HTML); \
		done; \
		printf '      </div>\n    </div>\n' >> $(INDEX_HTML); \
	fi
	@{ \
	printf '  </div>\n</body>\n</html>\n'; \
	} >> $(INDEX_HTML)
	@echo "  ✓ $(INDEX_HTML) atualizado."

# ─── Clean (keeps output in docs/ — only removes intermediates) ──────────────
clean:
	@for dir in $(SUBJECTS); do $(MAKE) -C $$dir clean; done
	rm -rf tools/__pycache__/ problems/*/*/__pycache__/ docs/guidelines/
# ─── Distclean (removes all generated output) ─────────────────────────────────
distclean: clean
	rm -rf $(DOCS_DIR)

# ─── Scaffold de novo subject (cria a partir de problems/.template) ──────────
new-subject:
	@if [ -z "$(AREA)" ] || [ -z "$(NAME)" ]; then \
		echo "Uso: make new-subject AREA=<area> NAME=<nome>"; \
		echo "Ex.: make new-subject AREA=logic NAME=cm42_04"; \
		exit 1; \
	fi
	@if [ -e "problems/$(AREA)/$(NAME)" ]; then \
		echo "ERRO: problems/$(AREA)/$(NAME) já existe."; \
		exit 1; \
	fi
	@mkdir -p problems/$(AREA)
	cp -a problems/.template problems/$(AREA)/$(NAME)
	ln -sf ../../.template/includes.tex   problems/$(AREA)/$(NAME)/includes.tex
	ln -sf ../../.template/resourcers.tex problems/$(AREA)/$(NAME)/resourcers.tex
	ln -sf ../../.template/Makefile       problems/$(AREA)/$(NAME)/Makefile
	@echo "  ✓ Subject criado em problems/$(AREA)/$(NAME)"
	@echo "  Próximos passos:"
	@echo "    1. Edite subject.tex (número, data e ficha da capa)"
	@echo "    2. Crie os arquivos em sections/ e ajuste os \\input em main.tex"
	@echo "    3. Build: make -C problems/$(AREA)/$(NAME) all"

# ─── Auditoria de consistência (symlinks e subject.tex) ───────────────────────
check-subjects:
	@for dir in $(SUBJECTS); do \
		if [ ! -f "$$dir/subject.tex" ]; then \
			echo "  [ERR] $$dir/subject.tex ausente"; \
		fi; \
		for f in includes.tex resourcers.tex Makefile; do \
			if [ -L "$$dir/$$f" ]; then \
				if [ "$$dir/$$f" -ef problems/.template/$$f ]; then \
					:; \
				else \
					echo "  [ERR] $$dir/$$f aponta para outro arquivo (esperado: problems/.template/$$f)"; \
				fi; \
			else \
				echo "  [WARN] $$dir/$$f não é symlink (virou cópia? use make new-subject)"; \
			fi; \
		done; \
		if grep -q '\\newcolumntype' "$$dir"/sections/*.tex 2>/dev/null; then \
			echo "  [WARN] $$dir: \\newcolumntype em sections/ quebra o HTML"; \
		fi; \
		if grep -q '\\newcolumntype\|{C}' "$$dir"/sections/*.tex 2>/dev/null; then \
			echo "  [WARN] $$dir: coluna 'C' em sections/ não renderiza no HTML"; \
		fi; \
	done
	@echo "  ✓ check-subjects concluído."

# ─── Fim do modo container ──────────────────────────────────────────────────────

endif

# ═══════════════════════════════════════════════════════════════════════════════
#  MODO HOST — TUDO é centralizado no Docker. O host não executa nenhuma build:
#  cada alvo apenas reexecuta o make dentro do container (provedor de libs e
#  ambiente). Variáveis de comando (AREA, NAME) são repassadas ao container via
#  -e, e os arquivos gerados ficam do usuário do host (--user id_uid:id_gid).
# ═══════════════════════════════════════════════════════════════════════════════
ifeq ($(CM42_IN_DOCKER),)

all html pdf style index guidelines-html new-subject check-subjects clean distclean: _cm42_delegate

.PHONY: _cm42_delegate docker-build

_cm42_delegate:
	@if ! docker image inspect $(CM42_DOCKER_IMAGE) >/dev/null 2>&1; then \
		echo "  [Docker] imagem não encontrada — construindo..."; \
		docker build -t $(CM42_DOCKER_IMAGE) .; \
	fi
	@echo "  [Docker] executando o make dentro do container..."
	@docker run --rm --user "$(shell id -u):$(shell id -g)" \
		-e CM42_IN_DOCKER=1 -e HOME=/tmp -e AREA -e NAME \
		-v "$(CURDIR)":/data -w /data \
		$(CM42_DOCKER_IMAGE) \
		make --no-print-directory $(or $(MAKECMDGOALS),all)

docker-build:
	@echo "[Docker] Construindo a imagem com Pandoc, TeXLive e dvisvgm..."
	docker build -t $(CM42_DOCKER_IMAGE) .

endif
