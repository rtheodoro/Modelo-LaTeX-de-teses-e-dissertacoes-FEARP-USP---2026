# Modelo LaTeX de teses e dissertações da FEA-RP/USP (2026)

Modelo de trabalho acadêmico (tese, dissertação e trabalhos monográficos) da Faculdade de Economia, Administração e Contabilidade de Ribeirão Preto (FEA-RP/USP), em conformidade com a ABNT NBR 14724:2011 e as Diretrizes para Apresentação de Dissertações e Teses da USP.

Versão atualizada em 12/2026 a partir do modelo de [Matheus Albino](https://pt.overleaf.com/latex/templates/modelo-de-trabalho-academico-da-fea-rp-v-0-dot-2/ycwszmgsrfch), com base na estrutura de uma tese defendida no PPGCC/FEA-RP.

Confira atualizações das normas em [Biblioteca Central USP-RP](https://www.bcrp.prefeiturarp.usp.br/serv5-norma.asp)

## Formatos

A FEA-RP aceita dois formatos, escolhidos pela opção da classe na primeira linha de `main.tex`:

```latex
\documentclass[ppgcc, artigos]{config/fearp} % Formato de artigos
\documentclass[ppgcc]{config/fearp}          % Formato tradicional
```

| | Tradicional | Artigos |
|---|---|---|
| Resumo, abstract e sumário | Gerais (`main.tex`) | Gerais, contemplando todos os artigos (`main.tex`) |
| Introdução geral | — | `introducao_geral.tex`, com referências próprias |
| Listas de ilustrações, tabelas e quadros | Únicas | Separadas por artigo, com numeração própria |
| Corpo | `tese1.tex` (capítulos) | `tese1.tex`, `tese2.tex`, ...: cada artigo é um capítulo com título, resumo, introdução, referencial, hipóteses, metodologia, resultados, conclusão e referências |
| Conclusão geral | — | `conclusao_geral.tex` |
| Referências finais | Todas as citações | Introdução geral + conclusão geral |

### Níveis de título

Em `tese1.tex` e `tese2.tex`, usar `\capitulo`, `\secao` e `\subsecao` no lugar de `\chapter`, `\section` e `\subsection`. Esses comandos, definidos em `config/fearp.cls`, mudam de nível conforme o formato:

| Comando em `teseN.tex` | Formato tradicional | Formato de artigos |
|---|---|---|
| `\artigo{...}` | (ignorado) | `\chapter` (título do artigo) |
| `\capitulo` | `\chapter` (1 INTRODUÇÃO) | `\section` (2.1 Introdução) |
| `\secao` | `\section` | `\subsection` |
| `\subsecao` | `\subsection` | `\subsubsection` |

No formato de artigos, cada artigo já é um capítulo, criado por `\artigo`; por isso os títulos internos descem um nível. Assim, o mesmo `tese1.tex` serve aos dois formatos sem edição. Usar `\chapter` ou `\section` diretamente nesses arquivos deixa a hierarquia certa em um formato e errada no outro.

As versões sem número e sem entrada no sumário também funcionam: `\capitulo*`, `\secao*` e `\subsecao*`. Um título sem número dentro de uma seção deve usar o comando do nível abaixo dela (dentro de `\secao{...}`, usar `\subsecao*{...}`).

`introducao_geral.tex` e `conclusao_geral.tex` só entram no formato de artigos e usam `\chapter` diretamente.

O título e o resumo do artigo (`\artigo{...}{...}{...}`) e suas referências (`\referencias{tese1}`) só aparecem no formato de artigos.

No formato de artigos, cada parte é incluída com `\include` e gera um arquivo `<parte>-ref.aux`, que o BibTeX processa separadamente. O latexmk (usado pelo Overleaf) faz isso automaticamente; compilando à mão, rodar `bibtex` em cada `*-ref.aux`.

No formato de artigos, cada artigo recomeça a numeração de figuras, tabelas, quadros e hipóteses (Figura 1, Tabela 1, H1 em cada artigo), e as listas de ilustrações, tabelas e quadros são separadas por artigo, sob o título curto dado em `\artigo[Título curto]{Título}{Resumo}{Palavras-chave}`. Um artigo sem tabelas não aparece na lista de tabelas. Figuras e tabelas dos apêndices formam um grupo próprio. A lista de siglas é escrita à mão em `config/listas.tex`, com um exemplo separado por artigo.

Rótulos (`\label`) levam o prefixo da parte (`t1:`, `t2:`) para não se repetirem entre artigos.

## Estrutura

```
.
├── main.tex                 # Formato, dados do trabalho, pré-textuais, resumo e abstract gerais, partes do texto e apêndices
├── introducao_geral.tex     # Introdução geral (formato de artigos)
├── tese1.tex                # Trabalho (tradicional) ou primeiro artigo, com exemplos de citação, tabela, quadro, figura, equação e hipótese
├── tese2.tex                # Segundo artigo (texto de preenchimento)
├── conclusao_geral.tex      # Conclusão geral (formato de artigos)
├── references.bib           # Referências (BibTeX)
├── config/
│   ├── fearp.cls            # Classe (abnTeX2): pacotes, citações, dados do PDF e comandos dos dois formatos
│   ├── listas.tex           # Listas de ilustrações, tabelas, quadros e siglas e sumário
│   ├── versocapa.tex        # Verso da capa (dirigentes da USP e da FEA-RP)
│   ├── fichacatalografica.tex
│   └── folhaaprovacao.tex   # Não é mais exigida (2026); mantida comentada em main.tex
├── figuras/tese1/, figuras/tese2/
└── tabelas/tese1/, tabelas/tese2/
```

Para um terceiro artigo, criar `tese3.tex`, `figuras/tese3/` e `tabelas/tese3/` e acrescentar `\include{tese3}` em `main.tex`.

## Como usar

1. Escolher o formato na primeira linha de `main.tex`.
2. Preencher em `main.tex`: autor, título, orientador, coorientador, preâmbulo, título em inglês, palavras-chave, resumo e abstract.
3. Conferir em `config/versocapa.tex` os nomes dos dirigentes (reitor, diretor, chefe de departamento e coordenador do programa) e em `config/fichacatalografica.tex` o tipo de trabalho (Tese ou Dissertação) e a agência de fomento.
4. Escrever o texto em `tese1.tex` (e, no formato de artigos, nos demais arquivos).
5. Compilar `main.tex` com pdfLaTeX + BibTeX (Overleaf ou `latexmk -pdf main.tex`).

## Regras do departamento e Diretrizes da USP

O modelo segue as [Diretrizes para apresentação de dissertações e teses da USP: parte I (ABNT)](https://livrosabertos.abcd.usp.br/portaldelivrosUSP/de/catalog/view/1353/1233/7374) (5. ed., versão de julho de 2026), exceto nos pontos em que o departamento tem regras próprias. Os pontos abaixo são intencionais e não devem ser "corrigidos" para as Diretrizes:

| Ponto | Diretrizes da USP | Modelo (regra do departamento) |
|---|---|---|
| Folha de aprovação | Obrigatória | Não incluída (`config/folhaaprovacao.tex` comentado em `main.tex`) |
| Orientadores na capa | Não constam entre os elementos da capa | Constam na capa |
| Fonte da natureza do trabalho e dos orientadores (capa e folha de rosto) | Tamanho 12; tamanho menor só para citações longas, notas, paginação, ficha, legendas e fontes | 10 pt, para que nomes longos caibam em uma linha (`\fontefolharosto` em `config/fearp.cls`) |
| Título na capa e na folha de rosto | Em negrito | Sem negrito |
| Agradecimento à CAPES | Nos agradecimentos | No verso da folha de rosto (`config/fichacatalografica.tex`) |
| Palavras-chave no resumo | Separadas e terminadas por ponto | Numeradas, como na ficha catalográfica |
| Formato de artigos | Não tratado | Regra do programa (ver [Formatos](#formatos)) |

As Diretrizes não definem o tipo de letra, apenas os tamanhos (12 para o texto; 10 ou 11 para os elementos menores). O modelo usa Times.

A ficha catalográfica gerada pelo modelo é provisória: a versão final é elaborada pela biblioteca da unidade.

## Ajustes e recursos incluídos

- Citações autor-data em maiúsculas/minúsculas, `(Autor, ano)`, no lugar de `(AUTOR, ano)`, também em `\apud` e `\apudonline`.
- Folha de aprovação retirada dos elementos pré-textuais (não mais exigida em 2026).
- Verso da capa com os dirigentes da USP e da FEA-RP de dezembro de 2026 (conferir antes do depósito).
- Ambiente `hipotese` numerado (H1, H2, ...) com referência cruzada.
- Opção `blind` para versão sem identificação do autor e do orientador.
- Suporte ao caractere "nᵒ" (U+1D52), presente em títulos de normas exportados do Zotero.
- Seleção entre formato tradicional e formato de artigos, com referências por artigo.
- Exemplos de citações (indireta, com autor no texto, com página, apud e direta longa), nota de rodapé, lista, tabela com nota e fonte, quadro, figura, figura com painéis, equação e hipóteses.

## Licença

LaTeX Project Public License (LPPL), versão 1.3 ou posterior, conforme `config/fearp.cls`.

## Autor
Ricardo Theodoro

E-mail: rtheodoro@usp.br

LinkedIn: [https://www.linkedin.com/in/rtheodoro/](https://www.linkedin.com/in/rtheodoro/)

Twitter: [https://x.com/rxtheodoro](https://x.com/rxtheodoro)

Github: [https://github.com/rtheodoro](https://github.com/rtheodoro)