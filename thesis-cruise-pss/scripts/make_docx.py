import re, os
from docx import Document
from docx.shared import Pt, RGBColor, Cm
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

WS = r"C:\Users\15450\Documents\deepseek-harness\default-workspace"
MD = os.path.join(WS, "游船文化体验设计研究_文献分析.md")
OUT = os.path.join(WS, "游船文化体验设计研究_文献分析.docx")

BODY_FONT = "宋体"
HEAD_FONT = "黑体"


def set_run_font(run, name, size=None, bold=None, color=None):
    run.font.name = name
    rPr = run._element.get_or_add_rPr()
    rFonts = rPr.find(qn("w:rFonts"))
    if rFonts is None:
        rFonts = OxmlElement("w:rFonts")
        rPr.append(rFonts)
    rFonts.set(qn("w:ascii"), name)
    rFonts.set(qn("w:hAnsi"), name)
    rFonts.set(qn("w:eastAsia"), name)
    if size is not None:
        run.font.size = Pt(size)
    if bold is not None:
        run.font.bold = bold
    if color is not None:
        run.font.color.rgb = color


def add_inline(par, text, base_font=BODY_FONT, size=10.5):
    """handle **bold** inline"""
    for i, part in enumerate(re.split(r"(\*\*[^*]+\*\*)", text)):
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
# page setup: A4
sec = doc.sections[0]
sec.page_width = Cm(21.0)
sec.page_height = Cm(29.7)
sec.left_margin = Cm(2.6)
sec.right_margin = Cm(2.6)
sec.top_margin = Cm(2.4)
sec.bottom_margin = Cm(2.4)

# base style
st = doc.styles["Normal"]
st.font.name = BODY_FONT
st.font.size = Pt(10.5)
st._element.rPr.rFonts.set(qn("w:eastAsia"), BODY_FONT)
st.paragraph_format.space_after = Pt(4)
st.paragraph_format.line_spacing = 1.25

md = open(MD, encoding="utf-8").read().splitlines()

i = 0
while i < len(md):
    line = md[i].rstrip()
    stripped = line.strip()

    # table detection
    if stripped.startswith("|") and i + 1 < len(md) and re.match(r"^\|[\s:\-|]+\|$", md[i + 1].strip()):
        header = [c.strip() for c in stripped.strip("|").split("|")]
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
            cell = table.rows[0].cells[k]
            cell.text = ""
            p = cell.paragraphs[0]
            add_inline(p, h, HEAD_FONT, 9.5)
            for r in p.runs:
                r.font.bold = True
            shade(cell, "EDEDED")
        for row in rows:
            cells = table.add_row().cells
            for k in range(ncol):
                val = row[k] if k < len(row) else ""
                cells[k].text = ""
                p = cells[k].paragraphs[0]
                p.paragraph_format.space_after = Pt(2)
                add_inline(p, val, BODY_FONT, 9.5)
        doc.add_paragraph()
        i = j
        continue

    if stripped.startswith("```"):
        # code block
        buf = []
        j = i + 1
        while j < len(md) and not md[j].strip().startswith("```"):
            buf.append(md[j])
            j += 1
        p = doc.add_paragraph()
        p.paragraph_format.left_indent = Cm(0.4)
        p.paragraph_format.space_before = Pt(4)
        p.paragraph_format.space_after = Pt(6)
        r = p.add_run("\n".join(buf))
        set_run_font(r, "Consolas", 8.5)
        i = j + 1
        continue

    if stripped == "---":
        p = doc.add_paragraph()
        pPr = p._p.get_or_add_pPr()
        pbdr = OxmlElement("w:pBdr")
        bottom = OxmlElement("w:bottom")
        bottom.set(qn("w:val"), "single")
        bottom.set(qn("w:sz"), "6")
        bottom.set(qn("w:color"), "AAAAAA")
        pbdr.append(bottom)
        pPr.append(pbdr)
        i += 1
        continue

    if stripped.startswith("#### "):
        p = doc.add_paragraph()
        p.paragraph_format.space_before = Pt(8)
        add_inline(p, stripped[5:], HEAD_FONT, 11)
        for r in p.runs:
            r.font.bold = True
        i += 1
        continue
    if stripped.startswith("### "):
        p = doc.add_paragraph()
        p.paragraph_format.space_before = Pt(10)
        add_inline(p, stripped[4:], HEAD_FONT, 12)
        for r in p.runs:
            r.font.bold = True
        i += 1
        continue
    if stripped.startswith("## "):
        p = doc.add_paragraph()
        p.paragraph_format.space_before = Pt(14)
        p.paragraph_format.space_after = Pt(6)
        add_inline(p, stripped[3:], HEAD_FONT, 14)
        for r in p.runs:
            r.font.bold = True
            r.font.color.rgb = RGBColor(0x1F, 0x3B, 0x63)
        i += 1
        continue
    if stripped.startswith("# "):
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.space_after = Pt(10)
        add_inline(p, stripped[2:], HEAD_FONT, 18)
        for r in p.runs:
            r.font.bold = True
        i += 1
        continue

    if stripped.startswith("> "):
        p = doc.add_paragraph()
        p.paragraph_format.left_indent = Cm(0.6)
        add_inline(p, stripped[2:], BODY_FONT, 10.5)
        for r in p.runs:
            r.font.italic = True
        i += 1
        continue

    m = re.match(r"^(\d+)\.\s+(.*)$", stripped)
    if m and not stripped.startswith("|"):
        p = doc.add_paragraph()
        p.paragraph_format.left_indent = Cm(0.5)
        add_inline(p, f"{m.group(1)}. {m.group(2)}")
        i += 1
        continue

    if stripped.startswith("- ") or stripped.startswith("* "):
        p = doc.add_paragraph(style="List Bullet")
        p.paragraph_format.space_after = Pt(2)
        add_inline(p, stripped[2:])
        i += 1
        continue

    if not stripped:
        i += 1
        continue

    p = doc.add_paragraph()
    add_inline(p, stripped)
    i += 1

# --- ensure no line exceeds page width: rebuild nothing, just save
doc.save(OUT)
print("saved", OUT)
