# Clube de Matemática — Base de Conhecimento

Repositório de materiais do Clube de Matemática @ 42 São Paulo.
Cada "subject" é uma reunião com teoria, exercícios e exemplos em C,
exportado para PDF e HTML.

## Quick Start

```bash
make all    # compila tudo (PDF + HTML + índice + guias)
```

**Todo o build é centralizado no Docker.** O host não precisa instalar nada
(TeX, Pandoc, Python): o `make` reexecuta o build dentro do container
`cm42-knowledge-base-builder` (reconstruído automaticamente na primeira
execução). Os arquivos gerados ficam com o seu usuário — o container roda com
`--user $(id -u):$(id -g)`; não é preciso `chown`.

Resultado em `docs/index.html` — abra no navegador.

---

## Estrutura

```
problems/              # Código-fonte LaTeX de cada subject
  .template/           #   arquivos canônicos compartilhados
    includes.tex       #     → preâmbulo (pacotes, cores, estilos, \capa, \tabela)
    resourcers.tex     #     → logotipos
    subject.tex        #     → modelo de configuração
    main.tex           #     → modelo de ponto de entrada
    Makefile           #     → build local do subject
    resources/         #     → SVGs do logo
  <area>/              #   ex: logic/, mistakes/, algebra/
    <subject>/         #   ex: cm42_00/
      subject.tex      #     → ÚNICA configuração (número, data, ficha da capa)
      main.tex         #     → ponto de entrada (lista as seções)
      includes.tex     #     → symlink para .template/ (não editar aqui)
      resourcers.tex   #     → symlink para .template/ (não editar aqui)
      Makefile         #     → symlink para .template/ (não editar aqui)
      sections/        #     → conteúdo dividido em arquivos .tex
      resources/       #     → imagens, SVGs
docs/                  # Saída gerada automaticamente
  style.css            #   CSS global (tema claro/escuro)
  index.html           #   Página principal com links para subjects e guias
  subjects/            #   Saída de cada subject (PDF + HTML)
  guidelines/          #   Guias convertidos para HTML
tools/                 # Scripts de apoio
  preprocess-tex.py    #   Achata \input{} e converte TikZ/circuitikz → SVG
  html-extra.lua       #   Filtro Pandoc: syntax highlighting, botão de tema
guidelines/            # Documentação de convenções e guias (formato .md)
  subject-assets.md    #   Referência de ambientes LaTeX disponíveis
  how-to-create-a-subject.md   #   Passo a passo para criar um subject
  how-to-add-styles.md         #   Guia de estilização CSS
  rules-of-the-base.md         #   Regras gerais do repositório
  template-solution.md         #   Template para soluções
```

**Como funciona:** todo subject nasce de `make new-subject` (copiado de
`problems/.template/`). O que varia de um subject para outro são apenas
`subject.tex` (número, data, ficha da capa) e os arquivos em `sections/`.
`includes.tex`, `resourcers.tex` e `Makefile` são **symlinks** para
`.template/` — o visual global é editado em um lugar só.

---

## Fluxo de Trabalho

### 1. Criar um subject

```bash
make new-subject AREA=logic NAME=cm42_04
```

Depois edite `subject.tex` e escreva as seções em `sections/`.
Veja o guia completo em `guidelines/how-to-create-a-subject.md`.

### 2. Build de um subject específico

```bash
make -C problems/logic/cm42_00 all     # PDF + HTML de um subject
make -C problems/logic/cm42_00 pdf     # só PDF
make -C problems/logic/cm42_00 html    # só HTML
```

Resultado: `docs/subjects/cm42_00/cm42_00.pdf` e `docs/subjects/cm42_00/index.html`.

### 3. Build global (todos os subjects)

```bash
make all      # style + html (todos subjects) + index + guidelines-html
make style    # só gera docs/style.css
make html     # compila todos os subjects (PDF + HTML)
make index    # só gera docs/index.html
make pdf      # idem html: compila todos os subjects (PDF + HTML)
```

---

## Comandos de Referência

