import re, os, sys
from docx import Document
from docx.shared import Pt, RGBColor, Cm
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

WS = r"C:\Users\15450\Documents\deepseek-harness\default-workspace\lit-cruise-6"
MD = os.path.join(WS, "游船设计六篇文献分析_内容提要与逻辑脉络.md")
OUT = os.path.join(WS, "游船设计六篇文献分析_内容提要与逻辑脉络.docx")

BODY_FONT = "宋体"
HEAD_FONT = "黑体"


def set_run_font(run, name, size=None, bold=None):
    run.font.name = name
    rPr = run._element.get_or_add_rPr()
    rFonts = rPr.find(qn("w:rFonts"))
    if rFonts is None:
        rFonts = OxmlElement("w:rFonts")
        rPr.append(rFonts)
    for a in ("w:ascii", "w:hAnsi", "w:eastAsia"):
        rFonts.set(qn(a), name)
    if size is not None:
        run.font.size = Pt(size)
    if bold is not None:
        run.font.bold = bold


def add_inline(par, text, base_font=BODY_FONT, size=10.5):
    for part in re.split(r"(\*\*[^*]+\*\*)", text):
        if not part:
            continue
        if part.startswith("**") and part.endswith("**"):
            r = par.add_run(part[2:-2])
            set_run_font(r, base_font, size, bold=True)
        else:
            r = par.add_run(part)
            set_run_font(r, base_font, size, bold=False)


def shade(cell, hexcolor):
    tcPr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement("w:shd")
    shd.set(qn("w:val"), "clear")
    shd.set(qn("w:fill"), hexcolor)
    tcPr.append(shd)


doc = Document()
sec = doc.sections[0]
sec.page_width = Cm(21.0)
sec.page_height = Cm(29.7)
sec.left_margin = Cm(2.2)
sec.right_margin = Cm(2.2)
sec.top_margin = Cm(2.2)
sec.bottom_margin = Cm(2.2)

st = doc.styles["Normal"]
st.font.name = BODY_FONT
st.font.size = Pt(10)
st._element.rPr.rFonts.set(qn("w:eastAsia"), BODY_FONT)
st.paragraph_format.space_after = Pt(3)
st.paragraph_format.line_spacing = 1.2

md = open(MD, encoding="utf-8").read().splitlines()
i = 0
while i < len(md):
    line = md[i].rstrip()
    s = line.strip()

    if s.startswith("|") and i + 1 < len(md) and re.match(r"^\|[\s:\-|]+\|$", md[i + 1].strip()):
        header = [c.strip() for c in s.strip("|").split("|")]
        rows = []
        j = i + 2
        while j < len(md) and md[j].strip().startswith("|"):
            rows.append([c.strip() for c in md[j].strip().strip("|").split("|")])
            j += 1
        ncol = len(header)
        table = doc.add_table(rows=1, cols=ncol)
        table.style = "Table Grid"
        table.autofit = True
        for k, h in enumerate(header):
            c = table.rows[0].cells[k]
            c.text = ""
            p = c.paragraphs[0]
            p.paragraph_format.space_after = Pt(1)
            add_inline(p, h, HEAD_FONT, 8.5)
            for r in p.runs:
                r.font.bold = True
            shade(c, "EAEAEA")
        for row in rows:
            cells = table.add_row().cells
            for k in range(ncol):
                cells[k].text = ""
                p = cells[k].paragraphs[0]
                p.paragraph_format.space_after = Pt(1)
                add_inline(p, row[k] if k < len(row) else "", BODY_FONT, 8.5)
        doc.add_paragraph()
        i = j
        continue

    if s.startswith("```"):
        buf = []
        j = i + 1
        while j < len(md) and not md[j].strip().startswith("```"):
            buf.append(md[j])
            j += 1
        p = doc.add_paragraph()
        p.paragraph_format.left_indent = Cm(0.35)
        p.paragraph_format.space_before = Pt(3)
        p.paragraph_format.space_after = Pt(5)
        r = p.add_run("\n".join(buf))
        set_run_font(r, "Consolas", 8)
        i = j + 1
        continue

    if s == "---":
        p = doc.add_paragraph()
        pPr = p._p.get_or_add_pPr()
        pbdr = OxmlElement("w:pBdr")
        b = OxmlElement("w:bottom")
        b.set(qn("w:val"), "single"); b.set(qn("w:sz"), "6"); b.set(qn("w:color"), "AAAAAA")
        pbdr.append(b); pPr.append(pbdr)
        i += 1
        continue

    if s.startswith("#### "):
        p = doc.add_paragraph()
        p.paragraph_format.space_before = Pt(6)
        add_inline(p, s[5:], HEAD_FONT, 10.5)
        for r in p.runs: r.font.bold = True
        i += 1; continue
    if s.startswith("### "):
        p = doc.add_paragraph()
        p.paragraph_format.space_before = Pt(8)
        add_inline(p, s[4:], HEAD_FONT, 11.5)
        for r in p.runs: r.font.bold = True
        i += 1; continue
    if s.startswith("## "):
        p = doc.add_paragraph()
        p.paragraph_format.space_before = Pt(12)
        p.paragraph_format.space_after = Pt(5)
        add_inline(p, s[3:], HEAD_FONT, 13.5)
        for r in p.runs:
            r.font.bold = True
            r.font.color.rgb = RGBColor(0x1F, 0x3B, 0x63)
        i += 1; continue
    if s.startswith("# "):
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.space_after = Pt(8)
        add_inline(p, s[2:], HEAD_FONT, 17)
        for r in p.runs: r.font.bold = True
        i += 1; continue

    if s.startswith("> "):
        p = doc.add_paragraph()
        p.paragraph_format.left_indent = Cm(0.5)
        add_inline(p, s[2:], BODY_FONT, 9.5)
        for r in p.runs: r.font.italic = True
        i += 1; continue

    m = re.match(r"^(\d+)\.\s+(.*)$", s)
    if m:
        p = doc.add_paragraph()
        p.paragraph_format.left_indent = Cm(0.45)
        add_inline(p, f"{m.group(1)}. {m.group(2)}")
        i += 1; continue

    if s.startswith("- ") or s.startswith("* "):
        p = doc.add_paragraph(style="List Bullet")
        p.paragraph_format.space_after = Pt(1.5)
        add_inline(p, s[2:])
        i += 1; continue

    if not s:
        i += 1; continue

    p = doc.add_paragraph()
    add_inline(p, s)
    i += 1

doc.save(OUT)
print("saved", OUT)
