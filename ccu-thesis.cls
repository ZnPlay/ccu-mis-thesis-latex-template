\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ccu-thesis}[2026/09/24 CCU thesis]
\LoadClass[12pt,a4paper,twoside,openany,leqno]{book}
\RequirePackage{iftex}
\RequireXeTeX
\RequirePackage{etoolbox}
\input{thesis-config.tex}
\RequirePackage{fontspec,xeCJK}
\xeCJKsetup{PunctStyle=plain}
% Fail on missing prescribed fonts; never silently substitute another Kai font.
\IfFontExistsTF{\ThesisLatinFont}{}{\ClassError{ccu-thesis}{Times New Roman not found}{Install the licensed font before compiling.}}
\setmainfont{\ThesisLatinFont}
\setsansfont{\ThesisLatinFont}
\ifdefempty{\ThesisCJKFontFile}{
  \IfFontExistsTF{\ThesisCJKFont}{}{\ClassError{ccu-thesis}{Required DFKai-SB font not found}{Install licensed DFKai-SB or set ThesisCJKFontFile.}}
  \setCJKmainfont[AutoFakeBold=2,AutoFakeSlant=.2]{\ThesisCJKFont}
  \setCJKsansfont[AutoFakeBold=2,AutoFakeSlant=.2]{\ThesisCJKFont}
}{
  \setCJKmainfont[AutoFakeBold=2,AutoFakeSlant=.2]{\ThesisCJKFontFile}
  \setCJKsansfont[AutoFakeBold=2,AutoFakeSlant=.2]{\ThesisCJKFontFile}
}
\RequirePackage[margin=20mm,headheight=0pt,headsep=0pt,footskip=10mm]{geometry}
\RequirePackage{fix-cm}
\RequirePackage[leqno]{amsmath}
\RequirePackage{amssymb,graphicx,xcolor}
\RequirePackage{titlesec,tocloft,caption,zhnumber,pdfpages,eso-pic,tikz}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}
\RequirePackage{bookmark}
% Calibrate a 12 bp body line to the repeated baselines on format.pdf p. 17.
\newlength{\ccubodyline}
\setlength{\ccubodyline}{23.4bp}
\RequirePackage{ccu-bibliography}
\renewcommand{\normalsize}{\fontsize{12bp}{\ccubodyline}\selectfont}
\renewcommand{\small}{\fontsize{10bp}{15bp}\selectfont}
\AtBeginDocument{\normalsize}
\setlength{\parindent}{24bp}
\setlength{\parskip}{0pt}
\setlength{\emergencystretch}{1em}
\raggedbottom
\pagestyle{empty}
\newif\ifccuwatermark
\newif\ifccufooter
\ccufootertrue
\ccuwatermarkfalse
% The footer in the examples uses PMingLiU. The body fonts stay mandatory.
\IfFileExists{fonts/mingliu.ttc}{%
  \newfontfamily\ccufoliofont[FontIndex=1,Path=fonts/]{mingliu.ttc}%
}{\IfFileExists{/Applications/Microsoft Word.app/Contents/Resources/DFonts/mingliu.ttc}{%
  \newfontfamily\ccufoliofont[FontIndex=1,Path={/Applications/Microsoft Word.app/Contents/Resources/DFonts/}]{mingliu.ttc}%
}{%
  \IfFontExistsTF{PMingLiU}{\newfontfamily\ccufoliofont{PMingLiU}}{%
    \ClassWarningNoLine{ccu-thesis}{PMingLiU not found. Using Times New Roman for page numbers}%
    \newcommand{\ccufoliofont}{\normalfont}%
  }%
}}
% Word's footer setting is not a baseline. Match pp. 9 and 10--18 separately.
\newcommand{\ccufoliobaseline}{11.23mm}
\AddToShipoutPictureFG{
  \ifccufooter
    \AtPageLowerLeft{\raisebox{\ccufoliobaseline}[0pt][0pt]{%
      \makebox[\paperwidth]{\ccufoliofont\fontsize{9.96bp}{12bp}\selectfont\thepage}}}
  \fi
}
\AddToShipoutPictureBG{
  \ifccuwatermark
    \AtPageCenter{\makebox[0pt]{\raisebox{-.5\height}{%
      \tikz\node[inner sep=0pt,outer sep=0pt,opacity=\ThesisWatermarkOpacity]
        {\includegraphics[width=\ThesisWatermarkWidth]{\ThesisWatermarkFile}};}}}
  \fi
}
\def\ThesisUniversity{國立中正大學}
\ifdefstring{\ThesisProgram}{im}{\def\ThesisInstitute{資訊管理研究所}}{
  \ifdefstring{\ThesisProgram}{him}{\def\ThesisInstitute{醫療資訊管理研究所}}{
    \ClassError{ccu-thesis}{Unknown ThesisProgram}{Use im or him.}
  }
}
\ifdefstring{\ThesisMode}{proposal}{
  \def\ThesisDocumentName{\ThesisDegree 論文提案書}
}{
  \ifdefstring{\ThesisMode}{thesis}{\def\ThesisDocumentName{\ThesisDegree 論文}}{
    \ClassError{ccu-thesis}{Unknown ThesisMode}{Use thesis or proposal.}}
}
\newcommand{\ccuchapterlabel}{第\zhnumber{\arabic{chapter}}章}
\titleformat{\chapter}[block]
  {\centering\bfseries\fontsize{18bp}{27bp}\selectfont}
  {\ccuchapterlabel、}{0pt}{}
