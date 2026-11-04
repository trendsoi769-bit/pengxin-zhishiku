"""批量抽取 16 份 ASD 文献的文本。

优先使用 convert_caj.py 转换得到的 PDF（converted_pdf/），
其余直接从原始 PDF 抽取。输出到 texts/，并打印页数/字数统计。

用法:
    python extract_asd.py <原始PDF目录> <已转换PDF目录> <输出目录>
"""
import os, re, sys
import pymupdf

TARGETS = [
    "创意美术治疗对孤独症儿童的情绪表达的干预治疗研究_张羽",
    "孤独症儿童异常感觉反应干预教具设计研究_安泊瑜",
    "基于联觉理论的孤独症儿童康复教育产品设计研究_颜茹",
    "基于劝导式设计的学龄前儿童玩教具产品设计研究_马云琦",
    "基于社交引导的孤独症儿童产品设计研究_孙嘉楠",
    "基于实体交互技术的孤独症儿童干预产品设计研究_柴雅晴",
    "基于行为引导的儿童玩具产品设计研究_江家瑜",
    "教育戏剧干预孤独症儿童社交技能的研究进展_朋文媛",
    "轻度低龄的自闭症儿童家庭干预产品设计研究_陈家托",
    "轻度自闭症儿童社交障碍的早期干预辅助训练产品设计研究_吕桢桢",
    "视觉提示策略提升孤独症学生课堂适应行为的干预研究_曾美玲",
    "学龄前儿童亲社会行为培养的产品设计研究_朱晚琼",
    "幼龄轻度ASD儿童康复训练产品设计研究_皮科",
    "自闭症谱系障碍儿童的自我认知发展特点及神经机制研究_王弋戈",
    "3～6岁儿童心理旋转能力的发展研究_刘秀环",
]


def run(src_pdf, conv_pdf, outdir):
    os.makedirs(outdir, exist_ok=True)
    rows = []
    for tag in TARGETS:
        path = None
        for d in (conv_pdf, src_pdf):
            cand = os.path.join(d, tag + ".pdf")
            if os.path.exists(cand):
                path, where = cand, os.path.basename(d)
                break
        if not path:
            rows.append((tag, None, None, None, "未找到"))
            continue
        try:
            doc = pymupdf.open(path)
            parts = [f"\n===== PAGE {i+1} =====\n" + (doc[i].get_text() or "")
                     for i in range(doc.page_count)]
            pages = doc.page_count
            doc.close()
        except Exception as e:
            rows.append((tag, None, None, None, f"ERR {type(e).__name__}"))
            continue
        txt = "".join(parts)
        cjk = len(re.findall(r"[\u4e00-\u9fff]", txt))
        with open(os.path.join(outdir, tag + ".txt"), "w", encoding="utf-8") as f:
            f.write(txt)
        rows.append((tag, pages, len(txt), cjk, where))

    print(f"{'文献':50s} {'页数':>5s} {'字符':>8s} {'CJK':>7s}  来源")
    for tag, pages, chars, cjk, src in rows:
        if pages is None:
            print(f"{tag[:48]:50s} {'-':>5s} {'-':>8s} {'-':>7s}  {src}")
        else:
            print(f"{tag[:48]:50s} {pages:5d} {chars:8d} {cjk:7d}  {src}")
    ok = [r for r in rows if r[1]]
    print(f"\n合计: {len(ok)} 篇, {sum(r[1] for r in ok)} 页, CJK {sum(r[3] for r in ok):,} 字")


if __name__ == "__main__":
    if len(sys.argv) < 4:
        raise SystemExit(__doc__)
    run(sys.argv[1], sys.argv[2], sys.argv[3])
