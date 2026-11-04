from PIL import Image
import os

src = r"C:\Users\15450\Documents\deepseek-harness\default-workspace\gemini-zh\after-altspace.png"
out = r"C:\Users\15450\Documents\deepseek-harness\default-workspace\git-bash-fix\desktop-icons-crop.png"
os.makedirs(os.path.dirname(out), exist_ok=True)
im = Image.open(src)
print("size:", im.size)
# top-left desktop icon area
box = (0, 0, 900, 330)
crop = im.crop(box).resize(((box[2]-box[0])*2, (box[3]-box[1])*2), Image.LANCZOS)
crop.save(out)
print("saved", out, crop.size)
