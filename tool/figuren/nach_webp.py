"""PNG-Renders aus figuren.py in WebP (Qualität 88) für assets/figuren umwandeln."""
import os
import sys

from PIL import Image

quelle, ziel = sys.argv[1], sys.argv[2]
os.makedirs(ziel, exist_ok=True)
for name in sorted(os.listdir(quelle)):
    if name.endswith(".png"):
        bild = Image.open(os.path.join(quelle, name)).convert("RGBA")
        bild.save(os.path.join(ziel, name[:-4] + ".webp"), "WEBP", quality=88, method=6)
        print(name[:-4] + ".webp")
