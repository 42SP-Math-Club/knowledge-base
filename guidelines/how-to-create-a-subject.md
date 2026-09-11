# Como Criar um Subject

Guia passo a passo para adicionar um novo subject à Base de Conhecimento.

---

## Visão Geral

Cada subject é uma pasta em `problems/<area>/<subject>/` contendo:

| Arquivo | Papel |
|---------|-------|
| `subject.tex` | **Único arquivo de configuração** — número, data e ficha da capa |
| `main.tex` | Ponto de entrada — lista as seções via `\input{sections/...}` |
| `sections/*.tex` | **Todo o conteúdo** (o que você realmente escreve) |
| `resources/` | Imagens e SVGs locais |

`includes.tex`, `resourcers.tex` e `Makefile` **não existem** dentro do
subject: são *symlinks* para `problems/.template/`. Se o compartilhado
precisar mudar, edite em `problems/.template/` — o efeito se propaga a
todos os subjects automaticamente (e `make check-subjects` valida os
links). Por isso, **nunca copie um subject inteiro à mão** (`cp -r`); use
o comandos do Makefile abaixo, que já cria os links corretos.

---

## 1. Escolha a Área

Áreas existentes: `logic/`, `mistakes/`. Crie uma nova pasta se
necessário (ex: `algebra/`, `probability/`) — basta passar `AREA`.

## 2. Gere o Subject (Scaffold)

O master Makefile cria o subject a partir do template `problems/.template`:

```bash
make new-subject AREA=logic NAME=cm42_04
```

Isso cria `problems/logic/cm42_04/` com `subject.tex`, `main.tex`,
`sections/01_introducao.tex` e os symlinks dos arquivos compartilhados.
Rodar de novo com o mesmo `NAME` (ou sem `AREA`/`NAME`) falha com mensagem
de uso/erro. Como todo comando `make`, o scaffold roda dentro do container —
o host não executa nada.

## 3. Edite `subject.tex`

Todo o cabeçalho, capa e ficha saem daqui:

```latex
\newcommand{\reuniaoPrefixo}{Reunião}   % ou "Revisão"
\newcommand{\reuniaoNumero}{004}
\newcommand{\reuniaoData}{Junho de 2026}

\newcommand{\reuniaoFicha}{%
  \textbf{Tema:} ...\\
  \textbf{Problema central:} ...\\
  \textbf{Preparado por:} ...
}
```

Linhas em `\reuniaoFicha` seguem o padrão `\textbf{Chave:} valor\\`.
Adicione/remova linhas conforme o subject.

## 4. Escreva as Seções

Crie arquivos em `sections/` (ex: `01_notacao.tex`, `02_problema.tex`) e
liste-os no `main.tex`:

```latex
\input{sections/01_introducao}        \newpage
\input{sections/02_notacao}
```

O `\newpage` ao final força início de página — remova se preferir quebrar
naturalmente.

Ambientes LaTeX disponíveis:

| Ambiente | Para quê |
|----------|----------|
| `infobox` | Caixa azul para destaques |
| `alertbox` | Caixa vermelha para avisos |
| `citacao` | Bloco de citação com barra lateral |
| `lstlisting[style=cstyle]` | Bloco de código C |
| `tikzpicture` / `circuitikz` | Diagramas (convertidos para SVG no HTML) |
| `minipage` | Layout lado a lado |
| `\tabela{cols}{linhas}` | Tabela com visual padrão |

Veja a referência completa em `guidelines/subject-assets.md`.

## 5. Adicione Imagens em `resources/`

SVGs e logos vão em `resources/` e são copiados no build. Use paths
relativos ao `main.tex`:

```latex
\includesvg[width=0.45\textwidth]{resources/42SPcm_back.svg}
```

## 6. Faça o Build Local

Teste o subject individualmente antes do build global:

```bash
make -C problems/<area>/<novo_subject> all     # PDF + HTML
make -C problems/<area>/<novo_subject> pdf     # só PDF
make -C problems/<area>/<novo_subject> html    # só HTML
```

Resultado em `docs/subjects/<novo_subject>/` (PDF + HTML). Confira a capa,
o cabeçalho com o número da reunião e a renderização de tabelas/diagramas.

O build é centralizado no Docker: o host não precisa de TeX/Pandoc — o make
reexecuta tudo dentro do container `cm42-knowledge-base-builder` (reconstruído
automaticamente na primeira execução), com os arquivos gerados ficando do seu
usuário.

## 7. Build Global

Depois que o subject estiver pronto, rode o build de todos os subjects:

```bash
make        # atalho para "make all"
make all    # style + html (todos subjects) + index + guidelines-html
```

