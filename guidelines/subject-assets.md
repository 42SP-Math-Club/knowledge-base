# Assets de um Subject

Referência dos ambientes e comandos LaTeX disponíveis para escrever
um subject na Base de Conhecimento.

> **Onde vivem os estilos:** todos os ambientes/comandos abaixo são
> definidos nos arquivos canônicos que ficam em `problems/.template/`
> (`includes.tex` e `resourcers.tex`). Cada subject referencia esses
> arquivos via symlink — quando este guia diz *"definido em
> `includes.tex:NN`"*, o caminho real é `problems/.template/includes.tex`.
> Para mudar o visual global, edite o template (não um subject).

---

## `subject.tex` — configuração do subject

Arquivo obrigatório em todo subject. Define o que aparece na capa e no
cabeçalho de todas as páginas:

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

- `\reuniaoPrefixo` + `\reuniaoNumero` → título da capa e cabeçalho
  (`Reunião #004`).
- `\reuniaoData` → data exibida na capa.
- `\reuniaoFicha` → linhas da infobox do cover (`\textbf{Chave:} valor\\`).

**Definido em:** `subject.tex` no próprio subject (o único arquivo que
varia de um subject para outro, junto com `sections/`).

---

## `\capa`

Renderiza a capa inteira (logo, título, data) a partir de `subject.tex`.
Já vem invocado no `main.tex`:

```latex
\capa

\begin{infobox}
  \reuniaoFicha
\end{infobox}

\newpage
```

**Definido em:** `includes.tex:73` (via `problems/.template/`).
**Uso:** não é preciso editar — a capa acompanha `subject.tex`.

---

## `\tabela{cols}{linhas}`

Tabela com o visual padrão (centralizada, `booktabs`, espaçamento
confortável) — encapsula o padrão `center` + `\arraystretch` + `tabular`.

```latex
\tabela{lll}{
  \toprule
  \textbf{Col A} & \textbf{Col B} & \textbf{Col C} \\
  \midrule
  dado & dado & dado \\
  \bottomrule
}
```

**Definido em:** `includes.tex:91` (via `problems/.template/`).
**Importante para HTML:** use apenas `l`, `c`, `r`, `p{...}` — colunas
`C` (`\newcolumntype`) funcionam no PDF mas **não** no HTML.

---

## `infobox`

Caixa azul para definições, notas, destaques.

```latex
\begin{infobox}
  \textbf{Título opcional.} Texto aqui...
\end{infobox}
```

**Visual:** Borda `azul42`, fundo `azulclaro`, cantos arredondados.
**Definido em:** `includes.tex:113`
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
**Definido em:** `includes.tex:126`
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
**Definido em:** `includes.tex:117`
**Usado para:** citações, epígrafes, trechos de referência.

---

## `\logoClube`

Insere o logo do clube na capa.

```latex
\logoClube
```

**Visual:** SVG do logo centralizado, 45% da largura do texto.
**Definido em:** `resourcers.tex:10` (via `problems/.template/`)
**Usado para:** capa do subject (já incluso no `\capa`).

---

## `\AtivarFundoClube`

Ativa a marca d'água do logo em todas as páginas.

```latex
\AtivarFundoClube
```

**Visual:** Logo centralizado com 6% de opacidade.
**Definido em:** `includes.tex:59`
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
**Definido em:** `includes.tex:136`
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

**Definido em:** `includes.tex:34-37`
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
**Definido em:** `includes.tex:101-106`
**Usado para:** estruturação do conteúdo.

---

## `tabular` + `booktabs` (alternativa ao `\tabela`)

Tabelas com linhas horizontais elegantes.

```latex
\begin{tabular}{@{}lcr@{}}
  \toprule
  Cabeçalho & Cabeçalho & Cabeçalho \\
  \midrule
  dado & dado & dado \\
  \bottomrule
\end{tabular}
```

**Disponível em:** `booktabs` (carregado em `includes.tex:20`).
**Usado para:** tabelas de notação, operadores, comparações — ou prefera
o helper `\tabela` que já centraliza a tabela.
**Importante para HTML:** O Pandoc não entende `\newcolumntype`. Use
apenas `l`, `c`, `r`, `p{...}` como tipos de coluna. O tipo customizado
`C` (definido em `includes.tex:133`) funciona no PDF mas **não** no HTML.

---

## `tikzpicture`

Diagramas vetoriais.

```latex
\begin{tikzpicture}
  \draw[thick] (0,0) circle (1cm);
  \filldraw (0,0) circle (2pt);
\end{tikzpicture}
```

**Disponível em:** `tikz` + `arrows.meta` (carregado em `includes.tex:24-26`).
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

**Disponível em:** `circuitikz` (carregado em `includes.tex:25`).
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

**Disponível em:** `amsmath`, `amssymb` (carregado em `includes.tex:18`).
**Usado para:** toda notação matemática.
**Nota:** No HTML, renderizado via MathJax.