%% Customizações do abnTeX2 (http://abnTeX2.googlecode.com) para a 
%% Faculdade de Economia, Administração e Contabilidade de Ribeirão 
%% Preto - Universidade de São Paulo. 
%%
%% Confira se as normas foram atualizadas em: https://www.bcrp.prefeiturarp.usp.br/serv5-norma.asp
%%
%%
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.3
%% of this license or (at your option) any later version.
%% The latest version of this license is in
%% http://www.latex-project.org/lppl.txt
%% and version 1.3 or later is part of all distributions of LaTeX
%% version 2005/12/01 or later.
%%
%% This work has the LPPL maintenance status `maintained'.
%%
%% The Current Maintainer of this work is Ricardo Theodoro, rtheodoro@usp.br
%%
%% Further information about abnTeX2 are available on http://abntex2.googlecode.com/

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{config/fearp}[2026/12/15 v. 0.1 Modelo da FEA-RP/USP baseado em abnTeX2]
\LoadClass[12pt,openright,oneside,a4paper,chapter=TITLE]{abntex2}
% ----------------------------------------------------------------------------%
%         PACOTES ESSENCIAIS                                                  %
% ----------------------------------------------------------------------------%
\usepackage{amsmath}
\RequirePackage{times}          % Usa Times Roman para texto
\RequirePackage[utf8]{inputenc} % Codificação e conversão automática
\RequirePackage[T1]{fontenc}    % Seleção de códigos de fonte.
\RequirePackage{subcaption}     % Pacote para definição dos subcaptions (ambientes de subfigures)
\RequirePackage{makeidx}        % Cria o índice
\RequirePackage{hyperref}       % Controla a formação do índice
\RequirePackage{indentfirst}    % Indenta o primeiro parágrafo do capítulo
\RequirePackage{graphicx}       % Inclusão de gráficos
\RequirePackage{lastpage}       % Usado pela ficha catalográfica
\RequirePackage{textcomp}
\RequirePackage{multirow}          
\RequirePackage{verbatim}
\RequirePackage{xstring}        % Manipulação de strings
\usepackage{color, soul}        % Cores e destaques
\usepackage[normalem]{ulem}
\useunder{\uline}{\ul}{}
\usepackage{longtable}
\usepackage{lscape}
\usepackage{tabularx}
\usepackage{tikz}
\usetikzlibrary{positioning,arrows.meta}
\usepackage{xltabular}
\renewcommand{\tableautorefname}{Tabela}
% ----------------------------------------------------------------------------%
%         Hifenização                                                         %
% ----------------------------------------------------------------------------%
\RequirePackage{hyphenat}       % Hifenização - NO LIMITE, SÓ DEIXA ESSE
\tolerance=9999 % allows as much whitespace as possible.
\emergencystretch=10pt % allows some extra whitespace per line.
\hyphenpenalty=10000 % disables hyphens completly.
\exhyphenpenalty=100 % allows using hyphens which were already present
% ----------------------------------------------------------------------------%
%         Ficha Catalográfica                                                 %
% ----------------------------------------------------------------------------%
\RequirePackage{pgffor}         % Para ficha catalográfica
\usepackage{pgfsys} %  https://github.com/ho-tex/transparent/issues/3. and https://tex.stackexchange.com/questions/575913/csvsimple-causing-page-with-trp1
\RequirePackage{xifthen}        % Condicionais
\RequirePackage{booktabs,array,tabularx,rotating} % ctable retirado: não usado e gerava aviso de transparência com o tikz
      \newcommand\@fearpTitulo{\fontsize{14pt}{1em}\selectfont\usefont{T1}{ptm}{m}{n}}
      \newcommand\@fearpAutorCapa{\fontsize{12pt}{1em}\selectfont\usefont{OT1}{ptm}{m}{n}}
      \newcommand\@fearpAutorFolhaRosto{\fontsize{12pt}{1em}\selectfont\usefont{T1}{ptm}{m}{n}}
      \newcommand\@fearpTituloFolhaRosto{\fontsize{14pt}{1em}\selectfont\usefont{T1}{ptm}{m}{n}}
      \newcommand\@fearpOrientador{\fontsize{12pt}{1em}\selectfont\usefont{T1}{ptm}{m}{n}}
     % \newcommand\@fearpCoorientador{\fontsize{12pt}{1em}\selectfont\usefont{T1}{ptm}{m}{n}}
      \newcommand\@fearpPreambulo{\fontsize{12pt}{1em}\selectfont\usefont{T1}{ptm}{m}{n}}
      \newcommand\@fearpLocalData{\fontsize{12pt}{1em}\selectfont\usefont{T1}{ptm}{m}{n}}
% ----------------------------------------------------------------------------%
%         TIPOGRAFIA                                                          %
% ----------------------------------------------------------------------------%
% Fontes do ambiente matemático
\AtBeginDocument{
\DeclareSymbolFont{numbers}{OT1}{ptm} {m}{n}
\SetSymbolFont{numbers}   {normal}{OT1}{ptm} {m}{n}
\SetSymbolFont{operators}   {normal}{OT1}{cmr} {m}{n}
\SetSymbolFont{letters}     {normal}{OML}{cmm} {m}{it}
\SetSymbolFont{symbols}     {normal}{OMS}{cmsy}{m}{n}
\SetSymbolFont{largesymbols}{normal}{OMX}{cmex}{m}{n}
\SetSymbolFont{operators}   {bold}  {OT1}{cmr} {bx}{n}
\SetSymbolFont{letters}     {bold}  {OML}{cmm} {b}{it}
\SetSymbolFont{symbols}     {bold}  {OMS}{cmsy}{b}{n}
\SetSymbolFont{largesymbols}{bold}  {OMX}{cmex}{m}{n}
\DeclareMathSymbol{0}\mathalpha{numbers}{"30}
\DeclareMathSymbol{1}\mathalpha{numbers}{"31}
\DeclareMathSymbol{2}\mathalpha{numbers}{"32}
\DeclareMathSymbol{3}\mathalpha{numbers}{"33}
\DeclareMathSymbol{4}\mathalpha{numbers}{"34}
\DeclareMathSymbol{5}\mathalpha{numbers}{"35}
\DeclareMathSymbol{6}\mathalpha{numbers}{"36}
\DeclareMathSymbol{7}\mathalpha{numbers}{"37}
\DeclareMathSymbol{8}\mathalpha{numbers}{"38}
\DeclareMathSymbol{9}\mathalpha{numbers}{"39}
\SetMathAlphabet{\mathbf}{normal}{OT1}{cmr}{bx}{n}
\SetMathAlphabet{\mathsf}{normal}{OT1}{cmss}{m}{n}
\SetMathAlphabet{\mathit}{normal}{OT1}{cmr}{m}{it}
\SetMathAlphabet{\mathtt}{normal}{OT1}{cmr}{m}{n}
\SetMathAlphabet{\mathbf}{bold}{OT1}{cmr}{bx}{n}
\SetMathAlphabet{\mathsf}{bold}{OT1}{cmss}{bx}{n}
\SetMathAlphabet{\mathit}{bold}{OT1}{cmr}{bx}{it}
\SetMathAlphabet{\mathtt}{bold}{OT1}{cmtt}{m}{n}
}
\renewcommand{\ABNTEXpartfont}{\scshape} % Partes
\renewcommand{\ABNTEXpartfontsize}{\Large}
\renewcommand{\ABNTEXchapterfont}{\bfseries} % Capítulos
\renewcommand{\ABNTEXchapterfontsize}{\normalsize}
\renewcommand{\ABNTEXsectionfont}{\bfseries\normalfont} % Seções
\renewcommand{\ABNTEXsectionfontsize}{\bfseries\normalsize} 
\renewcommand{\ABNTEXsubsectionfont}{\bfseries\itshape\selectfont} % Subseções
\renewcommand{\ABNTEXsubsectionfontsize}{\normalsize}
\renewcommand{\tocheadstart}{\ABNTEXchapterfont}
\setlength\afterchapskip{\baselineskip} % Dá espaço entre o título do capítulo e o texto             
\RequirePackage{amssymb}
\RequirePackage{relsize} 
  \checkandfixthelayout
\RequirePackage{afterpage}
\newcommand\blankpage{
    \null
    \thispagestyle{empty}
    \addtocounter{page}{-1}
    \newpage}
\RequirePackage{float,newfloat} % Ativa opções de posicionamento de gráficos e tabelas
\RequirePackage[margin=6pt,font=normal,labelfont=rm]{caption} % Ativa opções de legenda
    \captionsetup[figure]{labelfont=rm}
    \captionsetup[table]{format=plain}
     \captionsetup[quadro]{format=plain, labelsep=endash}
\makeatletter


% ----------------------------------------------------------------------------%
%         AMBIENTES FLUTUANTES                                                %
% ----------------------------------------------------------------------------%
\newcommand{\qref}[1]{\quadrorefname~\ref{#1}}      % Quadro X
\newcommand{\incluilistadequadros}{
  \gdef\@incluilistadequadros{true}
}
\newcommand{\listquadroname}{Lista de quadros}
\newcommand{\quadroname}{Quadro}
\newcommand{\quadrorefname}{Quadro}

\DeclareFloatingEnvironment[fileext=loq,placement={!htbp},name=Quadro]{quadro}
\newlistof{listofquadros}{loq}{\listquadroname}
\newlistentry{quadro}{loq}{0}
\renewcommand{\thequadro}{\thechapter.\@arabic\c@quadro}

\renewcommand{\cftquadroname}{\par\quadroname\space}
\renewcommand*{\cftquadroaftersnum}{\hfill\textendash\hfill}
\newcommand{\inserelistadequadros}
{
  \@ifundefined{@incluilistadequadros}{}{
    \pdfbookmark[0]{\listquadroname}{loq}
    \listofquadros*
    \cleardoublepage
  }
}
 \inserelistadequadros 
  \counterwithout{quadro}{chapter}

% ver https://tex.stackexchange.com/questions/572654/how-might-the-longtable-environment-have-to-be-modified-to-create-a-longquadro-e
\newenvironment{longquadro}
 {%
  \let\c@table\c@quadro\let\thetable\thequadro
  \def\fnum@table{\quadroname{ }\thequadro}%
  % \xpatchcmd{\NRorg@LT@c@ption}{{lot}{table}}{{loq}{quadro}}{}{}%
  % \xpatchcmd{\NRorg@LT@c@ption}{{lot}{table}}{{loq}{quadro}}{}{}%
  \renewcommand{\theHtable}{quadro\thechapter.\arabic{quadro}}%
  \longtable
 }
 {\endlongtable}

% ----------------------------------------------------------------------------%
%         COMANDOS DE IDENTIFICAÇÃO                                           %
% ----------------------------------------------------------------------------%
% Comando para identificação de nome e sobrenome do autor
\renewcommand\autor[2][Nome para Referência]{
\expandarg
    \StrCount{#2}{\space}[\nbmatch]%
    \StrCut[\nbmatch]{#2}{\space}\strfirstautor\strsecondautor
    \global\def\@authname{\strfirstautor}
    \global\def\@authsurn{\strsecondautor}
    \def\ABNTautordata{\@authname~\@authsurn}
    \renewcommand{\imprimirautor}{\@authname~\@authsurn}
    \def\ABNTautorreferencia{#1}
    \def\ABNTautordatabib{\@authsurn, \@authname}
    \def\ABNTautorsobrenome{\@authsurn}
    \global\def\@author{\@authname~\@authsurn}
}
% Tipo de trabalho
\renewcommand{\tipotrabalho}[1]{\MakeUppercase{\strsecondautor}, \strfirstautor. \emph{\imprimirtitulo}. \imprimirdata. \pageref{LastPage}f. #1 -- \imprimirfaculdade, \imprimiruniversidade, \imprimirlocal, \imprimirdata.}
% Tipo de trabalho (inglês)
\providecommand{\imprimirengtitle}{}
\newcommand{\engtitle}[1]{
\renewcommand{\imprimirengtitle}{#1}}
\newcommand{\engtype}[1]{\MakeUppercase{\strsecondautor}, \strfirstautor. \imprimirengtitle. \imprimirdata. \pageref{LastPage}f. #1 -- School of Economics, Business Administration and Accounting at Ribeirão~Preto, University of São Paulo, \imprimirlocal, \imprimirdata.}
% Classificação JEL
\newcommand{\jel}[1]{\textbf{JEL:} #1}
% Comando para identificação de nome e sobrenome do orientador 
\renewcommand{\orientadorname}{Orientador}
\renewcommand{\coorientadorname}{Coorientador}
\renewcommand{\orientador}[3][\orientadorname]{
\expandarg
    \StrCount{#3}{\space}[\nbmatch]%
    \StrCut[\nbmatch]{#3}{\space}\strfirstorientador\strsecondorientador
    \renewcommand{\imprimirorientadorRotulo}{#1}
    \addto\captionsenglish{
        \renewcommand{\imprimirorientadorRotulo}{\orientadorname}
    }
    \addto\captionsenglish{
        \renewcommand{\imprimirorientadorRotulo}{\orientadorname}
    }
    \newcommand{\titulacaoorientador}{#2}
    \def\ABNTorientadordatabib{\strsecondorientador, \strfirstorientador}
    \renewcommand{\imprimirorientador}{\strfirstorientador~\strsecondorientador}
}
% Comando para identificação de nome e sobrenome do co-orientador
\renewcommand{\coorientador}[3][\coorientadorname]{
    \StrCount{#3}{\space}[\nbmatch]%
    \StrCut[\nbmatch]{#3}{\space}\strfirstcoorientador\strsecondcoorientador
    \renewcommand{\imprimircoorientadorRotulo}{#1}
    \addto\captionsenglish{
        \renewcommand{\imprimircoorientadorRotulo}{\coorientadorname}
    }

    \newcommand{\titulacaocoorientador}{#2}
    \def\ABNTcoorientadordatabib{\strsecondcoorientador, \strfirstcoorientador}
    \renewcommand{\imprimircoorientador}{\strfirstcoorientador~\strsecondcoorientador}
}
% Comando de informação de universidade
\providecommand{\imprimiruniversidade}{}
\newcommand{\universidade}[1]{\renewcommand{\imprimiruniversidade}{#1}}
% Comando de informação de departamento
\providecommand{\imprimirdepartamento}{}
\newcommand{\departamento}[1]{\renewcommand{\imprimirdepartamento}{#1}}
% Comando de informação de faculdade
\providecommand{\imprimirfaculdade}{}
\newcommand{\faculdade}[1]{\renewcommand{\imprimirfaculdade}{#1}}
% Comando de informação de programa
\providecommand{\imprimirprograma}{}
\newcommand{\programa}[1]{\renewcommand{\imprimirprograma}{#1}}
% Dados Institucionais
\providecommand{\imprimirreitor}{}
\newcommand{\reitor}[1]{\renewcommand{\imprimirreitor}{#1}}
\providecommand{\imprimirdiretor}{}
\newcommand{\diretor}[1]{\renewcommand{\imprimirdiretor}{#1}}
\providecommand{\imprimirchefe}{}
\newcommand{\chefe}[1]{\renewcommand{\imprimirchefe}{#1}}
% Palavras-chave para a ficha catalográfica
\providecommand{\imprimirchaves}{}
\newcommand{\palavraschave}[4]{\renewcommand{\imprimirchaves}{\hspace{0.6cm} 1. #1. \hspace{0.05cm} 2. 
#2. \hspace{0.05cm} 3. #3. \hspace{0.05cm} 4. #4}}
\providecommand{\printkeywords}{}
\newcommand{\keywords}[4]{\renewcommand{\printkeywords}{\hspace{0.6cm} 1. #1. \hspace{0.05cm} 2.
#2. \hspace{0.05cm} 3. #3. \hspace{0.05cm} 4. #4}}
% ----------------------------------------------------------------------------%
%         ESPAÇAMENTO                                                         %
% ----------------------------------------------------------------------------%
%Compilar o índice
\makeindex
%Estilo de Rodapés e Cabeçalhos
     \makepagestyle{meuestilo}
     %Cabeçalhos
     \makeevenhead{meuestilo} % Pagina par
     {}
     {}
     {\footnotesize \thepage}
     \makeoddhead{meuestilo} % Pagina ímpar ou com oneside
     {}
     {}
     {\footnotesize \thepage}
    
     \makeevenfoot{meuestilo} % Rodapés
     {}
     {}
     {}
     \makeoddfoot{meuestilo} % Pagina ímpar ou com oneside
     {}
     {}
     {}
     \makeheadrule{meuestilo}{0pt}{0pt}
% Opção Default
\DeclareOption{default}{
% Formato da Capa - option default
        \renewcommand{\imprimircapa}{
        \begin{capa}
        \begin{center}
                {\MakeUppercase{\imprimiruniversidade} \\ \MakeUppercase{\imprimirfaculdade} \\ 
                \MakeUppercase{\imprimirdepartamento}\\ \MakeUppercase{\imprimirprograma}} \\[3.5cm]
                {\MakeUppercase{\imprimirautor}} \\[3.0cm]
                {\textbf{\imprimirtitulo}} \\[3.0cm]
                \vspace{50pt}
                \hspace{.45\textwidth} 
            \begin{minipage}{.52\textwidth}
                \fontefolharosto
                \par
                \setlength{\parskip}{16pt}
                \par
                {\raggedright\imprimirorientadorRotulo: \titulacaoorientador\ \nohyphens{\imprimirorientador}\par}
                
                {\raggedright\imprimircoorientadorRotulo: \titulacaocoorientador\ \nohyphens{\imprimircoorientador}\par}
                \setlength{\parskip}{5.5pt}
                \par
                \par
            \end{minipage}
                \vfill
                {\normalsize \MakeUppercase{\imprimirlocal}} \\
                {\normalsize \imprimirdata}
        \end{center}
        \end{capa}
        }
% Formato da Folha de Rosto - option default
\newpage
% Fonte dos orientadores na capa e do bloco da folha de rosto (natureza do
% trabalho e orientadores).
% 10 pt permite que nomes longos de orientadores caibam em uma linha;
% para voltar ao tamanho do texto, usar \normalsize.
\newcommand{\fontefolharosto}{\fontsize{10pt}{12pt}\selectfont}
\renewcommand{\folhaderostocontent}{
        \begin{center}
                {\MakeUppercase{\imprimirautor}} \\[7.5cm]
                {\textbf{\imprimirtitulo}} \\ [4cm]
                \hspace{.45\textwidth} 
            \begin{minipage}{.52\textwidth}
                \fontefolharosto
                \par
                \imprimirpreambulo\setlength{\parskip}{16pt}
                \par
                {\raggedright\imprimirorientadorRotulo: \titulacaoorientador\ \nohyphens{\imprimirorientador}\par}
                \par
                {\raggedright\imprimircoorientadorRotulo: \titulacaocoorientador\ \nohyphens{\imprimircoorientador}\par}
                \setlength{\parskip}{5.5pt}
                \par
                \par
            \end{minipage}
                \vfill
                {\normalsize \MakeUppercase{\imprimirlocal}} \\
                {\normalsize \imprimirdata}
        \end{center}
                }
}
\ExecuteOptions{default}

% -------------------------------------
%   FORMATO: TRADICIONAL OU ARTIGOS
% -------------------------------------
% Opção "artigos": introdução geral, artigos (tese1.tex, tese2.tex, ...) com
% título, resumo e referências próprios, e conclusão geral.
% Sem a opção: formato tradicional (um único trabalho, tese1.tex).
\newif\ifformatoartigos
\DeclareOption{artigos}{\formatoartigostrue}

% -------------------------------------
%   CURSOS PREDEFINIDOS
% -------------------------------------

\DeclareOption{ppgcc}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Contabilidade}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade de Ribeirão~Preto}
\renewcommand{\imprimirprograma}{Programa de Pós-graduação em Controladoria e Contabilidade}
}


\DeclareOption{rad}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Administração}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade de Ribeirão~Preto}
\renewcommand{\imprimirprograma}{\makebox[\widthof{XXXXXXXXXX}][c]{}}
}

\DeclareOption{rec}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Economia}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade de Ribeirão~Preto}
\renewcommand{\imprimirprograma}{\makebox[\widthof{XXXXXXXXXX}][c]{}}
}

\DeclareOption{rcc}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Contabilidade}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade de Ribeirão~Preto}
\renewcommand{\imprimirprograma}{\makebox[\widthof{XXXXXXXXXX}][c]{}}
}

\DeclareOption{eac}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Contabilidade e Atuária}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade}
\renewcommand{\imprimirprograma}{\makebox[\widthof{XXXXXXXXXX}][c]{}}
}

\DeclareOption{eae}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Economia}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade}
\renewcommand{\imprimirprograma}{\makebox[\widthof{XXXXXXXXXX}][c]{}}
}

\DeclareOption{ead}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Administração}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade}
\renewcommand{\imprimirprograma}{\makebox[\widthof{XXXXXXXXXX}][c]{}}
}

\DeclareOption{ppgao}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Administração}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade de Ribeirão~Preto}
\renewcommand{\imprimirprograma}{Programa de Pós-graduação em Administração de Organizações}
}

\DeclareOption{ppge}{
\renewcommand{\imprimiruniversidade}{Universidade de São Paulo}
\renewcommand{\imprimirdepartamento}{Departamento de Economia}
\renewcommand{\imprimirfaculdade}{Faculdade de Economia, Administração e Contabilidade de Ribeirão~Preto}
\renewcommand{\imprimirprograma}{Programa de Pós-graduação em Economia -- Área: Economia Aplicada}
}

% -------------------------------------
%   Contador de  hipóteses
% -------------------------------------

\newcounter{hipotese}
\renewcommand{\thehipotese}{H\arabic{hipotese}}
\newenvironment{hipotese}[2]{%
  \refstepcounter{hipotese}\label{#1}%
  \par\medskip\noindent\textbf{\thehipotese~--~#2.}~\itshape}%
  {\par\medskip}

% -------------------------------------
%   BLIND
% -------------------------------------

\DeclareOption{blind}{
\renewcommand{\imprimirautor}{\makebox[\widthof{XXXXXXXXXX}][c]{}}
\renewcommand{\imprimirorientador}{\makebox[\widthof{XXXXXXXXXX}][c]{}}
        \renewcommand{\imprimircapa}{
        \begin{capa}
        \begin{center}
                {\normalsize \MakeUppercase{\imprimiruniversidade} \\ \MakeUppercase{\imprimirfaculdade} \\ \MakeUppercase{\imprimirdepartamento}\\ \MakeUppercase{\imprimirprograma}} \\ [3.5cm]
                {\normalsize \makebox[\widthof{XXXXXXXXXX}][c]{}} \\[3.0cm]
                {\textbf{\imprimirtitulo}} \\[3.0cm]
                \vspace{50pt}
                \hspace{.45\textwidth} 
            \begin{minipage}{.52\textwidth}
                \par
                \setlength{\parskip}{16pt}
                \par
                \makebox[\widthof{XXXXXXXXXX}][c]{}
                \setlength{\parskip}{5.5pt}
                \par
                \par
            \end{minipage}
                \vfill
                {\normalsize \MakeUppercase{\imprimirlocal}} \\
                {\normalsize \imprimirdata}
        \end{center}
        \end{capa}
        }
% Formato da Folha de Rosto
\newpage
\renewcommand{\folhaderostocontent}{
        \begin{center}
                {\normalsize \makebox[\widthof{XXXXXXXXXX}][c]{}} \\[7.5cm]
                {\textbf{\imprimirtitulo}} \\ [4cm]
                \hspace{.45\textwidth} 
            \begin{minipage}{.52\textwidth}
                \fontefolharosto
                \par
                \imprimirpreambulo\setlength{\parskip}{16pt}
                \par
                {\makebox[\widthof{XXXXXXXXXX}][c]{}}
                \setlength{\parskip}{5.5pt}
                \par
                \par
            \end{minipage}
                \vfill
                {\normalsize \MakeUppercase{\imprimirlocal}} \\
                {\normalsize \imprimirdata}
        \end{center}
                }
\renewcommand{\tipotrabalho}[1]{\makebox[\widthof{XXXXXXXXXX}][c]{}}
\renewcommand{\engtype}[1]{\makebox[\widthof{XXXXXXXXXX}][c]{}}
\renewcommand{\jel}{\phantom}
\renewenvironment{agradecimentos}{\comment}{\endcomment}
\renewenvironment{dedicatoria}{\comment}{\endcomment}
\renewenvironment{epigrafe}{\comment}{\endcomment}
\renewenvironment{folhadeaprovacao}{\comment}{\endcomment}
\renewenvironment{fichacatalografica}{\comment}{\endcomment}}
\DeclareOption*{
  \PassOptionsToClass{\CurrentOption}{abntex2}
}
\ProcessOptions\relax

% ============================================================================%
%         AJUSTES DO MODELO 2026                                              %
% ============================================================================%
\RequirePackage{xcolor}
\RequirePackage{lipsum} % Texto de preenchimento (tese2.tex)
% "nᵒ" (U+1D52) nos títulos das normas exportados do Zotero
\DeclareUnicodeCharacter{1D52}{\textsuperscript{o}}
% ----------------------------------------------------------------------------%
%         INFORMAÇÕES DO PDF                                                  %
% ----------------------------------------------------------------------------%
\hypersetup{
  pdfproducer    = {\LaTeX},
  pdfcreator     = {pdflatex},
  colorlinks     = true,
  linkcolor      = black,            % Cor de links internos
  citecolor      = black,            % Cor dos links para a bibliografia
  filecolor      = black,            % Cor dos links
  urlcolor       = blue,
  bookmarksdepth = 4}
% Título e assunto do PDF: definidos em main.tex, por isso no início do documento
\AtBeginDocument{\hypersetup{
  pdftitle       = {\imprimirtitulo},
  pdfsubject     = {\imprimirpreambulo}}}

% ----------------------------------------------------------------------------%
%         BIBLIOGRAFIA/CITAÇÕES                                               %
% ----------------------------------------------------------------------------
% ABNT
\RequirePackage[bibjustif, abnt-full-initials=yes, abnt-repeated-title-omit=yes, alf]{abntex2cite}
% Usa a forma autor-data com maiúsculas/minúsculas no \cite: (Autor, ano),
% em vez da forma implícita padrão do abntex2cite: (AUTOR, ano).
\AtBeginDocument{%
  \DeclareRobustCommand{\cite}[2][]{%
    \leavevmode
    \let\@citeprevious\@empty%
    \@cite{%
      \@for\@citekey:=#2\do{%
        \edef\@citekey{\expandafter\@firstofone\@citekey\@empty}%
        \expandafter\let\expandafter\@citename\csname b@\@citekey++EXPL\endcsname%
        \expandafter\let\expandafter\@citeyear\csname b@\@citekey++YEAR\endcsname%
        \ifx\@citeprevious\@empty\else
          \ifx\@citename\@citeprevious
            \ABCIcitecommadefault
          \else
            \ABCIcitecolondefault
          \fi
        \fi
        \if@filesw\immediate\write\@auxout{\string\citation{\@citekey}}\fi%
        \@ifundefined{b@\@citekey++EXPL}{%
          {\bfseries??}%
          \G@refundefinedtrue
          \@latex@warning{Citation `\@citekey' on page \thepage\space undefined}%
        }{%
          \ifx\@citename\@citeprevious
            {\yearstyle\@citeyear\@}\@%
          \else
            {\authorstyle\@citename\@{}}, {\yearstyle\@citeyear\@}%
          \fi
          \let\@citeprevious\@citename%
        }%
        \ifthenelse{\boolean{ABNTbackref}}{\Hy@backout{#2}}{}%
      }%
    }{#1}%
  }%
  % \apud e \apudonline com maiúsculas/minúsculas: (Autor, ano apud Autor, ano)
  \renewcommand{\apud}[3][]{(\citeauthoronline{#2}, \citeyear{#2} \apudname\ %
    \citeauthoronline{#3}, \citeyear{#3}%
    \ifthenelse{\equal{#1}{\empty}}{}{, #1})}%
  \renewcommand{\apudonline}[3][]{\citeauthoronline{#2} (\citeyear{#2} \apudname\ %
    \citeauthoronline{#3}, \citeyear{#3}%
    \ifthenelse{\equal{#1}{\empty}}{}{, #1})}%
}
% Qualquer coisa adicionar: abnt-emphasize=it
% ----------------------------------------------------------------------------%
%         COMANDOS PARA OS DOIS FORMATOS                                      %
% ----------------------------------------------------------------------------%
% Nos arquivos tese1.tex e tese2.tex, usar \capitulo, \secao e \subsecao no
% lugar de \chapter, \section e \subsection: no formato tradicional viram
% capítulos; no de artigos, seções dentro do capítulo de cada artigo.
\ifformatoartigos
  \newcommand{\capitulo}{\section}
  \newcommand{\secao}{\subsection}
  \newcommand{\subsecao}{\subsubsection}
\else
  \newcommand{\capitulo}{\chapter}
  \newcommand{\secao}{\section}
  \newcommand{\subsecao}{\subsection}
\fi
% Título e resumo de cada artigo (só aparecem no formato de artigos).
% Uso: \artigo[Título curto para as listas]{Título}{Resumo}{Palavras-chave}
% Cada artigo recomeça a numeração de figuras, tabelas, quadros e hipóteses,
% e as listas de ilustrações, tabelas e quadros ficam separadas por artigo.
\newcommand{\artigo}[4][]{%
  \ifformatoartigos
    \chapter{#2}%
    \setcounter{hipotese}{0}%
    \ifthenelse{\equal{#1}{}}{\@marcarlistas{#2}}{\@marcarlistas{#1}}%
    \section*{Resumo}%
    {\SingleSpacing #3\par\vspace{\onelineskip}\noindent\textbf{Palavras-chave}: #4\par}%
  \fi}
% Separação das listas por artigo: zera os contadores e guarda o título,
% que só é escrito na lista quando aparece a primeira figura, tabela ou
% quadro do artigo (artigo sem tabelas não aparece na lista de tabelas).
\newcommand{\@marcarlistas}[1]{%
  \setcounter{figure}{0}\setcounter{table}{0}\setcounter{quadro}{0}%
  \gdef\@tituloparalistas{#1}%
  \global\let\@pendente@lof\@empty
  \global\let\@pendente@lot\@empty
  \global\let\@pendente@loq\@empty}
\newcommand{\@titulonalista}[1]{%
  \par\addvspace{\onelineskip}\noindent\textbf{#1}\par\nopagebreak\vspace{0.3\onelineskip}}
\ifformatoartigos
  \let\@pendente@lof\relax \let\@pendente@lot\relax \let\@pendente@loq\relax
  \let\@addcontentslineorig\addcontentsline
  \def\addcontentsline#1#2#3{%
    \expandafter\ifx\csname @pendente@#1\endcsname\@empty
      \global\expandafter\let\csname @pendente@#1\endcsname\relax
      \addtocontents{#1}{\protect\@titulonalista{\@tituloparalistas}}%
    \fi
    \@addcontentslineorig{#1}{#2}{#3}}
  % Números únicos para os links internos (Figura 1 existe em cada artigo)
  \AtBeginDocument{%
    \renewcommand{\theHfigure}{\thechapter.\arabic{figure}}%
    \renewcommand{\theHtable}{\thechapter.\arabic{table}}%
    \renewcommand{\theHquadro}{\thechapter.\arabic{quadro}}%
    \providecommand{\theHhipotese}{}%
    \renewcommand{\theHhipotese}{\thechapter.\arabic{hipotese}}}
  % Apêndices: grupo próprio nas listas
  \let\@apendicesenvorig\apendicesenv
  \def\apendicesenv{\@apendicesenvorig\@marcarlistas{\apendicesname}}
\fi
% Referências de cada parte incluída com \include (formato de artigos).
% Cada parte gera seu próprio .aux; \referencias grava um arquivo <nome>-ref.aux
% com as citações das partes indicadas, que o BibTeX processa separadamente
% (o latexmk faz isso automaticamente).
% Uso: \referencias{tese1}                  -> seção Referências do artigo
%      \referencias[capitulo]{a,b}           -> capítulo Referências com as
%                                               citações das partes a e b
\newwrite\@refaux
\def\@primeiraparte#1,#2\@nil{#1}
% Obra citada em mais de uma parte: define a citação uma vez só
\ifformatoartigos
  \let\@newl@belorig\@newl@bel
  \def\@newl@bel#1#2#3{%
    \def\@tipo{#1}\def\@tipob{b}%
    \ifx\@tipo\@tipob\@ifundefined{b@#2}{\@newl@belorig{#1}{#2}{#3}}{}%
    \else\@newl@belorig{#1}{#2}{#3}\fi}
\fi
\newcommand{\referencias}[2][secao]{%
  \ifformatoartigos
  \edef\@refnome{\@primeiraparte#2,\@nil-ref}%
  \if@filesw
    \immediate\openout\@refaux=\@refnome.aux
    \immediate\write\@refaux{\relax}%
    \immediate\write\@refaux{\string\bibstyle{abntex2-alf}}%
    % Mesmas opções ABNT do abntex2cite (ex.: abnt-full-initials=yes)
    \@for\@opcao:=\citeoptionlist\do{%
      \immediate\write\@refaux{\string\citation{\@opcao}}}%
    \immediate\write\@refaux{\string\bibdata{abntex2-options,references}}%
    \@for\@parte:=#2\do{%
      \immediate\write\@refaux{\string\@input{\@parte.aux}}}%
    \immediate\closeout\@refaux
  \fi
  \begingroup
  \ifthenelse{\equal{#1}{capitulo}}{}{%
    \renewcommand{\bibsection}{%
      \section*{\bibname}%
      \phantomsection
      \addcontentsline{toc}{section}{\bibname}}}%
  \SingleSpacing
  % Obra listada em mais de uma parte: âncora do link só na primeira lista
  \let\@anchorstartorig\hyper@anchorstart
  \def\hyper@anchorstart##1{\@ifundefined{@ancora@##1}%
    {\global\@namedef{@ancora@##1}{}\@anchorstartorig{##1}}%
    {\@anchorstartorig{##1.\@refnome}}}%
  \@input@{\@refnome.bbl}%
  \endgroup
  \fi}

\endinput