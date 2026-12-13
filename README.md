# 國立中正大學資訊管理／醫療資訊管理碩士論文 LaTeX 模板

用同一份原稿寫**碩士論文提案書**和**碩士論文**，送印時再單獨產生**書背**。
第一次用 LaTeX，建議先把範例轉成 PDF（這個步驟叫「編譯」），再把封面的姓名換成自己的。範例中的研究資料與文獻都是虛構的。

[下載模板 ZIP](https://github.com/ZnPlay/ccu-mis-thesis-latex-template/archive/refs/heads/main.zip) ·
[編譯指令](#產生-pdf) · [修改封面](#修改封面) · [撰寫論文](#撰寫論文) ·
[排除問題](#排除問題) · [送印清單](#送印清單)

## 第一次使用

1. **下載並解壓縮**上方的 ZIP。找到同時包含 `main.tex`、`thesis-config.tex` 和 `scripts` 的資料夾，這就是「專案資料夾」。
2. **安裝排版工具**。到 [LaTeX 官方下載頁](https://www.latex-project.org/get/)，Windows 和 Linux 選完整的 TeX Live，macOS 選 MacTeX。模板用 XeLaTeX 排版、Biber 整理文獻。
3. **準備字型**。模板需要標楷體（DFKai-SB）和 Times New Roman（含粗體、斜體），下載檔未附字型。
   - **Windows** 缺少標楷體時，按 Win + R，輸入 `ms-settings:optionalfeatures`，按 Enter。Windows 11 選「檢視功能」，Windows 10 選「新增功能」，再安裝「中文（繁體）補充字型」。詳見 [Microsoft 安裝說明](https://learn.microsoft.com/zh-tw/windows/deployment/windows-missing-fonts)。
   - **macOS／Linux** 可向系辦或校內資訊單位詢問字型授權，或借用已安裝兩套字型和 TeX 的電腦。若有授權使用的 `kaiu.ttf`，也可以[直接指定標楷體檔案](#排除問題)。
4. **在專案資料夾開啟終端機**，準備輸入指令。
   - **Windows** 安裝 [Git for Windows](https://gitforwindows.org/)，在資料夾空白處按右鍵，選 **Open Git Bash here**。Windows 11 可先選「顯示更多選項」（Show more options）。若仍找不到，從「開始」功能表開啟 Git Bash，再用下方的 `cd` 指令。
   - **macOS／Linux** 開啟「終端機」，輸入 `cd` 和一個空格，把專案資料夾拖進視窗，再按 Enter。

也可以直接輸入 `cd "$HOME/Downloads/ccu-mis-thesis-latex-template-main"` 切換資料夾。請依實際解壓縮位置修改路徑。執行 `ls` 應看得到 `main.tex` 和 `scripts`。

<details>
<summary>在 macOS 或 Linux 安裝與確認 Times New Roman</summary>

先確認系統是否已有 Times New Roman 的一般體（Regular）、粗體（Bold）和斜體（Italic）。缺少時，請使用有授權的字型檔。

- **macOS** 在「字體簿」搜尋 `Times New Roman`，展開字型家族核對樣式是否已啟用。若缺少某個樣式，在 Finder 連按兩下對應的字型檔，按「安裝」，再回到字體簿確認。詳見 [Apple 字體簿說明](https://support.apple.com/zh-hk/guide/font-book/fntbk1000/mac)。
- **Linux** 執行 `mkdir -p ~/.local/share/fonts`，把字型檔複製到[個人字型資料夾](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/7/html/desktop_migration_and_administration_guide/configure-fonts) `~/.local/share/fonts/`，再執行下列指令更新快取並列出已安裝的樣式。

~~~sh
fc-cache -f ~/.local/share/fonts
fc-list -f '%{family[0]} %{style[0]}\n' 'Times New Roman'
~~~

清單應列出 Times New Roman 和上述三種樣式。若清單空白或只有其他字型，請檢查檔案和安裝位置。

</details>

<details>
<summary>想用 GitHub 保存自己的版本，或用 Git 下載</summary>

在 [GitHub 專案頁](https://github.com/ZnPlay/ccu-mis-thesis-latex-template) 選 **Use this template → Create a new repository**。含個資或未公開研究的專案建議選 **Private**，再從自己的專案下載。

只想用 Git 取得原始模板，可執行以下兩行。執行後就已經在專案資料夾。

~~~sh
git clone https://github.com/ZnPlay/ccu-mis-thesis-latex-template.git
cd ccu-mis-thesis-latex-template
~~~

</details>

## 產生 PDF

選一列，把中間的指令貼到終端機，按 Enter。每次修改原稿後，儲存檔案，再執行同一行指令更新 PDF。

| 要做什麼 | 執行指令 | 完成後開啟 |
| --- | --- | --- |
| 寫提案書 | `bash scripts/build.sh proposal` | `output/pdf/proposal.pdf` |
| 寫碩士論文 | `bash scripts/build.sh` | `output/pdf/main.pdf` |
| 製作書背 | `bash scripts/build.sh spine` | `output/pdf/spine.pdf` |

**看到最後一行顯示 `Built:` 才算成功**，例如 `Built: output/pdf/main.pdf`。到自動建立的 `output/pdf` 資料夾開啟檔案。範例論文和提案的封面都會顯示「論文格式驗證範例」。

如果指令結束後沒看到 `Built:`，請先[排除問題](#排除問題)。即使能打開 PDF，它也可能是舊版，或仍有錯誤。

**提案書和論文共用正文與文獻**，切換時只需換指令。[proposal.tex](proposal.tex) 會讀取 [main.tex](main.tex)，自動略過審定書、誌謝和中英文摘要。想保留原提案請先備份。

## 修改封面

用純文字編輯器（例如 VS Code）開啟電腦裡的 [thesis-config.tex](thesis-config.tex)。找到 `\def\ThesisAuthor{林中正}`，把「林中正」換成自己的姓名。
用 UTF-8 儲存後重新編譯，確認 PDF 上出現你的姓名。

修改下表欄位時，**只改每行最後一對大括號裡的值**。例如醫管所的同學把 `\providecommand{\ThesisProgram}{im}` 改成 `\providecommand{\ThesisProgram}{him}`。

| 想改的資料 | 搜尋欄位 | 填寫方式 |
| --- | --- | --- |
| 所別 | `ThesisProgram` | `im` 為資訊管理研究所，`him` 為醫療資訊管理研究所 |
| 中英文題目 | `ThesisTitleZh`、`ThesisTitleEn` | 中文題目和書背共用，讓封面自動換行，勿加入 `\\` |
| 指導教授 | `ThesisAdvisor`、`ThesisAdvisorTitle` | 分別填姓名和稱謂，例如「博士」 |
| 出版年月 | `ThesisROCYear`、`ThesisMonth` | 分別填民國年和月份，例如 `115`、`06` |
| 書背級別 | `ThesisCohort` | 填畢業級別的數字，不一定和出版年相同 |

## 撰寫論文

| 要寫的內容 | 打開哪個檔案 |
| --- | --- |
| 第一章、研究背景、插圖 | [chapters/01-introduction.tex](chapters/01-introduction.tex) |
| 第二章、表格、公式、引文 | [chapters/02-method.tex](chapters/02-method.tex) |
| 章節順序 | [main.tex](main.tex) |
| 誌謝 | [frontmatter/acknowledgements.tex](frontmatter/acknowledgements.tex) |
| 摘要與關鍵詞 | [frontmatter/abstract-zh.tex](frontmatter/abstract-zh.tex)（中文）、[frontmatter/abstract-en.tex](frontmatter/abstract-en.tex)（英文） |
| 文獻資料 | [references.bib](references.bib) |
| 附錄 | [chapters/appendices.tex](chapters/appendices.tex) |

### 寫第一段

打開第一章，保留 `\chapter{緒論}` 和 `\section{研究背景}`，把「【佔位資料】」開頭的段落換成自己的研究背景。
**空一行**就能開始新段落。文字裡的 `%`、`&`、`_` 要分別寫成 `\%`、`\&`、`\_`，否則可能漏字或編譯失敗。

### 新增一章

1. 在 `chapters` 資料夾建立 `03-results.tex`，用下面的虛構數字試寫第三章。

   ~~~tex
   \chapter{研究結果}
   \section{問卷回收情形}
   本研究發出 100 份問卷，回收 80 份，回收率為 80\%。
   ~~~

2. 在 [main.tex](main.tex) 找到 `\ccureferences`，在它**上面**新增一行。

   ~~~tex
   \input{chapters/03-results.tex}
   ~~~

3. 儲存兩個檔案並重新編譯。目錄應出現「第三章、研究結果」，正文會自動開新頁。要加小節可用 `\subsection{標題}`，章節數量可自行調整。

### 加入圖表和公式

- **換圖**時，把圖片放進 `assets`，例如 `workflow.png`。在第一章的 `figure` 裡，把 `\fbox{` 到 `\end{minipage}}` 整段換成 `\includegraphics[width=0.8\linewidth]{assets/workflow.png}`。
- **圖題放在圖下，表題放在表上**。第一章在 `\caption` 後用 `\label{fig:workflow}` 標記圖片，內文用 `圖~\ref{fig:workflow}` 引用圖號。新增圖表時請用不同的標記。
- **圖表下方**用 `\ccunote{說明}` 加註解，完整來源可參考第二章的 `\ccusource{\fullcite{wang2024}.}`。
- **引用公式**可照第二章寫 `公式~\ccueqref{eq:mean}`。中文正文用全形括號，表格與英文用半形括號。刪除範例圖表或附錄時，記得一起移除或更新指向它們的引用。

### 引用文獻

1. 在 [references.bib](references.bib) 複製一筆同類型的範例，換成真實資料。`@book{wang2024,` 裡的 `wang2024` 是這筆書目的代號，每筆都要不同。
2. 在正文用相同代號引用。以原本的虛構文獻為例，`\ccucite{wang2024}` 會顯示「（王範例, 2024）」。英文可用 `\parencite{adams2022}` 或 `\textcite{adams2022}`。
3. 重新編譯並核對文末的參考文獻。只在 `.bib` 新增資料，沒有在文中引用，該筆就不會列出。模板採 APA 7 樣式，同一處引用先英文後中文，文末先中文後英文。

中文文獻要加 `keywords={chinese}`，並依作者姓氏筆畫填 `sortkey`。例如 `004001` 表示王姓四畫、在四畫這組排第一。英文文獻不填 `sortkey`，由 Biber 按作者字母排序。詳見[多人作者、頁碼與排序範例](docs/references.md)。

## 排除問題

如果最後一行出現 `Unresolved layout/reference issues`，往上找具體的錯誤或警告。完整紀錄在 `output/pdf`，例如提案的排版紀錄是 `proposal.log`，文獻紀錄是 `proposal.blg`。修好後重跑同一行指令。

| 看到的訊息或現象 | 先試這個方法 |
| --- | --- |
| 找不到 `scripts/build.sh` | 在終端機執行 `ls`。若看不到 `main.tex` 和 `scripts`，回到[專案資料夾](#第一次使用)再試。 |
| `XeLaTeX is required.` 或 `Biber is required.` | 安裝後重開終端機，執行 `xelatex --version` 和 `biber --version`。若在 Linux 仍找不到指令，請看表格下方的設定。 |
| Windows 重新編譯時無法寫入 PDF | 閱讀器可能鎖住檔案。先在閱讀器中關閉該份 PDF，再執行同一行編譯指令。 |
| `Required DFKai-SB font not found` | 安裝標楷體，或把有授權的 `kaiu.ttf` 放入 `fonts`，在 `thesis-config.tex` 將原設定改成 `\def\ThesisCJKFontFile{fonts/kaiu.ttf}`。詳見[自備字型](fonts/README.md)。 |
| `Times New Roman not found` | 安裝 Times New Roman，確認編譯環境能用這個名稱找到字型。 |
| `PMingLiU not found` | 這是頁碼字型警告。缺少新細明體時，只有頁碼改用 Times New Roman。 |
| 找不到 `.sty` 檔 | 用 TeX 的套件管理器查詢並補裝該檔所屬套件。 |
| 出現 `??`、`undefined references` 或 `undefined citations` | 比對 `\ref` 和 `\label` 的名稱、引文和 `references.bib` 的代號。若改過代號，別漏掉表格下的 `\fullcite`。 |
| `Missing character` 或 `Overfull` | 前者表示字型缺字，後者表示內容超出可用空間。查看紀錄中的字元或行號，檢查生僻字、長網址、圖表寬度及書背題目。 |

**Linux 安裝 TeX Live 後仍找不到指令時**，請依 `install-tl` 最後的提示，把含有 `xelatex` 和 `biber` 的目錄加入 `PATH`。以下是 [TeX Live 指南](https://texdoc.org/serve/texlive/1) 的 Linux 路徑範例，請把第一行的目錄換成安裝器顯示的實際路徑。

~~~sh
export PATH="/usr/local/texlive/2026/bin/x86_64-linux:$PATH"
xelatex --version
biber --version
~~~

兩行版本指令都應顯示版本。若使用 Bash，可把調整後的 `export` 那一行加到 `~/.bashrc`，讓新開的 Bash 終端機也能找到工具。

## 送印清單

- [ ] 搜尋「佔位」、「虛構」、`placeholder` 和 `999`，替換所有示例。核對封面、誌謝、摘要、正文、圖表、附錄及每一筆文獻。
- [ ] **正式論文要換掉審定書佔位頁**。取得學校正式表單並完成簽章，把 A4 掃描檔另存一份為 `tmp/approval.pdf`（自行建立 `tmp` 資料夾）。`tmp` 已由 Git 忽略，請保留原件，勿公開簽名。
- [ ] 在 `thesis-config.tex` 將 `\providecommand{\ThesisApprovalPDF}{}` 改成 `\providecommand{\ThesisApprovalPDF}{tmp/approval.pdf}`。留空時會保留佔位頁。
- [ ] 重新編譯論文，檢查審定書頁數、簽名是否清晰、頁碼是否蓋住表單。模板從封面 i 起算，正文從 1 起算。規範的前置頁範例與條文不同，請向系所確認。
- [ ] 點開目錄連結，檢查換行、圖表、引用及頁碼。最後一頁是空白封底。
- [ ] 跟裝訂店確認書背寬度，再調整 `ThesisSpineWidth`（預設 `15mm`）。重新產生書背，確認只有一頁且文字沒有裁切。題目太長可調小 `ThesisSpineFontSize`（預設 `12`）。
- [ ] 先和系所及裝訂店確認封面、封底的紙材，以及封面、內頁、封底各自的列印範圍。若封面與封底都另製，內頁就從 PDF 的第 2 頁印到倒數第 2 頁，請依 PDF 實際頁序選取。
- [ ] 內頁選 **A4、實際大小（100%）、雙面長邊翻頁**。封面、封底和獨立書背依裝訂店確認的方式處理。

## 格式依據與進階設定

模板只依據 [format.pdf](format.pdf)（2024 年 1 月 9 日系務會議修正）。[格式判讀](docs/format-requirements.md) 整理了封面字級、頁碼起算、章後間距和文件順序的差異。[驗證紀錄](docs/validation.md) 只涵蓋範例，正式論文仍需自行校對並依系所要求送審。

<details>
<summary>附錄、目錄層級與版面</summary>

- 在 `chapters/appendices.tex` 用 `\ccuappendix{標題}` 開始一份附錄，下面照常用 `\section`、`\subsection`。公式自動編為 (A-1)、(A-2)、(B-1)。目錄的「附錄」連到第一份附錄。正文、文獻和附錄頁碼連續。
- 在 `main.tex` 的 `\begin{document}` 前加入 `\setcounter{tocdepth}{1}`，目錄和 PDF 書籤就會顯示到節（A.1）。預設 `2` 顯示到小節（A.1.1），`0` 仍保留附錄 A、B。
- [ccu-thesis.cls](ccu-thesis.cls) 控制版面，[ccu-bibliography.sty](ccu-bibliography.sty) 控制文獻樣式，寫作時通常不用改。`ThesisDegree` 預設為碩士，模板未驗證博士格式。
- 模板採 A4、四邊各 2 cm、正文 12 點。依規範第 17 頁量得行距 23.4 bp（1 bp 為 1/72 英吋）。封面頁碼基線距底 16.43 mm，其餘為 11.23 mm。
- 校徽從論文誌謝或提案目錄開始，到附錄結束。`ThesisWatermarkOpacity` 預設為 `0.41`，數字越小越淡。詳見[浮水印說明](assets/README.md)。

</details>

<details>
<summary>字型細節、套件與手動編譯</summary>

已驗證 TeX Live 2025 和 Biber 2.21。其他版本請確認 `biblatex` 與 Biber 相容。
主要套件包括 fontspec、xeCJK、geometry、fix-cm、amsmath、amssymb、graphicx、xcolor、tikz、titlesec、tocloft、caption、zhnumber、pdfpages、eso-pic、hyperref、bookmark、etoolbox、indentfirst、biblatex 和 biblatex-apa。

- `ThesisCJKFont` 和 `ThesisLatinFont` 指定系統字型名稱。標楷體在 PDF 中顯示為 DFKaiShu-SB，粗體與斜體由 xeCJK 模擬。英文使用 Times New Roman 的粗體和斜體字檔。數學符號預設使用 Computer Modern。
- 頁碼採 9.96 點新細明體。模板依序尋找 `fonts/mingliu.ttc`、macOS 版 Microsoft Word 內的 `mingliu.ttc` 和系統的 PMingLiU。
- 若使用 Overleaf，依用途選 `main.tex`、`proposal.tex` 或 `spine.tex` 為主檔，用 XeLaTeX 編譯，文獻用 Biber。請先確認字型上傳授權，以及雲端能否讀取兩套指定字型。本機安裝的字型不會隨 ZIP 上傳。

[scripts/build.sh](scripts/build.sh) 會跑完下列論文編譯流程，並檢查缺字、排版溢出和未解決的引用。手動執行時請自行查閱紀錄。編譯提案時把 `main` 換成 `proposal`，編譯書背時換成 `spine` 並略過 Biber。

~~~sh
mkdir -p output/pdf
xelatex -no-shell-escape -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=output/pdf main.tex
biber --input-directory output/pdf --output-directory output/pdf main
xelatex -no-shell-escape -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=output/pdf main.tex
xelatex -no-shell-escape -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=output/pdf main.tex
~~~

</details>

<details>
<summary>檢查未修改的範例 PDF</summary>

日常寫作不需要 Python。[量測腳本](scripts/verify_pdf.py) 會尋找範例中的特定文字，換成自己的論文後，請直接檢查實際排版。
要重現[範例量測結果](docs/validation-metrics.json)，先編譯三份原始範例。安裝 Python 3 後，依系統選一列，在專案資料夾[建立並啟用虛擬環境](https://docs.python.org/zh-tw/3/tutorial/venv.html)。

| 終端機 | 第一次建立 | 每次開新終端機後啟用 |
| --- | --- | --- |
| Windows Git Bash（Windows 版 Python） | `python -m venv tmp/venv` | `source tmp/venv/Scripts/activate` |
| macOS／Linux（Bash 或 Zsh） | `python3 -m venv tmp/venv` | `source tmp/venv/bin/activate` |

若建立環境時出錯，請依系統處理後再執行上表的啟用指令。

- **Windows Git Bash** 找不到 `python` 時，試試 `py -3 --version`。若能顯示 Python 3 版本，改用 `py -3 -m venv tmp/venv` 建立環境。
- **[Debian](https://packages.debian.org/stable/python3-venv)／[Ubuntu](https://packages.ubuntu.com/noble/python/python3-venv)** 使用系統預設的 Python 3 時，若提示缺少 `venv` 或 `ensurepip`，請先安裝 `python3-venv` 套件（有管理權限可執行 `sudo apt install python3-venv`），再重跑 `python3 -m venv tmp/venv`。

在同一個終端機執行 `python -c "import sys; print(sys.prefix != sys.base_prefix)"`。看到 `True` 再跑下列指令。若顯示 `False`，請先重新啟用上表的環境。

~~~sh
python -m pip install pdfplumber pypdf
python scripts/verify_pdf.py --report tmp/pdfs/metrics.json
~~~

若已安裝 Poppler，可獨立執行下列指令查看嵌入字型，並將每頁轉成 PNG 放在 `tmp/pdfs` 供目視檢查。

~~~sh
mkdir -p tmp/pdfs
pdffonts output/pdf/main.pdf
pdftoppm -scale-to 1250 -png output/pdf/main.pdf tmp/pdfs/main
~~~

</details>
