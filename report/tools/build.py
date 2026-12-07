# Builds the project report PDF.
#  1. report.src.html -> report.html, inlining source files written as {{file:path}}
#  2. prints report.html to PDF with headless Edge (tools/cdp.mjs)
#  3. finds the page of every table-of-contents entry and prints again with the page numbers
# Usage: python build.py <report folder>
import html
import re
import subprocess
import sys
from pathlib import Path

import pymupdf

report = Path(sys.argv[1]).resolve()
project = report.parent
html_file = report / "report.html"
pdf_file = report / "SkillHub_Project_Report.pdf"


def inline(match):
    text = (project / match.group(1)).read_text(encoding="utf-8").rstrip()
    return html.escape(text, quote=False)


def render(source):
    html_file.write_text(source, encoding="utf-8")
    subprocess.run(["node", str(report / "tools" / "cdp.mjs"), "pdf", str(html_file), str(pdf_file)], check=True)


source = re.sub(r"\{\{file:([^}]+)\}\}", inline, (report / "report.src.html").read_text(encoding="utf-8"))

# give every heading and figure caption an id, so the table of contents can link to it
anchors = []


def add_id(m):
    anchor = f"a{len(anchors) + 1}"
    anchors.append((html.unescape(re.sub(r"<[^>]+>", "", m.group(2))).strip(), anchor))
    return f'<{m.group(1)} id="{anchor}">{m.group(2)}</{m.group(1)}>'


source = re.sub(r"<(h1|h2|figcaption)>(.*?)</\1>", add_id, source)


def anchor_of(title):
    key = "Figure 8 -" if title.startswith("Figures 8") else title
    for text, anchor in anchors:
        if text.startswith(key) and text != "Table of Contents":
            return anchor
    return ""


source = re.sub(r"<li><span>([^<]+)</span></li>",
                lambda m: f'<li><a href="#{anchor_of(html.unescape(m.group(1)))}"><span>{m.group(1)}</span></a></li>',
                source)
render(source)

# second pass: page numbers for the table of contents (skip the cover and contents pages)
doc = pymupdf.open(pdf_file)
lines = [(i + 1, line.strip()) for i in range(2, doc.page_count) for line in doc[i].get_text().splitlines()]
doc.close()


def page_of(title):
    key = "Figure 8 -" if title.startswith("Figures 8") else title
    for page, line in lines:
        if line.startswith(key):
            return str(page)
    return ""


source = re.sub(r'(<li><a href="#a\d+"><span>)([^<]+)(</span>)',
                lambda m: f"{m.group(1)}{m.group(2)}{m.group(3)}<span>{page_of(html.unescape(m.group(2)))}</span>",
                source)
render(source)
