import os, re, sys
from pypdf import PdfReader

SRC = r"C:\Users\15450\Desktop\文献"
OUT = r"C:\Users\15450\Documents\deepseek-harness\default-workspace\lit-cruise-6\texts"
os.makedirs(OUT, exist_ok=True)

# 用法: python extract_lit.py          -> 提取全部
#       python extract_lit.py <pdf路径> <输出txt路径>
FILES = {
    "王同歌_场所记忆营造": "分解·重构：内河湖游船外观的场所记忆营造_王同歌.pdf",
    "徐俊辉_文化基因转译": "会通河段文化基因转译与游船设计应用_徐俊辉.pdf",
    "孙志勇_视觉认知实验": "基于视觉认知实验的游船造型特征研究_孙志勇.pdf",
    "詹璐阳_在地文化策略": "基于在地文化的河湖型游船设计策略研究_詹璐阳.pdf",
    "侯懿轩_自动泊船系统": "景区游船自动泊船系统设计_侯懿轩.pdf",
    "李宁_晚明文人审美": "晚明时期江南游船设计中的文人审美研究_李宁.pdf",
}


def extract(pdf_path, out_path):
    r = PdfReader(pdf_path)
    parts = []
    for i, p in enumerate(r.pages):
        try:
            t = p.extract_text() or ""
        except Exception as e:
            t = f"[[ERR {e}]]"
        parts.append(f"\n===== PAGE {i+1} =====\n{t}")
    txt = "".join(parts)
    with open(out_path, "w", encoding="utf-8") as f:
        f.write(txt)
    return len(r.pages), len(txt), len(re.findall(r"[\u4e00-\u9fff]", txt))


if len(sys.argv) >= 3:
    n, c, k = extract(sys.argv[1], sys.argv[2])
    print(f"pages={n} chars={c} cjk={k}")
else:
    total_pages = 0
    for tag, fn in FILES.items():
        pages, chars, cjk = extract(os.path.join(SRC, fn), os.path.join(OUT, f"{tag}.txt"))
        total_pages += pages
        print(f"{tag:22s} pages={pages:4d} chars={chars:7d} cjk={cjk:6d}")
    print(f"TOTAL pages={total_pages}")