O `docs/index.html` é atualizado automaticamente com o novo subject.

---

## Executando a Compilação (referência)

Toda a compilação roda dentro do container Docker `cm42-knowledge-base-builder`
(o host não executa build nenhuma). Os alvos abaixo são invocados da raiz do
repositório ou dentro de um subject.

### Alvos do subject (`make -C problems/<area>/<subject> <alvo>`)

| Comando | O que faz |
|---------|-----------|
| `make -C <subject> all` | PDF + HTML do subject (default) |
| `make -C <subject> pdf` | Só o PDF |
| `make -C <subject> html` | Só o HTML |
| `make -C <subject> clean` | Remove artefatos de build do subject |

### Alvos do master (`make <alvo>` na raiz)

| Comando | O que faz |
|---------|-----------|
| `make all` | `style` + `html` (todos subjects) + `index` + `guidelines-html` |
| `make html` | Compila todos os subjects (PDF + HTML) |
| `make pdf` | Idem `html` — compila todos os subjects (PDF + HTML) |
| `make style` | Gera `docs/style.css` |
| `make index` | Gera `docs/index.html` |
| `make guidelines-html` | Converte `guidelines/*.md` em `docs/guidelines/*.html` |
| `make new-subject AREA=... NAME=...` | Cria um subject (seção 2) |
| `make check-subjects` | Audita symlinks, `subject.tex` e colunas do HTML |
| `make clean` | Remove artefatos de build + `docs/guidelines/` |
| `make distclean` | Remove `docs/` inteiro |
| `make docker-build` | Reconstrói a imagem Docker (único alvo executado no host) |

> No master, `make html` e `make pdf` são equivalentes: ambos executam
> `make -C problems/<area>/<subject> all` para cada subject.

### Como o Docker entra

- **Tudo roda no container.** No host, todos os alvos apenas reexecutam o make
  dentro do container `cm42-knowledge-base-builder` (via `CM42_IN_DOCKER=1`).
- A imagem é construída automaticamente na primeira execução; `make docker-build`
  força a reconstrução.
- O container roda com `--user $(id -u):$(id -g)` — os arquivos gerados ficam
  do seu usuário (sem `chown`) — e com `HOME=/tmp` (sem cache do TeX no repo).
- Variáveis do `new-subject` (`AREA`, `NAME`) são repassadas ao container.
- O host só precisa do Docker; TeX, Pandoc, Python e dvisvgm existem apenas
  na imagem.

---

## Dicas e Problemas Comuns

### Não copie um subject à mão

`cp -r problems/logic/cm42_00 problems/logic/cm42_04` desfaz os symlinks e
recria os três arquivos compartilhados como cópias. **Use sempre
`make new-subject`**, que já mantém os links.

### Editei `includes.tex` de um subject e nada mudou

`includes.tex` é um symlink para `problems/.template/includes.tex`. O
arquivo real está no template — abra-o por lá (via editor, o conteúdo é o
mesmo; salvar em qualquer subject altera o template). Se por acaso o
arquivo virou uma cópia (não é mais symlink), `make check-subjects` acusa:
siga o aviso para restaurar o link.

### `make check-subjects` aponta algo

```bash
make check-subjects
```

Verifica: `subject.tex` presente, symlinks apontando para
`problems/.template/`, e colunas/tipos que quebram o HTML
(`\newcolumntype`/coluna `C` em `sections/`).

### Tabelas não renderizam no HTML

Não use `\newcolumntype`. O Pandoc não entende colunas customizadas.
Prefira o helper `\tabela{...}{...}`; use apenas `l`, `c`, `r`, `p{...}`.

### Código C não aparece destacado

Use `\begin{lstlisting}[style=cstyle]`. O estilo `cstyle` está definido
em `problems/.template/includes.tex`.

### Diagramas TikZ não aparecem

O `preprocess-tex.py` converte `tikzpicture` e `circuitikz` para SVG.
Se falhar, um aviso aparecerá no terminal. Evite `[symbols]` do circuitikz.

### Permissão dos arquivos gerados

Não é preciso `chown`: o container roda com `--user $(id -u):$(id -g)` desde o
início. Se algo ficou root por engano (rodando `docker run` à mão), corrija
com:

```bash
docker run --rm -v "$(pwd)":/data alpine chown -R $(id -u):$(id -g) /data/docs
```

### Imagem Docker desatualizada / build falhando

Reconstrua a imagem: `make docker-build`. Na primeira execução de qualquer
`make` a imagem é construída automaticamente.

### Nome do subject

O nome da pasta em `problems/<area>/` define o nome do output em
`docs/subjects/`. Use nomes consistentes (ex: `cm42_04`).