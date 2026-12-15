# Modelo LaTeX de teses e dissertações da FEA-RP/USP (2026)

Modelo de trabalho acadêmico (tese, dissertação e trabalhos monográficos) da Faculdade de Economia, Administração e Contabilidade de Ribeirão Preto (FEA-RP/USP), em conformidade com a ABNT NBR 14724:2011 e as Diretrizes para Apresentação de Dissertações e Teses da USP.

Versão atualizada em 2026 a partir do modelo de [Matheus Albino](https://pt.overleaf.com/latex/templates/modelo-de-trabalho-academico-da-fea-rp-v-0-dot-2/ycwszmgsrfch), com base na estrutura de uma tese defendida no PPGCC/FEA-RP.

## Estrutura

```
.
├── tese.tex                 # Arquivo principal: dados do trabalho, pré-textuais, resumo, referências e apêndices
├── wart1.tex                # Texto do artigo/item 1 (capítulos)
├── references.bib           # Referências (BibTeX)
├── config/
│   ├── fearp.cls            # Classe do documento (baseada no abnTeX2)
│   ├── versocapa.tex        # Verso da capa (dirigentes da USP e da FEA-RP)
│   ├── fichacatalografica.tex
│   └── folhaaprovacao.tex   # Não é mais exigida (2026); mantida comentada em tese.tex
├── figuras/art1/            # Figuras do artigo/item 1
└── tabelas/art1/            # Tabelas do artigo/item 1 (.tex incluídos com \input)
```

Para mais de um artigo/item, criar `wart2.tex`, `figuras/art2/` e `tabelas/art2/` e descomentar `\input{wart2.tex}` em `tese.tex`.

## Como usar

1. Preencher em `tese.tex`: autor, título, orientador, coorientador, preâmbulo, título em inglês, palavras-chave, resumo e abstract.
2. Conferir em `config/versocapa.tex` os nomes dos dirigentes (reitor, diretor, chefe de departamento e coordenador do programa) e em `config/fichacatalografica.tex` o tipo de trabalho (Tese ou Dissertação) e a agência de fomento.
3. Escrever o texto em `wart1.tex`.
4. Compilar com pdfLaTeX + BibTeX (Overleaf ou `latexmk -pdf tese.tex`).

## Ajustes e recursos incluídos

- Citações autor-data em maiúsculas/minúsculas, `(Autor, ano)`, no lugar de `(AUTOR, ano)`, também em `\apud` e `\apudonline`.
- Folha de aprovação retirada dos elementos pré-textuais (não mais exigida em 2026).
- Verso da capa com os dirigentes da USP e da FEA-RP de dezembro de 2026 (conferir antes do depósito).
- Ambiente `hipotese` numerado (H1, H2, ...) com referência cruzada.
- Opção `blind` para versão sem identificação do autor e do orientador.
- Suporte ao caractere "nᵒ" (U+1D52), presente em títulos de normas exportados do Zotero.
- Exemplos de tabela com nota e fonte, figura, figura com painéis, equação e hipótese.

## Licença

LaTeX Project Public License (LPPL), versão 1.3 ou posterior, conforme `config/fearp.cls`.
