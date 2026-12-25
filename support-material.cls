% ==========================================================
%  support-material.cls — 本科教学改革研究项目《支撑材料》排版样式类（通用模板）
%  版本：v1.0（2026-12-26）
%  开发者：tsingke · tsingke@sdnu.edu.cn
%  编译：xelatex main.tex（运行 2—3 次；或 latexmk -xelatex main.tex）
%
%  最简用法：
%    \documentclass{support-material}
%    \input{metadata}            % 项目信息（\supportsetup{...}），只改这一个文件
%    \begin{document}
%    \makecover
%    \setcounter{page}{2}
%    \tableofcontents
%    \suppsection{一、主持人资格与教学荣誉}{01}{第 一 部 分}{主持人资格与教学荣誉}{本部分共 10 项支撑材料（1-1 — 1-10）}
%    \supportitem{1-1}{条目标题}{figures/1-1.jpg}{题注}{对应申请书位置}
%    \backcover
%    \end{document}
%
%  版式要点：页眉页脚黑色文字 + 黑色细线；页码居中；亮蓝主色 #2B8CFF；
%            封面亮蓝→白纵向渐变 + 校徽 + 申请书式信息栏；分部标题页；
%            证书无衬底/背景色；图件统一边距铺满；封底白→亮蓝渐变。
% ==========================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{support-material}[2026/12/26 v1.0 Teaching-reform supporting-materials class]

\LoadClass[a4paper,11pt]{ctexart}

% ---------- 依赖宏包 ----------
\RequirePackage[a4paper,left=1.48cm,right=1.48cm,top=2.15cm,bottom=1.15cm,
            headheight=12pt,headsep=12pt,footskip=20pt]{geometry}
\RequirePackage{fontspec}
\RequirePackage[table]{xcolor}
\RequirePackage{graphicx}
\RequirePackage{array,tabularx,booktabs}
\RequirePackage{tikz}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{lastpage}
\RequirePackage{caption}
\RequirePackage{enumitem}
\RequirePackage{etoolbox}
\RequirePackage{keyval}
\RequirePackage{hyperref}

% ==========================================================
%  一、配色（可在 \supportsetup 中用 primary / primary-dark 覆盖）
% ==========================================================
\definecolor{mainblue}{HTML}{2B8CFF}   % 亮蓝主色（编号标签、表头、强调）
\definecolor{bluedark}{HTML}{0B63D6}   % 亮蓝深色（小字强调）
\definecolor{ice}{HTML}{EAF3FF}        % 浅蓝衬底（隔行）
\definecolor{lineblue}{HTML}{C9D0DA}   % 表格描边、分隔线
\definecolor{hairline}{HTML}{C4CCD6}   % 图件细边
\definecolor{ink}{HTML}{161616}        % 正文黑
\definecolor{muted}{HTML}{7C848F}      % 次级文字
\definecolor{blackrule}{HTML}{111111}  % 页眉页脚文字与线条
% 封面渐变（亮蓝 → 白）
\definecolor{cov1}{HTML}{1A6BD8}
\definecolor{cov2}{HTML}{2E83EC}
\definecolor{cov3}{HTML}{5BA4F5}
\definecolor{cov4}{HTML}{92C2FA}
\definecolor{cov5}{HTML}{C6E2FD}
\definecolor{cov6}{HTML}{EAF5FF}
\definecolor{covsub}{HTML}{E4F0FF}
\definecolor{covlabel}{HTML}{0B4FB8}
\definecolor{formlabel}{HTML}{333333}
\definecolor{formrule}{HTML}{222222}
% 分部标题页 / 封底
\definecolor{partbg1}{HTML}{E4F0FD}
\definecolor{partbg2}{HTML}{F0F7FF}
\definecolor{partnum}{HTML}{D9EAFF}
\definecolor{backl1}{HTML}{F2F8FF}
\definecolor{backl2}{HTML}{D2E8FF}
\definecolor{backl3}{HTML}{90C0FA}

% ==========================================================
%  二、字体（macOS 系统字体；其他系统改这里或 \setCJKmainfont）
% ==========================================================
\setCJKmainfont{Songti SC}
\setCJKsansfont{Heiti SC}
\setCJKmonofont{Heiti SC}
\setCJKfamilyfont{zhhei}{Heiti SC}
\setCJKfamilyfont{zhsong}{Songti SC}

