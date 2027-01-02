"""PNG-Renders aus figuren.py in WebP (Qualität 88) für assets/figuren umwandeln.

Dabei bekommt jede Figur eine feine, weiche, fast schwarze Kontur direkt
um die Silhouette (unter dem Bodenschatten). Grund: Eine Randfarbe allein
kann nicht auf hellem UND dunklem Feld 3:1 erreichen. Mit Kontur gilt:
dunkle Kontur hebt die Figur von allen Feldern mit Leuchtdichte >= 0,12 ab,
das helle Elfenbein bzw. die Glanzkanten des Ebenholz (Randlicht) von den
dunklen Feldern. Die Kontur ist ins Bild gebacken statt in der App
gezeichnet: keine Unschärfe-Ebene je Figur (32 Figuren in der gekippten
Tischansicht), auf Handy und im Browser pixelgleich. Messung:
tool/figuren/kontrast.py.

  python3 tool/figuren/nach_webp.py QUELLE ZIEL [--ohne-kontur]
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy import ndimage

KONTUR_FARBE = (22, 14, 9)   # warmes Fast-Schwarz (Leuchtdichte ~0,005)
KONTUR_BREITE = 3.5          # Pixel voll deckend (bei 384 px Bildgröße)
KONTUR_WEICH = 1.5           # Pixel weicher Auslauf
KONTUR_DECKUNG = 1.0


def kontur(bild):
    a = np.asarray(bild, dtype=np.float64) / 255.0
    alpha = a[..., 3]
    # Figur = deckend; der gerenderte Bodenschatten bleibt unter ~0,55.
    figur = alpha >= 0.6
    abstand = ndimage.distance_transform_edt(~figur)
    k = np.clip(1.0 - (abstand - KONTUR_BREITE) / KONTUR_WEICH, 0.0, 1.0)
    k = np.where(figur, 1.0, k) * KONTUR_DECKUNG
    # Original (Figur + Schatten) ÜBER die Kontur legen.
    unten = np.zeros_like(a)
    unten[..., :3] = np.array(KONTUR_FARBE) / 255.0
    unten[..., 3] = k
    ao = a[..., 3:4]
    au = unten[..., 3:4]
    aus = ao + au * (1 - ao)
    rgb = (a[..., :3] * ao + unten[..., :3] * au * (1 - ao)) / np.maximum(aus, 1e-6)
    neu = np.concatenate([rgb, aus], axis=-1)
    return Image.fromarray(np.round(neu * 255).astype(np.uint8), "RGBA")


def main():
    args = [x for x in sys.argv[1:] if not x.startswith("--")]
    quelle, ziel = args[0], args[1]
    mit_kontur = "--ohne-kontur" not in sys.argv
    os.makedirs(ziel, exist_ok=True)
    for name in sorted(os.listdir(quelle)):
        if name.endswith(".png"):
            bild = Image.open(os.path.join(quelle, name)).convert("RGBA")
            if mit_kontur:
                bild = kontur(bild)
            bild.save(os.path.join(ziel, name[:-4] + ".webp"), "WEBP", quality=88, method=4)
            print(name[:-4] + ".webp")


main()
