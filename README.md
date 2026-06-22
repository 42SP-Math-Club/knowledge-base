    # Clube de Matemática — Base de Conhecimento

Repositório de materiais do Clube de Matemática @ 42 São Paulo.
Cada "subject" é uma reunião com teoria, exercícios e exemplos em C,
exportado para PDF e HTML.

## Estrutura

```
problems/              # Código-fonte de cada subject (LaTeX)
  <area>/              #   ex: logic/, algebra/, ...
    <subject>/         #   ex: cm42_03_01/
      main.tex         #     → ponto de entrada (edite título, data, seções)
      includes.tex     #     → preâmbulo (pacotes, cores, estilos)
      resourcers.tex   #     → logotipos e recursos visuais
      sections/        #     → conteúdo dividido em arquivos .tex
      resources/       #     → imagens, SVGs
docs/                  # Saída gerada automaticamente
  style.css            #   CSS global (tema claro/escuro)
  index.html           #   Página principal com links para todos os subjects
  subjects/            #   Saída de cada subject (PDF + HTML)
tools/                 # Scripts de apoio
  preprocess-tex.py    #   Achata \input{} e converte TikZ → SVG
  html-extra.lua       #   Filtro Pandoc: syntax highlighting, botão de tema
```

## Como criar um novo subject

1. Copie `problems/logic/cm42_03_01/` para `problems/<area>/<seu_nome>/`
2. Edite `main.tex`: título, data, infobox, lista de seções
3. Edite os arquivos em `sections/` com o conteúdo
4. Coloque imagens em `resources/`
5. Execute o build:

   ```bash
   make docker-make
   ```

   O resultado estará em `docs/subjects/<seu_nome>/`

## Build

**Recomendado (Docker):**

```bash
make docker-build   # constrói a imagem (uma vez)
make docker-make    # compila todos os subjects
```

**Nativo (requer TeXLive, Pandoc, Python, dvisvgm, Inkscape):**

```bash
make check-deps     # verifica ferramentas instaladas
make install-deps   # instala dependências
make                # compila tudo
```

## Dependências (Docker)

A imagem inclui: Pandoc 3.1.11, TeXLive 2022, Python 3, dvisvgm 3.0.3,
Inkscape, cm-super, ghostscript. O host precisa apenas do Docker.
