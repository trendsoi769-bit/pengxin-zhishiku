import re, os, sys
from pypdf import PdfReader
from pypdf.generic import IndirectObject

SRC = r"C:\Users\15450\Desktop\文献\产品服务系统视角下的游船文化体验设计研究_唐依璠.pdf"
OUT = r"C:\Users\15450\Documents\deepseek-harness\default-workspace\thesis_clean.txt"

# ---------------- CMap ----------------
bfchar_re = re.compile(rb"beginbfchar(.*?)endbfchar", re.S)
bfrange_re = re.compile(rb"beginbfrange(.*?)endbfrange", re.S)
hex_re = re.compile(rb"<([0-9A-Fa-f]+)>")

def parse_cmap(data: bytes):
    m = {}
    for blk in bfchar_re.findall(data):
        toks = hex_re.findall(blk)
        for i in range(0, len(toks) - 1, 2):
            try:
                m[int(toks[i], 16)] = bytes.fromhex(toks[i + 1].decode()).decode("utf-16-be", "replace")
            except Exception:
                pass
    for blk in bfrange_re.findall(data):
        toks = list(re.finditer(rb"<([0-9A-Fa-f]+)>|\[(.*?)\]", blk, re.S))
        i = 0
        while i + 2 < len(toks) + 1 and i + 2 <= len(toks) - 1 + 1:
            if i + 2 >= len(toks) + 0 and i + 2 > len(toks) - 1:
                break
            try:
                lo = int(toks[i].group(1), 16); hi = int(toks[i + 1].group(1), 16)
            except Exception:
                break
            third = toks[i + 2]
            if third.group(2) is not None:
                vals = [bytes.fromhex(a.decode()).decode("utf-16-be", "replace") for a in hex_re.findall(third.group(2))]
                for k, v in enumerate(vals):
                    m[lo + k] = v
            else:
                b = bytes.fromhex(third.group(1).decode())
                start = int.from_bytes(b, "big")
                for k in range(hi - lo + 1):
                    m[lo + k] = (start + k).to_bytes(len(b), "big").decode("utf-16-be", "replace")
            i += 3
    return m


def font_info(fontdict, cache):
    out = {}
    if not fontdict:
        return out
    for name, ref in fontdict.get_object().items():
        key = (ref.idnum, ref.generation) if isinstance(ref, IndirectObject) else id(ref)
        if key not in cache:
            o = ref.get_object()
            cmap, two = {}, str(o.get("/Subtype")) == "/Type0"
            tu = o.get("/ToUnicode")
            if tu is None and two:
                df = o.get("/DescendantFonts")
                if df:
                    tu = df[0].get_object().get("/ToUnicode")
            if tu is not None:
                try:
                    cmap = parse_cmap(tu.get_object().get_data())
                except Exception:
                    cmap = {}
            cache[key] = (cmap, two)
        out[str(name)] = cache[key]
    return out


# ---------------- tokenizer ----------------
TOKEN_RE = re.compile(
    rb"""
    (?P<str>\((?:\\.|[^\\()]|\((?:\\.|[^\\()])*\))*\))
  | (?P<hex><[0-9A-Fa-f\s]*>)
  | (?P<name>/[^\s/\[\]<>(){}%]*)
  | (?P<num>[+-]?(?:\d+\.?\d*|\.\d+))
  | (?P<arr>[\[\]])
  | (?P<op>[A-Za-z'"*][A-Za-z0-9'"*]*)
  | (?P<ws>\s+)
  | (?P<other>.)
    """, re.X | re.S)

ESCAPES = {0x6E: 10, 0x72: 13, 0x74: 9, 0x62: 8, 0x66: 12,
           0x28: 0x28, 0x29: 0x29, 0x5C: 0x5C}

RAW_MODE = False

def unescape(s: bytes) -> bytes:
    out = bytearray(); i = 0
    while i < len(s):
        c = s[i]
        if c == 0x5C and i + 1 < len(s):
            n = s[i + 1]
            if n in ESCAPES:
                out.append(ESCAPES[n]); i += 2; continue
            if 0x30 <= n <= 0x37:
                j = i + 1; d = b""
                while j < len(s) and len(d) < 3 and 0x30 <= s[j] <= 0x37:
                    d += bytes([s[j]]); j += 1
                out.append(int(d, 8) & 0xFF); i = j; continue
            if n in (10, 13):
                i += 2; continue
            out.append(n); i += 2; continue
        out.append(c); i += 1
    return bytes(out)


