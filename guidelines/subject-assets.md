# Assets de um Subject

Referência dos ambientes e comandos LaTeX disponíveis para escrever
um subject na Base de Conhecimento.

---

## `infobox`

Caixa azul para definições, notas, destaques.

```latex
\begin{infobox}
  \textbf{Título opcional.} Texto aqui...
\end{infobox}
```

**Visual:** Borda `azul42`, fundo `azulclaro`, cantos arredondados.
**Definido em:** `includes.tex:77`
**Usado para:** definições, info do tema no cover, enunciados de questões.

---

## `alertbox`

Caixa vermelha para avisos críticos.

```latex
\begin{alertbox}
  \textbf{Cuidado.} Texto do aviso...
\end{alertbox}
```

**Visual:** Borda `red!75!black`, fundo `red!5`, cantos arredondados.
**Definido em:** `includes.tex:91`
**Usado para:** alertas conceituais, diferenças importantes (ex: função
matemática vs. função em C).

---

## `citacao`

Bloco de citação com barra lateral cinza.

```latex
\begin{citacao}
  Texto da citação...
\end{citacao}
```

**Visual:** Barra lateral cinza (`black!40`) à esquerda (3pt), sem bordas
nas demais laterais, cantos retos.
**Definido em:** `includes.tex:81`
**Usado para:** citações, epígrafes, trechos de referência.

---

## `\logoClube`

Insere o logo do clube na capa.

```latex
\logoClube
```

**Visual:** SVG do logo centralizado, 45% da largura do texto.
**Definido em:** `resourcers.tex:5`
**Usado para:** capa do subject (já incluso no `main.tex`).

---

## `\AtivarFundoClube`

Ativa a marca d'água do logo em todas as páginas.

```latex
\AtivarFundoClube
```

**Visual:** Logo centralizado com 6% de opacidade.
**Definido em:** `includes.tex:52`
**Usado para:** opcional — estilizar o fundo das páginas.

---

## `lstlisting[style=cstyle]`

Bloco de código C com syntax highlighting.

```latex
\begin{lstlisting}[style=cstyle, caption=Título opcional]
int main(void)
{
    return (0);
}
\end{lstlisting}
```

**Visual:** Fundo `azulclaro!30`, keywords em `azul42` negrito, strings em
`verdeclaro`, comentários em `cinza` itálico, numeração à esquerda.
**Definido em:** `includes.tex:101`
**Usado para:** exemplos de código, implementações de referência.

---

## `minipage`

Layout lado a lado.

```latex
\begin{minipage}[t]{0.48\textwidth}
  Conteúdo da esquerda...
\end{minipage}
\hfill
\begin{minipage}[t]{0.48\textwidth}
  Conteúdo da direita...
\end{minipage}
```

**Visual:** Dois blocos dispostos horizontalmente.
**Disponível em:** LaTeX nativo (não requer pacotes extras).
**Usado para:** comparar implementações, diagramas lado a lado, código vs.
saída.

---

## Paleta de Cores

Cores institucionais do Clube de Matemática @ 42 SP.

| Comando | Cor | HTML |
|---------|------|------|
| `azul42` | Azul escuro | `#1F3A8A` |
| `azulclaro` | Azul claro | `#E8EEF9` |
| `cinza` | Cinza médio | `#555555` |
| `verdeclaro` | Verde claro | `#10B981` |

**Definido em:** `includes.tex:27-30`
**Usado para:** customizar tabelas, textos, títulos, ou qualquer elemento
que aceite cor.

---

## Seções (`\section`, `\subsection`)

Títulos formatados no estilo 42.

```latex
\section{Título Principal}
\subsection{Título Secundário}
```

**Visual:** Fonte `azul42`, negrito, com linha horizontal abaixo.
`\section` usa `\Large`, `\subsection` usa `\large`.
**Definido em:** `includes.tex:65-70`
**Usado para:** estruturação do conteúdo.

---

## `tabular` + `booktabs`

Tabelas com linhas horizontais elegantes.

```latex
\begin{tabular}{@{}lcr@{}}
  \toprule
  Cabeçalho & Cabeçalho & Cabeçalho \\
  \midrule
  dado & dado & dado \\
  dado & dado & dado \\
  \bottomrule
\end{tabular}
```

**Disponível em:** `booktabs` (carregado em `includes.tex:14`).
**Usado para:** tabelas de notação, operadores, comparações.
**Importante para HTML:** O Pandoc não entende `\newcolumntype`. Use
apenas `l`, `c`, `r`, `p{...}` como tipos de coluna. O tipo customizado
`C` (definido em `includes.tex`) funciona no PDF mas **não** no HTML.

---

## `tikzpicture`

Diagramas vetoriais.

```latex
\begin{tikzpicture}
  \draw[thick] (0,0) circle (1cm);
  \filldraw (0,0) circle (2pt);
\end{tikzpicture}
```

**Disponível em:** `tikz` + `arrows.meta` (carregado em `includes.tex:18-19`).
**Usado para:** diagramas de conjuntos, funções, grafos.
**Nota:** No HTML, diagramas TikZ são convertidos automaticamente para SVG
pelo `preprocess-tex.py`.

---

## `circuitikz`

Diagramas de circuitos elétricos/eletrônicos e portas lógicas.

```latex
\begin{circuitikz}
  \draw (0,0) to[R] (2,0);
\end{circuitikz}
```

**Disponível em:** `circuitikz` (carregado em `includes.tex`).
**Usado para:** circuitos, portas lógicas, diagramas elétricos.
**Nota:** No HTML, diagramas circuitikz são convertidos automaticamente
para SVG pelo `preprocess-tex.py`. Evite a opção `[symbols]` — não
disponível no TeXLive do Debian bookworm.

---

## Math (`$...$`, `$$...$$`)

Notação matemática inline e display.

```latex
$f : S \rightarrow T$     % inline

$$f(x) = x^2$$            % display
```

**Disponível em:** `amsmath`, `amssymb` (carregado em `includes.tex:12`).
**Usado para:** toda notação matemática.
**Nota:** No HTML, renderizado via MathJax.
