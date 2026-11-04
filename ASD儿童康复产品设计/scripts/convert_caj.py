"""把知网 CAJ/KDH 转成可读 PDF（本项目实际使用的方案）。

知网 CAJ 有 4 种内部结构，需分别处理：

1. `%PDF-` 头              —— 本身就是 PDF，直接读。
2. `CAJ\\0\\x01\\0\\x02` 容器 —— 文件内部保存了完整的 PDF 对象图（N 0 obj ... endobj），
   但缺少 xref/trailer，且**没有 `/Catalog` 根对象**、`/Pages` 树也不完整。
   做法：抽出全部对象 → 扫描所有 `/Type /Page` → 合成一个包含全部页面的 `/Pages`
   根与 `/Catalog` → 生成 xref 与 trailer → 交由 PyMuPDF 读取（必要时 repair）。
   校验：合成页数应等于 `/Type /Pages` 对象声明的 `/Count`。
3. `KDH 2.00` 头            —— 跳过前 254 字节，用口令 FZHMEI 循环 XOR 解密，
   截取至 `%%EOF`，再用 PyMuPDF repair 修复 xref。
4. 其它（TEB 等）           —— 本方案不覆盖。

用法:
    python convert_caj.py <输入.caj> <输出目录> [更多文件...]

依赖: pymupdf
"""
import os, re, struct, sys

import pymupdf

KDH_PASS = b"FZHMEI"
OBJ_RE = re.compile(rb"(?<![0-9])(\d+)\s+0\s+obj\b")
PAGE_RE = re.compile(rb"/Type\s*/Page(?![s])")
COUNT_RE = re.compile(rb"/Type\s*/Pages[^>]*?/Count\s+(\d+)")


def extract_objects(data):
    objs = {}
    for m in OBJ_RE.finditer(data):
        num = int(m.group(1))
        end = data.find(b"endobj", m.end())
        if end > 0:
            blob = data[m.start():end + 6]
            if num not in objs or len(blob) > len(objs[num]):
                objs[num] = blob
    return objs


def declared_page_count(data):
    counts = [int(x) for x in COUNT_RE.findall(data)]
    return max(counts) if counts else None


def build_from_container(data):
    """CAJ 容器 -> PDF 字节；返回 (pdf_bytes, 对象数, 合成页数, 声明页数)"""
    objs = extract_objects(data)
    if not objs:
        raise ValueError("未找到 PDF 对象")
    page_ids = sorted(n for n, v in objs.items() if PAGE_RE.search(v))
    if not page_ids:
        raise ValueError("未找到 /Type /Page 对象")

    maxid = max(max(objs), max(page_ids))
    pages_root, catalog = maxid + 1, maxid + 2

    body = bytearray(b"%PDF-1.4\n%\xe2\xe3\xcf\xd3\n")
    offsets = {}

    def write(num, blob):
        offsets[num] = len(body)
        body.extend(blob if blob.endswith(b"endobj") else blob + b"\nendobj")
        body.extend(b"\n")

    for num in sorted(objs):
        write(num, objs[num].rstrip())

    kids = b" ".join(b"%d 0 R" % p for p in page_ids)
    write(pages_root, b"%d 0 obj\n<</Type /Pages /Count %d /Kids [%s]>>" % (pages_root, len(page_ids), kids))
    write(catalog, b"%d 0 obj\n<</Type /Catalog /Pages %d 0 R>>" % (catalog, pages_root))

    xref_pos = len(body)
    n_total = catalog + 1
    body += b"xref\n0 %d\n0000000000 65535 f \n" % n_total
    for i in range(1, n_total):
        body += (b"%010d 00000 n \n" % offsets[i]) if i in offsets else b"0000000000 65535 f \n"
    body += b"trailer\n<</Size %d /Root %d 0 R>>\nstartxref\n%d\n%%%%EOF\n" % (n_total, catalog, xref_pos)
    return bytes(body), len(objs), len(page_ids), declared_page_count(data)


def build_from_kdh(data):
    body = data[254:]
    dec = bytes(b ^ KDH_PASS[i % len(KDH_PASS)] for i, b in enumerate(body))
    eof = dec.rfind(b"%%EOF")
    if eof < 0:
        raise ValueError("解密后未找到 %%EOF")
    return dec[:eof + 5]


def convert(src, outdir):
    name = os.path.basename(src)
    data = open(src, "rb").read()
    os.makedirs(outdir, exist_ok=True)
    dst = os.path.join(outdir, os.path.splitext(name)[0] + ".pdf")

    if data[:4] == b"%PDF":
        blob, note = data, "已是PDF"
    elif data[:3] == b"CAJ":
        blob, nobj, npage, declared = build_from_container(data)
        note = f"CAJ容器 对象{nobj} 合成页{npage}"
        if declared:
            note += f" 声明页{declared}" + ("（一致）" if declared == npage else "（不一致！）")
    elif data[:3] == b"KDH":
        blob, note = build_from_kdh(data), "KDH解密"
    else:
        return f"{name[:44]:46s} 未知格式 {data[:8]!r}"

    raw = dst + ".raw"
    with open(raw, "wb") as f:
        f.write(blob)
    try:
        doc = pymupdf.open(raw)
        pages = doc.page_count
        txt = "".join(doc[i].get_text() for i in range(pages))
        cjk = len(re.findall(r"[\u4e00-\u9fff]", txt))
        doc.save(dst, garbage=3, deflate=True)
        doc.close()
        os.remove(raw)
        return f"{name[:44]:46s} {note:38s} -> {pages:4d} 页  CJK {cjk:6d}"
    except Exception as e:
        return f"{name[:44]:46s} {note} 失败: {type(e).__name__} {str(e)[:60]}"


if __name__ == "__main__":
    if len(sys.argv) < 3:
        raise SystemExit(__doc__)
    outdir = sys.argv[2]
    for s in sys.argv[1:2]:
        print(convert(s, outdir))
    for s in sys.argv[3:]:
        print(convert(s, outdir))
