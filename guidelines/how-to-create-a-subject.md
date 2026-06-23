# Como Criar um Subject

Guia passo a passo para adicionar um novo subject à Base de Conhecimento.

---

## 1. Escolha a Área

Os subjects são organizados por área em `problems/<area>/`.
Áreas existentes: `logic/`, `mistakes/`.

Crie uma nova pasta se necessário (ex: `algebra/`, `probability/`).

## 2. Copie o Template

Use um subject existente como base:

```bash
cp -r problems/logic/cm42_03_01 problems/<area>/<novo_subject>
```

## 3. Edite `main.tex`

Campos obrigatórios:

- **Título** da reunião (ex: `Reunião #004`)
- **Data** do encontro
- **Infobox** com descrição do formato e tema
- **Lista de seções** no final (remova ou adicione `\input{sections/...}`)

## 4. Edite os Arquivos em `sections/`

Cada arquivo `.tex` em `sections/` é uma seção do conteúdo.
Você pode criar, renomear ou remover arquivos conforme necessário.

Ambientes LaTeX disponíveis:

| Ambiente | Para quê |
|----------|----------|
| `infobox` | Caixa azul para destaques |
| `alertbox` | Caixa vermelha para avisos |
| `citacao` | Bloco de citação com barra lateral |
| `lstlisting[style=cstyle]` | Bloco de código C |
| `tikzpicture` / `circuitikz` | Diagramas (convertidos para SVG no HTML) |
| `minipage` | Layout lado a lado |
| `tabular` + `booktabs` | Tabelas |

Veja a referência completa em `guidelines/subject-assets.md`.

## 5. Adicione Imagens em `resources/`

SVGs e logos vão em `resources/`.
Eles são copiados automaticamente para o output durante o build.

Use paths relativos ao `main.tex`:

```latex
\includesvg[width=0.45\textwidth]{resources/42SPcm_back.svg}
```

## 6. Faça o Build Local

Teste o subject individualmente antes do build global:

```bash
make -C problems/<area>/<novo_subject> all
```

Verifique:

- `docs/subjects/<novo_subject>/<novo_subject>.pdf` — confira o layout
- `docs/subjects/<novo_subject>/index.html` — confira se tabelas e diagramas renderizam

## 7. Build Global

```bash
make
```

O `docs/index.html` será atualizado automaticamente com o novo subject na
área correspondente.

---

## Dicas e Problemas Comuns

### Tabelas não renderizam no HTML

Não use `\newcolumntype`. O Pandoc não entende colunas customizadas.
Use apenas `l`, `c`, `r`, `p{...}`.

### Código C não aparece destacado

Use `\begin{lstlisting}[style=cstyle]`. O estilo `cstyle` está definido
em `includes.tex` com syntax highlighting para C.

### Diagramas TikZ não aparecem

O `preprocess-tex.py` converte `tikzpicture` e `circuitikz` para SVG.
Se falhar, um aviso aparecerá no terminal. Verifique:

- Pacotes incompatíveis no diagrama
- Opções não padrão (evite `[symbols]` do circuitikz)

### Nome do subject

O nome da pasta em `problems/<area>/` define o nome do output em
`docs/subjects/`. Use nomes consistentes (ex: `cm42_04`).