| Comando | O que faz |
|---------|-----------|
| `make all` | `style` + `html` (todos subjects) + `index` + `guidelines-html` |
| `make style` | Gera `docs/style.css` |
| `make html` | Compila todos os subjects (PDF + HTML) |
| `make index` | Gera `docs/index.html` com links para subjects e guias |
| `make guidelines-html` | Converte `guidelines/*.md` para `docs/guidelines/*.html` |
| `make pdf` | Idem `html` — compila todos os subjects (PDF + HTML) |
| `make new-subject AREA=<a> NAME=<n>` | Cria um subject a partir de `problems/.template/` |
| `make check-subjects` | Audita symlinks, `subject.tex` e colunas incompatíveis com HTML |
| `make clean` | Remove artefatos de build + `docs/guidelines/` |
| `make distclean` | Remove `docs/` inteiro |
| `make -C problems/<area>/<sub> all` | Build de um subject específico |
| `make docker-build` | Reconstrói a imagem Docker (único alvo executado no host) |

> Todos os alvos acima (exceto `docker-build`) simplesmente reexecutam o make
> dentro do container — nada é buildado no host. No master, `make html` e
> `make pdf` são equivalentes: ambos executam `make -C problems/<area>/<subject> all`
> para cada subject.

---

## Build (Docker)

**O build é 100% centralizado no Docker.** O host não executa nenhuma build:
`make` (no master ou dentro de um subject) sempre reexecuta o make dentro do
container `cm42-knowledge-base-builder`, que provê o ambiente íntegro
(Pandoc 3.1.11, TeXLive, dvisvgm, Inkscape, Python). A imagem é reconstruída
sozinha na primeira execução; para forçá-la:

```bash
make docker-build   # reconstrói a imagem com Pandoc + TeXLive + dvisvgm
```

Como a delegação funciona:

1. No host (`CM42_IN_DOCKER` vazio), todos os alvos
   (`all`, `html`, `pdf`, `style`, `index`, `guidelines-html`, `new-subject`,
   `check-subjects`, `clean`, `distclean`) apontam para um único wrapper que
   roda: `docker run --rm --user "$(id -u):$(id -g)"`
   `-e CM42_IN_DOCKER=1 -e HOME=/tmp -v "$(CURDIR)":/data -w /data`
   `cm42-knowledge-base-builder make <alvo>`.
2. Dentro do container (`CM42_IN_DOCKER=1`) os alvos reais executam.
3. `--user` garante que os arquivos gerados sejam do usuário do host (sem
   `chown`); `HOME=/tmp` evita cache do TeX no repositório. Variáveis como
   `AREA`/`NAME` (do `new-subject`) são repassadas ao container via `-e`.
4. O mesmo wrapper existe no `problems/.template/Makefile`, então
   `make -C problems/<area>/<sub> ...` também roda 100% no container.

O passo a passo de criação + compilação (alvos do master e por subject) está em
`guidelines/how-to-create-a-subject.md` (seção "Executando a Compilação").

---

## Solução de Problemas

### `Permission denied` ao rodar `make`

Não deve ocorrer: todos os alvos rodam no container com
`--user $(id -u):$(id -g)`, então os arquivos gerados já são seus. Se algo
rodou como root por engano:

```bash
docker run --rm -v "$(pwd)":/data alpine chown -R 1000:1000 /data/docs
```

### Tabela no HTML aparece como texto puro (div.tabular)

O Pandoc não entende `\newcolumntype`. Use apenas tipos de coluna padrão
(`l`, `c`, `r`, `p{...}`) em `tabular` ou no helper `\tabela`.

### Diagrama circuitikz não aparece no HTML

Evite a opção `[symbols]` do `circuitikz` — não disponível no TeXLive do
Debian bookworm.

---

## Dependências (Docker)

A imagem inclui: Pandoc 3.1.11, TeXLive 2022, Python 3, dvisvgm 3.0.3,
Inkscape, cm-super, ghostscript. O host precisa apenas do Docker.