class Piece:
    __slots__ = ("x", "y", "size", "text", "rx", "ry")
    def __init__(self, x, y, size, text, rx=0.0, ry=0.0):
        self.x, self.y, self.size, self.text = x, y, size, text
        self.rx, self.ry = rx, ry


def decode_stream(data, fonts, xobjects, cache, fx=0.0, fy=0.0, depth=0):
    pieces = []
    if depth > 8:
        return pieces

    # tokenize
    toks = []
    for mt in TOKEN_RE.finditer(data):
        k = mt.lastgroup
        if k == "ws":
            continue
        toks.append((k, mt.group(0)))

    tm = [1.0, 0, 0, 1.0, 0.0, 0.0]
    tlm = list(tm)
    fsize = 10.0
    leading = 0.0
    charspace = wordspace = 0.0
    hscale = 1.0
    cur = None  # (cmap, two)
    ctm = [1.0, 0, 0, 1.0, 0.0, 0.0]
    gs = []      # graphics stack
    render_mode = 0

    operands = []
    for kind, raw in toks:
        if kind != "op":
            operands.append((kind, raw))
            continue
        op = raw.decode("latin-1")
        # ---- helpers
        def nums(n):
            vals = []
            for k, t in operands[-n:]:
                if k == "num":
                    try: vals.append(float(t))
                    except Exception: vals.append(0.0)
                else:
                    vals.append(0.0)
            return vals
        try:
            if op == "BT":
                tm = [1.0, 0, 0, 1.0, 0.0, 0.0]; tlm = list(tm)
            elif op == "q":
                gs.append((list(ctm), list(tm), list(tlm), fsize, leading, charspace, wordspace, hscale, cur, render_mode))
            elif op == "Q":
                if gs:
                    (ctm, tm, tlm, fsize, leading, charspace, wordspace, hscale, cur, render_mode) = gs.pop()
            elif op == "cm" and len(operands) >= 6:
                v = nums(6)
                a, b, c, d, e, f = v
                ctm = [a*ctm[0]+b*ctm[2], a*ctm[1]+b*ctm[3],
                       c*ctm[0]+d*ctm[2], c*ctm[1]+d*ctm[3],
                       e*ctm[0]+f*ctm[2]+ctm[4], e*ctm[1]+f*ctm[3]+ctm[5]]
            elif op == "Tr" and operands:
                try: render_mode = int(float(operands[-1][1]))
                except Exception: pass
            elif op == "Tf" and len(operands) >= 2:
                try: fsize = float(operands[-1][1])
                except Exception: pass
                if operands[-2][0] == "name":
                    cur = fonts.get(operands[-2][1].decode("latin-1"))
            elif op == "Tm" and len(operands) >= 6:
                tm = nums(6); tlm = list(tm)
            elif op in ("Td", "TD") and len(operands) >= 2:
                tx, ty = nums(2)
                if op == "TD":
                    leading = -ty
                tlm[4] += tx * tlm[0] + ty * tlm[2]
                tlm[5] += tx * tlm[1] + ty * tlm[3]
                tm = list(tlm)
            elif op == "T*":
                tlm[4] += -leading * tlm[2]; tlm[5] += -leading * tlm[3]; tm = list(tlm)
            elif op == "TL" and operands:
                try: leading = float(operands[-1][1])
                except Exception: pass
            elif op == "Tc" and operands:
                try: charspace = float(operands[-1][1])
                except Exception: pass
            elif op == "Tw" and operands:
                try: wordspace = float(operands[-1][1])
                except Exception: pass
            elif op == "Tz" and operands:
                try: hscale = float(operands[-1][1]) / 100.0
                except Exception: pass
            elif op in ("Tj", "TJ", "'", '"'):
                if op in ("'", '"'):
                    tlm[4] += -leading * tlm[2]; tlm[5] += -leading * tlm[3]; tm = list(tlm)
                if cur is not None and render_mode != 3:
                    cmap, two = cur
                    chunks = []
                    if op == "TJ":
                        for k, t in operands:
                            if k == "str": chunks.append(("s", t[1:-1]))
                            elif k == "hex": chunks.append(("h", t[1:-1]))
                            elif k == "num": chunks.append(("n", t))
                    else:
                        for k, t in operands:
                            if k == "str": chunks.append(("s", t[1:-1]))
                            elif k == "hex": chunks.append(("h", t[1:-1]))
                    text = []
                    for k, t in chunks:
                        if k == "s":
                            rb_ = unescape(t)
                        elif k == "h":
                            h = re.sub(rb"\s", b"", t)
                            if len(h) % 2: h += b"0"
                            rb_ = bytes.fromhex(h.decode("ascii"))
                        else:
                            continue
                        if two:
                            codes = [int.from_bytes(rb_[j:j+2], "big") for j in range(0, len(rb_)-1, 2)]
                        else:
                            codes = list(rb_)
                        for c in codes:
                            ch = cmap.get(c)
                            text.append(ch if ch is not None else ("\uFFFD" if c >= 32 else ""))
                    s = "".join(text)
                    if s:
                        # apply text matrix + ctm to get device coords
                        dx = tm[4]*ctm[0] + tm[5]*ctm[2] + ctm[4] + fx
                        dy = tm[4]*ctm[1] + tm[5]*ctm[3] + ctm[5] + fy
                        x = dx
                        y = dy if not RAW_MODE else tm[5] + fy
                        size = abs(fsize * (tm[0]*ctm[0] + tm[1]*ctm[2])) or abs(fsize * ctm[0]) or fsize
                        pieces.append(Piece(x, y, size, s, dx, dy))
            elif op == "Do" and operands and operands[-1][0] == "name":
                nm = operands[-1][1].decode("latin-1")
                ref = xobjects.get(nm)
                if ref is not None:
                    o = ref.get_object()
                    if str(o.get("/Subtype")) == "/Form":
                        sres = o.get("/Resources")
                        sfonts, sxo = fonts, {}
                        mtx = o.get("/Matrix")
                        nfx, nfy = fx, fy
                        if mtx is not None:
                            m = [float(v) for v in mtx]
                            nfx = fx + m[4]*ctm[0] + m[5]*ctm[2]
                            nfy = fy + m[4]*ctm[1] + m[5]*ctm[3]
                        if sres is not None:
                            sres = sres.get_object()
                            sfonts = dict(fonts); sfonts.update(font_info(sres.get("/Font"), cache))
                            xo2 = sres.get("/XObject")
                            if xo2: sxo = xo2.get_object()
                        pieces += decode_stream(o.get_data(), sfonts, sxo, cache, nfx, nfy, depth+1)
        except Exception as e:
            pass
        operands = []
    return pieces