% ==========================================================
%  三、项目信息（\supportsetup 键值；括号内为默认值）
%     year       年份（2026）
%     title      项目名称（单行完整）
%     titleone   封面项目名称第 1 行
%     titletwo   封面项目名称第 2 行
%     category   项目类别（普通项目（重点））
%     leader     项目主持人（张 庆 科）
%     school     学校名称（示例大学）
%     unit       完成单位（示例大学示例学院）
%     period     研究期限（2027 年 1 月 — 2028 年 12 月）
%     date       编制日期（2026 年 12 月）
%     datecn     封面/封底底部中文日期（二〇二六年十二月）
%     email      电子邮箱（zhangsan@example.edu.cn）
%     header     页眉左侧文字（留空 = "{year}年{school}本科教学改革研究项目 · 支撑材料"）
%     author     PDF 作者（张三）
%     covertitle 封面主标题（支撑材料）
%     logo       校徽图片路径（figures/logo.png）
%     primary    主色 HTML 色值（2B8CFF）
%     primary-dark 深色 HTML 色值（0B63D6）
% ==========================================================
\makeatletter
\def\sm@year{2026}
\def\sm@school{示例大学}
\def\sm@title{基于知识图谱与大模型的《示例课程》智慧课程建设研究}
\def\sm@titleone{基于知识图谱与大模型的}
\def\sm@titletwo{《示例课程》智慧课程建设研究}
\def\sm@category{普通项目（重点）}
\def\sm@leader{张 三}
\def\sm@unit{示例大学示例学院}
\def\sm@period{2027 年 1 月 — 2028 年 12 月}
\def\sm@date{2026 年 12 月}
\def\sm@datecn{二〇二六年十二月}
\def\sm@email{zhangsan@example.edu.cn}
\def\sm@author{张三}
\def\sm@covertitle{支撑材料}
\def\sm@logo{figures/logo.png}
\def\sm@headerleft{}
\newif\ifsm@customheader\sm@customheaderfalse
\def\SupportHeadRight{}

