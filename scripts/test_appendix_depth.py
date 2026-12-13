"""Check the printed TOC and PDF bookmarks at each supported appendix depth."""

from pathlib import Path
import re
import subprocess
import tempfile
import unittest

import pdfplumber
from pypdf import PdfReader

ROOT = Path(__file__).resolve().parents[1]
FIXTURE = r"""
\def\ThesisMode{proposal}
\documentclass{ccu-thesis}
\setcounter{tocdepth}{DEPTH}
\begin{document}
\ccufrontmatter
\ccuappendices
\input{chapters/appendices.tex}
\end{document}
"""


def bookmarks(items, depth=0):
    for item in items:
        if isinstance(item, list):
            yield from bookmarks(item, depth + 1)
        else:
            yield depth, re.sub(r"\s+", "", item.title)


class AppendixDepthTest(unittest.TestCase):
    def test_depth(self):
        for depth in (0, 1, 2):
            with self.subTest(tocdepth=depth), tempfile.TemporaryDirectory() as tmp:
                source = Path(tmp) / "depth.tex"
                source.write_text(FIXTURE.replace("DEPTH", str(depth)), encoding="utf-8")
                for _ in range(2):  # The second pass reads the TOC.
                    result = subprocess.run(
                        ["xelatex", "-no-shell-escape", "-interaction=nonstopmode", "-halt-on-error",
                         f"-output-directory={tmp}", str(source)],
                        cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
                    )
                    self.assertEqual(result.returncode, 0, result.stdout[-2000:])

                pdf = source.with_suffix(".pdf")
                with pdfplumber.open(pdf) as doc:
                    rows = doc.pages[0].extract_text_lines()
                    printed = [re.sub(r"\s+", "", row["text"]).split("..")[0] for row in rows]
                outline = list(bookmarks(PdfReader(pdf).outline))
                expected = [(0, "附錄"), (1, "附錄A：補充推導（佔位資料）"),
                            (2, "A.1樣本變異數"), (3, "A.1.1樣本標準差"),
                            (1, "附錄B：補充資料（佔位資料）"), (2, "B.1標準化分數")]
                visible = [(level, title) for level, title in expected if level <= depth + 1]
                self.assertEqual(outline[outline.index((0, "附錄")):], visible)
                self.assertEqual(printed[printed.index("附錄"):-1], [title for _, title in visible])


if __name__ == "__main__":
    unittest.main()