def main():
    r = PdfReader(SRC)
    cache = {}
    out = []
    for pno in range(len(r.pages)):
        page = r.pages[pno]
        res = page.get("/Resources")
        pieces = []
        if res is not None:
            res = res.get_object()
            fonts = font_info(res.get("/Font"), cache)
            xo = res.get("/XObject")
            xod = xo.get_object() if xo else {}
            contents = page.get_contents()
            if contents is not None:
                pieces = decode_stream(contents.get_data(), fonts, xod, cache)
        # group into lines
        pieces.sort(key=lambda p: (-p.y, p.x))
        lines = []
        for p in pieces:
            placed = False
            for ln in lines:
                if abs(ln[0].y - p.y) <= max(2.0, 0.4 * max(ln[0].size, p.size)):
                    ln.append(p); placed = True; break
            if not placed:
                lines.append([p])
        lines.sort(key=lambda ln: -ln[0].y)
        buf = [f"\n===== PAGE {pno+1} ====="]
        for ln in lines:
            ln.sort(key=lambda p: p.x)
            parts = []
            prev_end = None
            for p in ln:
                if prev_end is not None:
                    gap = p.x - prev_end
                    if gap > 0.28 * p.size:
                        parts.append(" ")
                parts.append(p.text)
                prev_end = p.x + 0.5 * p.size * len(p.text)
            line = "".join(parts).strip()
            if line:
                buf.append(line)
        out.append("\n".join(buf))
        if (pno + 1) % 25 == 0:
            print("page", pno+1, flush=True)
    txt = "\n".join(out)
    open(OUT, "w", encoding="utf-8").write(txt)
    print("chars", len(txt), "FFFD", txt.count("\uFFFD"))

main()
