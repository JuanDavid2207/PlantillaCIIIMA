%============================================================
% Clase CIIIMA 
%===========================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ciiima}[23/10/2025, v1.1 - Estilo APA]

\RequirePackage[utf8]{inputenc}
\RequirePackage[english]{babel}

\RequirePackage{float}
\RequirePackage{calc}
\AtEndOfClass{\RequirePackage{microtype}}
\newif\if@reqslineno
\DeclareOption{lineno}{\@reqslinenotrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions*
\LoadClass{article}
\RequirePackage{times}      
\RequirePackage{mathptmx}   
\RequirePackage{lineno}     
\if@reqslineno\linenumbers\fi
\RequirePackage{ifpdf}
\RequirePackage{amsmath,amsfonts,amssymb}
\RequirePackage{graphicx,xcolor}
\RequirePackage{booktabs}
\RequirePackage{authblk}
\RequirePackage[left=3cm,right=3cm,top=2.25cm,bottom=2.25cm,headheight=12pt,letterpaper]{geometry}
\RequirePackage[labelfont={bf,sf},labelsep=period,justification=raggedright]{caption}

%-----------------------------
% Natbib para APA
\RequirePackage{natbib}
\bibliographystyle{apalike}
%\renewcommand{\@biblabel}[1]{\bfseries\color{color1}\textsuperscript{[#1]}}
\RequirePackage{url}   
\RequirePackage[
colorlinks=true, 
linkcolor=black,  
citecolor=blue, 
urlcolor=black,  
filecolor=black 
]{hyperref}

%-----------------------------
% headers and footers
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\pagestyle{fancy}
\lhead{}%
\chead{}%
\rhead{}%
\lfoot{}%
\cfoot{}%
\rfoot{\small\sffamily\bfseries\thepage}%
\renewcommand{\headrulewidth}{0pt}%
\renewcommand{\footrulewidth}{0pt}%

%-----------------------------
% Sections formatting
\RequirePackage[explicit]{titlesec}
\titleformat{\section}{\color{color1}\large\sffamily\bfseries}{\thesection}{0.5em}{\MakeUppercase{#1}}[]
\titleformat{name=\section,numberless}{\color{color1}\large\sffamily\bfseries}{}{0em}{\MakeUppercase{#1}}[]
\titleformat{\subsection}{\sffamily\bfseries}{\thesubsection}{0.5em}{#1}[]
\titleformat{\subsubsection}{\sffamily\small\bfseries\itshape}{\thesubsubsection}{0.5em}{#1}[]
\titleformat{\paragraph}[runin]{\sffamily\small\bfseries}{}{0em}{#1}
\titlespacing*{\section}{0pc}{3ex \@plus4pt \@minus3pt}{5pt}
\titlespacing*{\subsection}{0pc}{2.5ex \@plus3pt \@minus2pt}{0pt}
\titlespacing*{\subsubsection}{0pc}{2ex \@plus2.5pt \@minus1.5pt}{0pt}
\titlespacing*{\paragraph}{0pc}{1.5ex \@plus2pt \@minus1pt}{10pt}

%-----------------------------
% table of contents
\usepackage{titletoc}
\contentsmargin{0cm}
\titlecontents{section}[\tocsep]{\addvspace{4pt}\small\bfseries\sffamily}{\contentslabel[\thecontentslabel]{\tocsep}}{}{\hfill\thecontentspage}[]
\titlecontents{subsection}[\tocsep]{\addvspace{2pt}\small\sffamily}{\contentslabel[\thecontentslabel]{\tocsep}}{}{\ \titlerule*[.5pc]{.}\ \thecontentspage}[]
\titlecontents*{subsubsection}[\tocsep]{\footnotesize\sffamily}{}{}{}[\ \textbullet\ ]  

%-----------------------------
\RequirePackage{enumitem}

%-----------------------------
% Article meta data
\newcommand{\keywords}[1]{\def\@keywords{#1}}
\newcommand{\corrauthor}[1]{\def\@corrauthor{#1}}

\def\xabstract{abstract}
\long\def\abstract#1\end#2{\def\two{#2}\ifx\two\xabstract 
	\long\gdef\theabstract{\ignorespaces#1}
	\def\go{\end{abstract}}\else
\typeout{^^J^^J PLEASE DO NOT USE ANY \string\begin\space \string\end^^J
	COMMANDS WITHIN ABSTRACT^^J^^J}#1\end{#2}
	\gdef\theabstract{\vskip12pt BADLY FORMED ABSTRACT: PLEASE DO
NOT USE {\tt\string\begin...\string\end} COMMANDS WITHIN
THE ABSTRACT\vskip12pt}\let\go\relax\fi
\go}

%-----------------------------
% Custom title page
\renewcommand{\@maketitle}{%
	\vskip-36pt%
	{\raggedright\sffamily\bfseries\fontsize{20}{25}\selectfont \@title\par}%
	\vskip10pt
	{\raggedright\sffamily\fontsize{12}{16}\selectfont  \@author\par}
	\vskip8pt
	{\raggedright\sffamily\small\textit{*Corresponding Author:} \@corrauthor\par}
	\vskip18pt%
	{\noindent
		{\parbox{\dimexpr\linewidth-2\fboxsep\relax}{\color{color1}\large\sffamily\textbf{ABSTRACT}}}
	}%
	\vskip10pt\nolinenumbers
	{\noindent
		\colorbox{color2}{%
			\parbox{\dimexpr\linewidth-2\fboxsep\relax}{%
				\sffamily\small\itshape\vskip1ex\if@reqslineno\internallinenumbers\fi\theabstract
			}%
		}%
		\vskip18pt%
		\noindent
		\parbox{\dimexpr\linewidth-2\fboxsep\relax}{%
			\if@reqslineno\internallinenumbers\fi%
			{\color{color1}\keywordname\hspace*{1em}} \@keywords%
		}%
	}%
	\vskip25pt%
	\thispagestyle{fancy} % <- esto asegura que la primera página use fancy
}



%-----------------------------
% layout
\setlength{\columnsep}{0.55cm} 
\setlength{\fboxrule}{0.75pt} 

\definecolor{color1}{RGB}{2, 83, 146} 
\definecolor{color2}{RGB}{255,255,255} 
\newcommand{\keywordname}{Keywords:} 

\renewcommand\Authfont{\fontsize{12}{14}\usefont{OT1}{phv}{b}{n}}
\renewcommand\Affilfont{\fontsize{10}{12}\usefont{OT1}{phv}{b}{n}}

\newlength{\tocsep} 
\setlength\tocsep{1.5pc} 
\setcounter{tocdepth}{3} 

\usepackage{lipsum}

%-----------------------------
% bibliography
\let\oldbibliography\thebibliography
\renewcommand{\thebibliography}[1]{%
\addcontentsline{toc}{section}{\hspace*{-\tocsep}\refname}%
\oldbibliography{#1}%
\setlength\itemsep{0pt}%
}

%-----------------------------
% Verbatim smaller
\RequirePackage{etoolbox}
\AtBeginEnvironment{verbatim}{\footnotesize} 