\newlength{\ccuchapterafter}
\setlength{\ccuchapterafter}{\dimexpr\ccubodyline*\ThesisChapterAfterLines\relax}
% Remove book's extra top skip so the chapter heading starts at the text block.
\titlespacing{\chapter}{0pt}{-\topskip}{\ccuchapterafter}
\assignpagestyle{\chapter}{empty}
\titleformat{\section}[block]
  {\bfseries\fontsize{14bp}{21bp}\selectfont}{\thesection}{.5em}{}
\titlespacing{\section}{0pt}{2\ccubodyline}{\ccubodyline}
\titleformat{\subsection}[block]
  {\bfseries\fontsize{12bp}{18bp}\selectfont}{\thesubsection}{.5em}{}
\titlespacing{\subsection}{0pt}{2\ccubodyline}{\ccubodyline}
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}
\RequirePackage{indentfirst}
\renewcommand{\contentsname}{目錄}
\renewcommand{\listfigurename}{圖目錄}
\renewcommand{\listtablename}{表目錄}
\renewcommand{\figurename}{圖}
\renewcommand{\tablename}{表}
\renewcommand{\bibname}{參考文獻}
\renewcommand{\cftchapfont}{\normalfont}
\renewcommand{\cftchappagefont}{\normalfont}
\renewcommand{\cftchappresnum}{}
\renewcommand{\cftchapaftersnum}{}
\setlength{\cftchapnumwidth}{4.5em}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
% Consecutive chapter entries on p. 13 are 32.04 bp apart.
\setlength{\cftbeforechapskip}{\dimexpr32.04bp-\ccubodyline\relax}
\setlength{\cftsecindent}{1em}
\setlength{\cftsubsecindent}{2em}
\setlength{\cftsecnumwidth}{2.5em}
\setlength{\cftsubsecnumwidth}{3.5em}
\renewcommand{\cftfigpresnum}{圖 }
\renewcommand{\cftfigaftersnum}{：}
\renewcommand{\cfttabpresnum}{表 }
\renewcommand{\cfttabaftersnum}{：}
\setlength{\cftfigindent}{0pt}
\setlength{\cfttabindent}{0pt}
\setlength{\cftfignumwidth}{4.5em}
\setlength{\cfttabnumwidth}{4.5em}
\setlength{\cftbeforefigskip}{0pt}
\setlength{\cftbeforetabskip}{0pt}
\makeatletter
\let\ccu@original@lchapter\l@chapter
\renewcommand{\l@chapter}[2]{%
  \begingroup
  \let\ccu@original@numberline\numberline
  \renewcommand{\numberline}[1]{\ccu@original@numberline{第\zhnumber{##1}章、}}%
  \ccu@original@lchapter{#1}{#2}%
  \endgroup
}
\newcommand{\ccucontents}{
  \chapter*{\contentsname}
  \addcontentsline{toc}{chapter}{\contentsname}
  \@starttoc{toc}
  \chapter*{\listfigurename}
  \addcontentsline{toc}{chapter}{\listfigurename}
  \@starttoc{lof}
  \chapter*{\listtablename}
  \addcontentsline{toc}{chapter}{\listtablename}
  \@starttoc{lot}
}
\makeatother
\DeclareCaptionFont{ccusize}{\fontsize{12bp}{18bp}\selectfont}
\captionsetup{font=ccusize,labelfont=bf,textfont=it,labelsep=newline,
  justification=raggedright,singlelinecheck=false,skip=6bp}
\numberwithin{equation}{chapter}
\newcommand{\ccunote}[1]{\par{\raggedright\fontsize{10bp}{15bp}\selectfont\itshape\noindent 註：#1\par}}
\newcommand{\ccusource}[1]{\par{\raggedright\fontsize{10bp}{15bp}\selectfont\noindent 參考文獻：#1\par}}
\newcommand{\ccueqref}[1]{\mbox{（\ref{#1}）}}
\newcommand{\ccumakecover}{
  \pagenumbering{roman}
  \renewcommand{\ccufoliobaseline}{16.43mm}
  \ccuwatermarkfalse
  \thispagestyle{empty}
  \begingroup
  \centering
  \vspace*{8mm}
  {\fontsize{36bp}{54bp}\selectfont\bfseries \ThesisUniversity\par}
  {\fontsize{\ThesisCoverOtherSize bp}{36bp}\selectfont
    \vspace{8.4bp}% Larger gap below the university name on p. 9.
    \ThesisInstitute\par
    \ThesisDocumentName\par
    \vspace{2\baselineskip}
    \ThesisTitleZh\par
    \ThesisTitleEn\par
    \vfill
    研究生：\ThesisAuthor\quad 撰\par
    指導教授：\ThesisAdvisor\quad \ThesisAdvisorTitle\par
    \vspace{3\baselineskip}
    中華民國 \ThesisROCYear\ 年 \ThesisMonth\ 月\par
  }
  \vspace*{16.2mm}
  \endgroup
  \clearpage
  \renewcommand{\ccufoliobaseline}{11.23mm}
}
\newcommand{\ccuapproval}{
  \ccuwatermarkfalse
  \ifdefempty{\ThesisApprovalPDF}{
    \chapter*{論文口試委員會審定書}
    \begin{center}\textbf{【佔位頁，非校方正式審定書】}\end{center}
    本頁僅供版型及頁序驗證。請使用學校提供的正式審定書，
    完成口試委員簽章後，將掃描 PDF 路徑填入基本資料設定檔。
    正式送印及繳交前必須替換本頁。
    \vspace{18mm}
    \begin{center}
      \fbox{\begin{minipage}[c][100mm][c]{.88\textwidth}
      \centering 正式審定書與委員簽章 PDF 預留區
      \end{minipage}}
    \end{center}
    \clearpage
  }{
    \includepdf[pages=-,pagecommand={\thispagestyle{empty}},fitpaper=false]{\ThesisApprovalPDF}
  }
}
\newcommand{\ccufrontmatter}{
  \ifdefstring{\ThesisMode}{thesis}{
    \ccuapproval
    \ccuwatermarktrue
    \chapter*{誌謝}\input{frontmatter/acknowledgements.tex}
    \chapter*{摘要}\input{frontmatter/abstract-zh.tex}
    \chapter*{Abstract}\input{frontmatter/abstract-en.tex}
  }{\ccuwatermarktrue}
  \begingroup
    \setlength{\ccuchapterafter}{0pt}% Lists start immediately under their titles.
    \ccucontents
    \clearpage
  \endgroup
  \pagenumbering{arabic}
}
% Reserve one level below the appendix group in both the TOC and bookmarks.
\makeatletter
\newcommand{\toclevel@ccuappendix}{1}
\newcommand{\l@ccuappendix}[2]{%
  \begingroup
    % An appendix is a chapter, even when drawn with the section style.
    \advance\c@tocdepth\@ne
    \setlength{\cftsecindent}{1em}%
    \l@section{#1}{#2}%
  \endgroup
}
\newcommand{\ccuappendixtoc}{%
  \setlength{\cftsecindent}{2em}%
  \setlength{\cftsubsecindent}{3em}%
}
\newcommand{\ccuappendices}{
  \appendix
  % The new parent consumes one level. Keep a negative (hidden) depth hidden.
  \ifnum\bookmark@depth>\m@ne
    \bookmarksetup{depth=\number\numexpr\bookmark@depth+1\relax}%
  \fi
  \renewcommand{\toclevel@section}{2}
  \renewcommand{\toclevel@subsection}{3}
  \renewcommand{\toclevel@subsubsection}{4}
  \renewcommand{\toclevel@paragraph}{5}
  \renewcommand{\toclevel@subparagraph}{6}
  \renewcommand{\ccuchapterlabel}{附錄 \Alph{chapter}}
  \renewcommand{\theequation}{\Alph{chapter}-\arabic{equation}}
}
\newcommand{\ccuappendix}[1]{
  \clearpage
  \refstepcounter{chapter}
  % Use the first appendix's counter anchor for the parent, and the heading
  % anchor for each child. Do not create a separate divider page.
  \ifnum\value{chapter}=1
    \addcontentsline{toc}{chapter}{附錄}%
    \addtocontents{toc}{\protect\ccuappendixtoc}%
  \fi
  \chapter*{附錄 \Alph{chapter}：#1}
  \addcontentsline{toc}{ccuappendix}{附錄 \Alph{chapter}：#1}
}
\makeatother
\newcommand{\ccubackcover}{
  \clearpage
  \ccuwatermarkfalse
  \ccufooterfalse
  \thispagestyle{empty}\null\clearpage
}
