import asyncio, os, re, time, sys
from winsdk.windows.media.ocr import OcrEngine
from winsdk.windows.globalization import Language
from winsdk.windows.graphics.imaging import BitmapDecoder, BitmapPixelFormat, BitmapAlphaMode
from winsdk.windows.storage import StorageFile, FileAccessMode

WS = r"C:\Users\15450\Documents\deepseek-harness\default-workspace"
PAGES = os.path.join(WS, "pages")
OUT = os.path.join(WS, "ocr")
os.makedirs(OUT, exist_ok=True)
engine = OcrEngine.try_create_from_language(Language("zh-Hans-CN"))

async def ocr_file(path):
    f = await StorageFile.get_file_from_path_async(path)
    stream = await f.open_async(FileAccessMode.READ)
    dec = await BitmapDecoder.create_async(stream)
    bmp = await dec.get_software_bitmap_async(BitmapPixelFormat.BGRA8, BitmapAlphaMode.PREMULTIPLIED)
    res = await engine.recognize_async(bmp)
    return "\n".join(l.text for l in res.lines)

async def main():
    names = sorted(n for n in os.listdir(PAGES) if n.endswith(".png"))
    t0 = time.time()
    for i, n in enumerate(names):
        src = os.path.join(PAGES, n)
        dst = os.path.join(OUT, n.replace(".png", ".txt"))
        if os.path.exists(dst) and os.path.getsize(dst) > 0 and "--force" not in sys.argv:
            continue
        try:
            t = await ocr_file(src)
        except Exception as e:
            t = f"ERROR {e}"
        with open(dst, "w", encoding="utf-8") as fh:
            fh.write(t)
        if (i + 1) % 10 == 0:
            print(f"{i+1}/{len(names)} {time.time()-t0:.0f}s", flush=True)
    print("done", time.time() - t0, flush=True)

asyncio.run(main())
