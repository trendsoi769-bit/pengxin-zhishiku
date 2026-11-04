import re, os
from docx import Document
from docx.shared import Pt, RGBColor, Cm
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

WS = r"C:\Users\15450\Documents\deepseek-harness\default-workspace\ASD儿童康复产品设计"
MD = os.path.join(WS, "ASD儿童康复产品设计_15篇文献分析与逻辑脉络.md")
OUT = os.path.join(WS, "ASD儿童康复产品设计_15篇文献分析与逻辑脉络.docx")

BODY, HEAD = "宋体", "黑体"


def font(run, name, size=None, bold=None):
    run.font.name = name
    rPr = run._element.get_or_add_rPr()
    rf = rPr.find(qn("w:rFonts"))
    if rf is None:
        rf = OxmlElement("w:rFonts"); rPr.append(rf)
    for a in ("w:ascii", "w:hAnsi", "w:eastAsia"):
        rf.set(qn(a), name)
    if size is not None: run.font.size = Pt(size)
    if bold is not None: run.font.bold = bold


def inline(par, text, base=BODY, size=10):
    for part in re.split(r"(\*\*[^*]+\*\*)", text):
        if not part: continue
        if part.startswith("**") and part.endswith("**"):
            r = par.add_run(part[2:-2]); font(r, base, size, True)
        else:
            r = par.add_run(part); font(r, base, size, False)


def shade(cell, color):
    tcPr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement("w:shd"); shd.set(qn("w:val"), "clear"); shd.set(qn("w:fill"), color)
    tcPr.append(shd)


doc = Document()
sec = doc.sections[0]
sec.page_width, sec.page_height = Cm(21.0), Cm(29.7)
sec.left_margin = sec.right_margin = Cm(2.0)
sec.top_margin = sec.bottom_margin = Cm(2.0)
st = doc.styles["Normal"]
st.font.name = BODY; st.font.size = Pt(10)
st._element.rPr.rFonts.set(qn("w:eastAsia"), BODY)
st.paragraph_format.space_after = Pt(3)
st.paragraph_format.line_spacing = 1.2

md = open(MD, encoding="utf-8").read().splitlines()
i = 0
while i < len(md):
    s = md[i].strip()

    if s.startswith("|") and i + 1 < len(md) and re.match(r"^\|[\s:\-|]+\|$", md[i + 1].strip()):
        header = [c.strip() for c in s.strip("|").split("|")]
        rows, j = [], i + 2
        while j < len(md) and md[j].strip().startswith("|"):
            rows.append([c.strip() for c in md[j].strip().strip("|").split("|")]); j += 1
        n = len(header)
        t = doc.add_table(rows=1, cols=n); t.style = "Table Grid"; t.autofit = True
        for k, h in enumerate(header):
            c = t.rows[0].cells[k]; c.text = ""
            p = c.paragraphs[0]; p.paragraph_format.space_after = Pt(1)
            inline(p, h, HEAD, 8.5)
            for r in p.runs: r.font.bold = True
            shade(c, "EAEAEA")
        for row in rows:
            cells = t.add_row().cells
            for k in range(n):
                cells[k].text = ""
                p = cells[k].paragraphs[0]; p.paragraph_format.space_after = Pt(1)
                inline(p, row[k] if k < len(row) else "", BODY, 8.5)
        doc.add_paragraph(); i = j; continue

    if s.startswith("```"):
        buf, j = [], i + 1
        while j < len(md) and not md[j].strip().startswith("```"):
            buf.append(md[j]); j += 1
        p = doc.add_paragraph()
        p.paragraph_format.left_indent = Cm(0.3)
        p.paragraph_format.space_before = Pt(3); p.paragraph_format.space_after = Pt(5)
        r = p.add_run("\n".join(buf)); font(r, "Consolas", 8)
        i = j + 1; continue

    if s == "---":
        p = doc.add_paragraph(); pPr = p._p.get_or_add_pPr()
        pbdr = OxmlElement("w:pBdr"); b = OxmlElement("w:bottom")
        b.set(qn("w:val"), "single"); b.set(qn("w:sz"), "6"); b.set(qn("w:color"), "AAAAAA")
        pbdr.append(b); pPr.append(pbdr); i += 1; continue

    for pre, lvl, size, color in (("#### ", 4, 10.5, None), ("### ", 3, 11.5, None),
                                  ("## ", 2, 13.5, RGBColor(0x1F, 0x3B, 0x63)), ("# ", 1, 16, None)):
        if s.startswith(pre):
            p = doc.add_paragraph()
            if lvl == 1:
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER; p.paragraph_format.space_after = Pt(8)
            elif lvl == 2:
                p.paragraph_format.space_before = Pt(12); p.paragraph_format.space_after = Pt(5)
            else:
                p.paragraph_format.space_before = Pt(7)
            inline(p, s[len(pre):], HEAD, size)
            for r in p.runs:
                r.font.bold = True
                if color is not None: r.font.color.rgb = color
            break
    else:
        if s.startswith("> "):
            p = doc.add_paragraph(); p.paragraph_format.left_indent = Cm(0.4)
            inline(p, s[2:], BODY, 9.5)
            for r in p.runs: r.font.italic = True
        elif re.match(r"^\d+\.\s+", s):
            p = doc.add_paragraph(); p.paragraph_format.left_indent = Cm(0.45)
            inline(p, s)
        elif s.startswith("- ") or s.startswith("* "):
            p = doc.add_paragraph(style="List Bullet"); p.paragraph_format.space_after = Pt(1.5)
            inline(p, s[2:])
        elif s:
            p = doc.add_paragraph(); inline(p, s)
    i += 1

doc.save(OUT)
print("saved", OUT)
