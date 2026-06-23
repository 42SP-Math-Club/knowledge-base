# Como Adicionar Estilos

Guia para entender e modificar a estilização dos subjects (PDF e HTML).

---

## Onde o CSS é Definido

O CSS tem **duas origens**:

### 1. `Makefile` (target `style`) — CSS base

O target `style` no Makefile raiz gera `docs/style.css`.
Contém variáveis CSS e regras para:

- Tema claro/escuro (`:root` / `:root.dark-mode`)
- Layout (`body`, `.hero`, `.grid`, `.card`)
- Tabelas (`table`, `th`, `td`)
- Código (`pre`, `code`)
- Blocos customizados (`.infobox`, `.alertbox`, `.citacao`)
- Tópicos recolhíveis (`.topic`, `.topic-title`, `.topic-cards`)

Para adicionar uma regra CSS global:

1. Edite o target `style` no `Makefile`
2. Adicione uma linha no formato:
   ```makefile
   '    .minha-classe { propriedade: valor; }' \
   ```
3. Rode `make style` para regenerar `docs/style.css`

### 2. `tools/html-extra.lua` — CSS injetado no HTML de cada subject

O filtro Lua do Pandoc injeta um bloco `<style>` no `<head>` de cada
página HTML de subject. Contém as cores Monokai para syntax highlighting
no modo escuro.

Para adicionar estilos específicos de subject:

1. Edite `tools/html-extra.lua`
2. Adicione regras dentro do bloco `<style>` na função `Pandoc()`
3. Rode `make html` para recompilar todos os subjects

---

## Como Funciona o Tema Claro/Escuro

O tema é controlado por:

- **Variáveis CSS** (`--bg`, `--text`, `--surface`) definidas em `:root`
- **Classe `.dark-mode`** no `<html>` que sobrescreve as variáveis
- **`localStorage`** para persistir a preferência
- **Botão de toggle** inserido pelo `html-extra.lua`

```css
:root {
  --bg: #ffffff;
  --text: #1e293b;
}
:root.dark-mode {
  --bg: #0f1117;
  --text: #e2e8f0;
}
```

Para adicionar uma nova cor ao tema, adicione a variável em ambos os blocos
e use `var(--minha-cor)` nas regras.

---

## Mapeamento LaTeX → HTML

| LaTeX | HTML (classe) | CSS |
|-------|---------------|-----|
| `\begin{infobox}` | `<div class="infobox">` | `.infobox` |
| `\begin{alertbox}` | `<div class="alertbox">` | `.alertbox` |
| `\begin{citacao}` | `<div class="citacao">` | `.citacao` |
| `minipage` | `<div class="minipage-wrapper">` | `.minipage-wrapper` |
| `lstlisting` | `<pre><code>` | `pre`, `code` |
| `tabular` | `<table>` | `table`, `th`, `td` |
| `\includegraphics` | `<img>` | `img` |

O filtro `html-extra.lua` também adiciona a classe `minipage-wrapper`
a qualquer `<div class="minipage">`.

---

## Como Adicionar um Novo Ambiente Customizado

Exemplo: adicionar um bloco `defbox` (caixa verde para definições).

### 1. Em `includes.tex` (todos os subjects)

```latex
\newtcolorbox{defbox}[1][]{enhanced,breakable,
  colback=green!5,
  colframe=green!50!black,
  boxrule=1pt,
  arc=4pt,
  left=10pt,right=10pt,top=6pt,bottom=6pt,#1}
```

### 2. Em `docs/style.css` (via Makefile)

```makefile
'.defbox { background: rgba(16, 185, 129, 0.1); border: 1px solid #10B981; border-left: 5px solid #10B981; padding: 1rem; margin: 1.5rem 0; border-radius: 4px; }' \
```

### 3. Rode `make style && make html`

---

## Paleta de Cores

| Variável CSS | Claro (padrão) | Escuro |
|-------------|----------------|--------|
| `--bg` | `#ffffff` | `#0f1117` |
| `--surface` | `#f1f5f9` | `#1a1d27` |
| `--text` | `#1e293b` | `#e2e8f0` |
| `--muted` | `#64748b` | `#94a3b8` |
| `--accent` | `#1F3A8A` | `#1F3A8A` |
| `--accent-light` | `#2563eb` | `#3b82f6` |
| `--code-bg` | `#f8fafc` | `#13161f` |
| `--code-border` | `#e2e8f0` | `#2d3142` |
| `--code-text` | `#1e293b` | `#e2e8f0` |