\define@key{sm}{year}{\def\sm@year{#1}}
\define@key{sm}{school}{\def\sm@school{#1}}
\define@key{sm}{title}{\def\sm@title{#1}}
\define@key{sm}{titleone}{\def\sm@titleone{#1}}
\define@key{sm}{titletwo}{\def\sm@titletwo{#1}}
\define@key{sm}{category}{\def\sm@category{#1}}
\define@key{sm}{leader}{\def\sm@leader{#1}}
\define@key{sm}{unit}{\def\sm@unit{#1}}
\define@key{sm}{period}{\def\sm@period{#1}}
\define@key{sm}{date}{\def\sm@date{#1}}
\define@key{sm}{datecn}{\def\sm@datecn{#1}}
\define@key{sm}{email}{\def\sm@email{#1}}
\define@key{sm}{author}{\def\sm@author{#1}}
\define@key{sm}{covertitle}{\def\sm@covertitle{#1}}
\define@key{sm}{logo}{\def\sm@logo{#1}}
\define@key{sm}{header}{\def\sm@headerleft{#1}\sm@customheadertrue}
\define@key{sm}{primary}{\definecolor{mainblue}{HTML}{#1}}
\define@key{sm}{primary-dark}{\definecolor{bluedark}{HTML}{#1}}

\newcommand{\supportsetup}[1]{\setkeys{sm}{#1}}

% 对外只读信息宏
\newcommand{\ProjYear}{\sm@year}
\newcommand{\ProjSchool}{\sm@school}
\newcommand{\ProjTitle}{\sm@title}
\newcommand{\ProjTitleLone}{\sm@titleone}
\newcommand{\ProjTitleLtwo}{\sm@titletwo}
\newcommand{\ProjCategory}{\sm@category}
\newcommand{\ProjLeader}{\sm@leader}
\newcommand{\ProjUnit}{\sm@unit}
\newcommand{\ProjPeriod}{\sm@period}
\newcommand{\ProjDate}{\sm@date}
\newcommand{\ProjDateCn}{\sm@datecn}
\newcommand{\ProjEmail}{\sm@email}
\newcommand{\CoverTitle}{\sm@covertitle}
\newcommand{\CoverLogo}{\sm@logo}
\newcommand{\HeaderLeft}{%
  \ifsm@customheader\sm@headerleft
  \else\sm@year 年\sm@school 本科教学改革研究项目 · 支撑材料\fi}
\makeatother

% ---------- 超链接 ----------
% 链接可点击但不自动着色（目录颜色由 \cftsecfont / \cftsubsecfont 等控制：
% 一级条目标题蓝色、二级条目标题黑色、引导点黑色）
\makeatletter
\hypersetup{
  hidelinks,
  bookmarksnumbered=false,
  pdftitle={\sm@year 年\sm@school 本科教学改革研究项目支撑材料},
  pdfauthor={\sm@author}
}
\makeatother

% ==========================================================
%  四、页眉 / 页脚（黑色文字 + 黑色细线；页码居中）
% ==========================================================
\makeatletter
\newcommand{\SmBar}{\textcolor{mainblue}{\rule[-0.12em]{2.2pt}{1.0em}}\hspace{5.5pt}}
\newcommand{\SmHeadLeft}{\SmBar\heiti\fontsize{8.2}{10}\selectfont\color{blackrule}\HeaderLeft}
\newcommand{\SmHeadRight}{\ifdefempty{\SupportHeadRight}{}{\setlength{\fboxsep}{4.5pt}\colorbox{ice}{\heiti\fontsize{8.2}{10}\selectfont\color{blackrule}\SupportHeadRight}}}
\newcommand{\SmFootNum}{\heiti\footnotesize\color{blackrule} 第 \thepage{} 页 / 共 \pageref{LastPage} 页}
\newcommand{\SmTocNum}{\heiti\fontsize{8.2}{10}\selectfont\color{blackrule} 第 \thepage{} 页 / 共 \pageref{SupportTOCLast} 页}
\newcommand{\SmTocName}{\heiti\fontsize{8.2}{10}\selectfont\color{blackrule}\HeaderLeft}
\makeatother

% 正文通用页眉页脚样式（页码在页脚居中）
\fancypagestyle{smfancy}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0.5pt}%
  \renewcommand{\footrulewidth}{0.5pt}%
  \renewcommand{\headrule}{{\color{blackrule}\hrule height 0.5pt width\headwidth}}%
  \renewcommand{\footrule}{{\color{blackrule}\vskip 2pt\hrule height 0.5pt width\headwidth}}%
  \fancyhead[L]{\SmHeadLeft}%
  \fancyhead[R]{\SmHeadRight}%
  \fancyfoot[C]{\SmFootNum}%
}
\pagestyle{smfancy}

% plain 页面样式（兼容备用）
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyhead[L]{\SmHeadLeft}%
  \fancyhead[R]{\SmHeadRight}%
  \fancyfoot[C]{\SmFootNum}%
  \renewcommand{\headrulewidth}{0.5pt}%
  \renewcommand{\footrulewidth}{0.5pt}%
  \renewcommand{\headrule}{{\color{blackrule}\hrule height 0.5pt width\headwidth}}%
  \renewcommand{\footrule}{{\color{blackrule}\vskip 2pt\hrule height 0.5pt width\headwidth}}%
}

% 分部标题页样式（当前分部页使用 empty，保留备用）
\fancypagestyle{partpage}{%
  \fancyhf{}%
  \fancyfoot[C]{\SmFootNum}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0.5pt}%
  \renewcommand{\footrule}{{\color{blackrule}\vskip 2pt\hrule height 0.5pt width\headwidth}}%
}

% 目录页专用样式：
%   - 页眉居中“目 录”；
%   - 罗马页码置于页眉两侧交替编号（奇数页右、偶数页左）；
%   - 页脚不编号、不画线。
\fancypagestyle{tocpage}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0.5pt}%
  \renewcommand{\footrulewidth}{0pt}%
  \renewcommand{\headrule}{{\color{blackrule}\hrule height 0.5pt width\headwidth}}%
  \renewcommand{\footrule}{}%
  \fancyhead[L]{\ifodd\value{page}\SmHeadLeft\else\SmBar\SmTocNum\fi}%
  \fancyhead[R]{\ifodd\value{page}\SmTocNum\else\SmTocName\fi}%
}

% ==========================================================
%  五、章节标题 / 目录样式
% ==========================================================
\setcounter{secnumdepth}{0}
\titleformat{\section}
  {\heiti\LARGE\color{bluedark}}{}{0pt}{}
  [\vspace{0.3em}{\color{lineblue}\titlerule[0.6pt]}]
\titlespacing*{\section}{0pt}{0pt}{0.8em}

% 目录：标题居中；只出现在第一页；条目间距适中（无额外分隔线）
\renewcommand{\contentsname}{\makebox[\linewidth][c]{\heiti\huge 目\quad 录}}
\setcounter{tocdepth}{2}
\renewcommand{\cftsecfont}{\heiti\color{bluedark}}
\renewcommand{\cftsecpagefont}{\heiti\color{bluedark}}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftdot}{\color{blackrule}.}
\renewcommand{\cftsubsecfont}{\small\color{ink}}
\renewcommand{\cftsubsecpagefont}{\small\color{ink}}
\setlength{\cftsecindent}{0pt}
\setlength{\cftsecnumwidth}{0pt}
\setlength{\cftsubsecindent}{2.2em}
\setlength{\cftsubsecnumwidth}{2.4em}
\setlength{\cftbeforetoctitleskip}{13pt}
\setlength{\cftbeforesecskip}{9pt}
\setlength{\cftbeforesubsecskip}{2.2pt}
% 目录标题上方间距：改 \vspace 为 \vspace*（页面顶部不被忽略）
\makeatletter
\renewcommand{\@cftmaketoctitle}{%
  \addpenalty\@secpenalty
  \vspace*{\cftbeforetoctitleskip}%
  \@cftpagestyle{%
    \interlinepenalty\@M
    {\cfttoctitlefont\contentsname}{\cftaftertoctitle}%
    \cftmarktoc
    \par\nobreak
    \vskip\cftaftertoctitleskip
    \@afterheading}%
}
\makeatother
% 目录页使用专用样式（页眉两侧交替罗马页码；页脚无编号）
\tocloftpagestyle{tocpage}
% 目录不写入页眉标记
\renewcommand{\cftmarktoc}{}

% ==========================================================
%  六、图件与表格格式
% ==========================================================
% 表格列类型（用于专利一览表等）
\newcolumntype{C}[1]{>{\centering\arraybackslash}m{#1}}
\newcolumntype{L}[1]{>{\raggedright\arraybackslash}m{#1}}
% 表格统一样式：行距、列间距、隔行浅蓝底
\newcommand{\supporttablestyle}{%
  \renewcommand{\arraystretch}{1.45}%
  \setlength{\tabcolsep}{4pt}%
  \rowcolors{2}{ice}{white}%
}

% 条目标题：亮蓝编号标签 + 标题
\newcommand{\itemhead}[2]{%
  \noindent
  {\setlength{\fboxsep}{3.6pt}\colorbox{mainblue}{\heiti\color{white}\small #1}}\hspace{0.55em}%
  {\heiti\large\color{ink}\parbox[t]{0.85\linewidth}{#2}}\par
}

% 单页支撑材料条目（图件无衬底/背景色，统一边距铺满）
% 用法：\supportitem{编号}{标题}{图片路径}{题注}{对应申请书位置（备用，页面不显示）}
\newcommand{\supportitem}[5]{%
  \phantomsection
  \addcontentsline{toc}{subsection}{\protect\numberline{#1}#2}%
  \itemhead{#1}{#2}
  \vspace{0.3em}
  \noindent{\centering
    \includegraphics[width=\linewidth,height=0.925\textheight,keepaspectratio]{#3}\par}
  \vfill
  {\centering\fontsize{8.4}{10}\selectfont\color{ink}#4\par}
  \vspace{0.2em}
  \clearpage
}

% ==========================================================
%  七、分部标题页（每个模块起始页）
%  用法：\suppsection{一、主持人资格与教学荣誉}{01}{第 一 部 分}{主持人资格与教学荣誉}{本部分共 10 项支撑材料（1-1 — 1-10）}
% ==========================================================
\newcommand{\suppsection}[5]{%
  \clearpage
  \gdef\SupportHeadRight{#1}%
  \markboth{#1}{#1}%
  \phantomsection
  \addcontentsline{toc}{section}{#1}%
  \thispagestyle{empty}%
  \noindent\begin{tikzpicture}[remember picture, overlay]
    \fill[white] ([xshift=-2pt,yshift=2pt]current page.north west) rectangle ([xshift=2pt,yshift=-2pt]current page.south east);
    \shade[top color=partbg1,bottom color=partbg2]
      ([xshift=-2pt,yshift=2pt]current page.north west) rectangle ([xshift=2pt,yshift=-53.46mm]current page.north east);
    \shade[top color=partbg2,bottom color=white]
      ([xshift=-2pt,yshift=-53.0mm]current page.north west) rectangle ([xshift=2pt,yshift=-106.92mm]current page.north east);
    \node[anchor=base east, inner sep=0pt] at ([xshift=-42pt,yshift=-322pt]current page.north east)
      {\heiti\bfseries\color{partnum}\fontsize{150}{150}\selectfont #2};
    \fill[mainblue] ([xshift=42pt,yshift=-336pt]current page.north west) rectangle ([xshift=47pt,yshift=-468pt]current page.north west);
    \node[anchor=base west, inner sep=0pt] at ([xshift=64pt,yshift=-360pt]current page.north west)
      {\heiti\color{bluedark}\fontsize{14}{16}\selectfont #3};
    \node[anchor=base west, inner sep=0pt] at ([xshift=64pt,yshift=-424pt]current page.north west)
      {\heiti\bfseries\color{mainblue}\fontsize{40}{44}\selectfont #4};
    \draw[mainblue, line width=2.4pt] ([xshift=64pt,yshift=-446pt]current page.north west) -- ([xshift=120pt,yshift=-446pt]current page.north west);
    \node[anchor=base west, inner sep=0pt] at ([xshift=64pt,yshift=-478pt]current page.north west)
      {\heiti\color{muted}\fontsize{10.5}{12}\selectfont #5};
  \end{tikzpicture}%
  \clearpage
}

% ==========================================================
%  八、封面
% ==========================================================
\newcommand{\makecover}{%
  \thispagestyle{empty}%
  \begin{tikzpicture}[remember picture, overlay]
    % 背景渐变（四周外扩 2pt、分段重叠 0.5mm，避免边缘/接缝白线）
    \shade[top color=cov1,bottom color=cov2]
      ([xshift=-2pt,yshift=2pt]current page.north west) rectangle ([xshift=2pt,yshift=-29.7mm]current page.north east);
    \shade[top color=cov2,bottom color=cov3]
      ([xshift=-2pt,yshift=-29.2mm]current page.north west) rectangle ([xshift=2pt,yshift=-65.34mm]current page.north east);
    \shade[top color=cov3,bottom color=cov4]
      ([xshift=-2pt,yshift=-64.84mm]current page.north west) rectangle ([xshift=2pt,yshift=-103.95mm]current page.north east);
    \shade[top color=cov4,bottom color=cov5]
      ([xshift=-2pt,yshift=-103.45mm]current page.north west) rectangle ([xshift=2pt,yshift=-142.56mm]current page.north east);
    \shade[top color=cov5,bottom color=cov6]
      ([xshift=-2pt,yshift=-142.06mm]current page.north west) rectangle ([xshift=2pt,yshift=-178.2mm]current page.north east);
    \shade[top color=cov6,bottom color=white]
      ([xshift=-2pt,yshift=-177.7mm]current page.north west) rectangle ([xshift=2pt,yshift=-207.9mm]current page.north east);
    \fill[white]
      ([xshift=-2pt,yshift=-207.4mm]current page.north west) rectangle ([xshift=2pt,yshift=-2pt]current page.south east);
    % 右上角校徽
    \node[anchor=north east, inner sep=0pt]
      at ([xshift=-42pt, yshift=-46pt]current page.north east)
      {\includegraphics[width=72pt]{\CoverLogo}};
    % 顶部标题区
    \node[anchor=base west, inner sep=0pt] at ([xshift=42pt, yshift=-66pt]current page.north west)
      {\heiti\color{white}\fontsize{11.5}{13}\selectfont \ProjYear 年\ProjSchool 本科教学改革研究项目};
    \node[anchor=base west, inner sep=0pt] at ([xshift=42pt, yshift=-158pt]current page.north west)
      {\heiti\bfseries\color{white}\fontsize{54}{54}\selectfont \CoverTitle};
    \node[anchor=base west, inner sep=0pt] at ([xshift=44pt, yshift=-188pt]current page.north west)
      {\heiti\color{covsub}\fontsize{8.6}{10}\selectfont S U P P O R T I N G \quad M A T E R I A L S};
    % 项目名称
    \node[anchor=base west, inner sep=0pt] at ([xshift=42pt, yshift=-306pt]current page.north west)
      {\heiti\color{covlabel}\fontsize{9.8}{11}\selectfont 项 目 名 称};
    \node[anchor=base west, inner sep=0pt] at ([xshift=41pt, yshift=-356pt]current page.north west)
      {\heiti\bfseries\color{ink}\fontsize{24}{28}\selectfont \ProjTitleLone};
    \node[anchor=base west, inner sep=0pt] at ([xshift=30.5pt, yshift=-402pt]current page.north west)
      {\heiti\bfseries\color{ink}\fontsize{24}{28}\selectfont \ProjTitleLtwo};
    \draw[mainblue, line width=2.4pt] ([xshift=42pt, yshift=-428pt]current page.north west) --
      ([xshift=106pt, yshift=-428pt]current page.north west);
    % 信息栏：申请书封面式（左标签右对齐 + 居中值 + 下划线，标签紧贴横线）
    \node[anchor=base east, inner sep=0pt] at ([xshift=93.4pt, yshift=-467.5pt]current page.north west)
      {\heiti\color{formlabel}\fontsize{10.2}{12}\selectfont 项目类别：};
    \node[anchor=base, inner sep=0pt] at ([xshift=332.638pt, yshift=-468pt]current page.north west)
      {\songti\color{ink}\fontsize{11.8}{13}\selectfont \ProjCategory};
    \draw[formrule, line width=0.6pt] ([xshift=112pt, yshift=-475.5pt]current page.north west) --
      ([xshift=553.276pt, yshift=-475.5pt]current page.north west);
    \node[anchor=base east, inner sep=0pt] at ([xshift=93.4pt, yshift=-498.5pt]current page.north west)
      {\heiti\color{formlabel}\fontsize{10.2}{12}\selectfont \makebox[4em][l]{主\hspace{5.1pt}持\hspace{5.1pt}人}：};
    \node[anchor=base, inner sep=0pt] at ([xshift=332.638pt, yshift=-499pt]current page.north west)
      {\songti\color{ink}\fontsize{11.8}{13}\selectfont \ProjLeader};
    \draw[formrule, line width=0.6pt] ([xshift=112pt, yshift=-506.5pt]current page.north west) --
      ([xshift=553.276pt, yshift=-506.5pt]current page.north west);
    \node[anchor=base east, inner sep=0pt] at ([xshift=93.4pt, yshift=-529.5pt]current page.north west)
      {\heiti\color{formlabel}\fontsize{10.2}{12}\selectfont 完成单位：};
    \node[anchor=base, inner sep=0pt] at ([xshift=332.638pt, yshift=-530pt]current page.north west)
      {\songti\color{ink}\fontsize{11.8}{13}\selectfont \ProjUnit};
    \draw[formrule, line width=0.6pt] ([xshift=112pt, yshift=-537.5pt]current page.north west) --
      ([xshift=553.276pt, yshift=-537.5pt]current page.north west);
    \node[anchor=base east, inner sep=0pt] at ([xshift=93.4pt, yshift=-560.5pt]current page.north west)
      {\heiti\color{formlabel}\fontsize{10.2}{12}\selectfont 研究期限：};
    \node[anchor=base, inner sep=0pt] at ([xshift=332.638pt, yshift=-561pt]current page.north west)
      {\songti\color{ink}\fontsize{11.8}{13}\selectfont \ProjPeriod};
    \draw[formrule, line width=0.6pt] ([xshift=112pt, yshift=-568.5pt]current page.north west) --
      ([xshift=553.276pt, yshift=-568.5pt]current page.north west);
    \node[anchor=base east, inner sep=0pt] at ([xshift=93.4pt, yshift=-591.5pt]current page.north west)
      {\heiti\color{formlabel}\fontsize{10.2}{12}\selectfont 电子邮箱：};
    \node[anchor=base, inner sep=0pt] at ([xshift=332.638pt, yshift=-592pt]current page.north west)
      {\songti\color{ink}\fontsize{11.8}{13}\selectfont \ProjEmail};
    \draw[formrule, line width=0.6pt] ([xshift=112pt, yshift=-599.5pt]current page.north west) --
      ([xshift=553.276pt, yshift=-599.5pt]current page.north west);
    \node[anchor=base east, inner sep=0pt] at ([xshift=93.4pt, yshift=-622.5pt]current page.north west)
      {\heiti\color{formlabel}\fontsize{10.2}{12}\selectfont 编制日期：};
    \node[anchor=base, inner sep=0pt] at ([xshift=332.638pt, yshift=-623pt]current page.north west)
      {\songti\color{ink}\fontsize{11.8}{13}\selectfont \ProjDate};
    \draw[formrule, line width=0.6pt] ([xshift=112pt, yshift=-630.5pt]current page.north west) --
      ([xshift=553.276pt, yshift=-630.5pt]current page.north west);
    % 底部
    \node[anchor=base, inner sep=0pt] at ([xshift=297.638pt, yshift=-767.89pt]current page.north west)
      {\heiti\color{ink}\fontsize{10}{12}\selectfont \ProjUnit};
    \node[anchor=base, inner sep=0pt] at ([xshift=297.638pt, yshift=-789.89pt]current page.north west)
      {\heiti\color{muted}\fontsize{9}{11}\selectfont \ProjDateCn};
  \end{tikzpicture}%
  \newpage
}

% ==========================================================
%  九、封底
% ==========================================================
\newcommand{\backcover}{%
  \clearpage
  \addtocounter{page}{-1}%  封底不编号，回退页码使 \pageref{LastPage} 为正文末页
  \thispagestyle{empty}%
  \noindent\begin{tikzpicture}[remember picture, overlay]
    \fill[white] ([xshift=-2pt,yshift=2pt]current page.north west) rectangle ([xshift=2pt,yshift=-2pt]current page.south east);
    \shade[top color=white,bottom color=backl1]
      ([xshift=-2pt,yshift=-65.34mm]current page.north west) rectangle ([xshift=2pt,yshift=-118.8mm]current page.north east);
    \shade[top color=backl1,bottom color=backl2]
      ([xshift=-2pt,yshift=-118.3mm]current page.north west) rectangle ([xshift=2pt,yshift=-166.32mm]current page.north east);
    \shade[top color=backl2,bottom color=backl3]
      ([xshift=-2pt,yshift=-165.82mm]current page.north west) rectangle ([xshift=2pt,yshift=-213.84mm]current page.north east);
    \shade[top color=backl3,bottom color=cov2]
      ([xshift=-2pt,yshift=-213.34mm]current page.north west) rectangle ([xshift=2pt,yshift=-255.42mm]current page.north east);
    \shade[top color=cov2,bottom color=cov1]
      ([xshift=-2pt,yshift=-254.92mm]current page.north west) rectangle ([xshift=2pt,yshift=-285.12mm]current page.north east);
    \fill[cov1] ([xshift=-2pt,yshift=-284.62mm]current page.north west) rectangle ([xshift=2pt,yshift=-2pt]current page.south east);
    % 居中校徽
    \node[anchor=north, inner sep=0pt] at ([xshift=297.638pt,yshift=-226pt]current page.north west)
      {\includegraphics[width=84pt]{\CoverLogo}};
    % 项目名称（居中两行）+ 亮蓝短线
    \node[anchor=base, inner sep=0pt] at ([xshift=297.638pt,yshift=-362pt]current page.north west)
      {\heiti\bfseries\color{ink}\fontsize{18.5}{22}\selectfont \ProjTitleLone};
    \node[anchor=base, inner sep=0pt] at ([xshift=297.638pt,yshift=-392pt]current page.north west)
      {\heiti\bfseries\color{ink}\fontsize{18.5}{22}\selectfont \ProjTitleLtwo};
    \draw[mainblue, line width=2.4pt] ([xshift=267.638pt,yshift=-414pt]current page.north west) -- ([xshift=327.638pt,yshift=-414pt]current page.north west);
    \node[anchor=base, inner sep=0pt] at ([xshift=297.638pt,yshift=-440pt]current page.north west)
      {\heiti\color{muted}\fontsize{10.5}{12}\selectfont \HeaderLeft};
    % 底部（白字置于蓝底上）
    \node[anchor=base, inner sep=0pt] at ([xshift=297.638pt,yshift=-740pt]current page.north west)
      {\heiti\bfseries\color{white}\fontsize{12}{14}\selectfont \ProjUnit};
    \node[anchor=base, inner sep=0pt] at ([xshift=297.638pt,yshift=-764pt]current page.north west)
      {\heiti\color{covsub}\fontsize{10}{12}\selectfont \ProjDateCn};
    \node[anchor=base, inner sep=0pt] at ([xshift=297.638pt,yshift=-788pt]current page.north west)
      {\heiti\color{covsub}\fontsize{9}{11}\selectfont \ProjEmail};
  \end{tikzpicture}%
  \clearpage
}

\endinput
