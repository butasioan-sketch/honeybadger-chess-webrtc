"""Kontrast Figur-Rand gegen Feldfarbe messen (WCAG 1.4.11, Ziel >= 3:1).

Aufruf:
  python3 tool/figuren/kontrast.py [ORDNER] [--alle]

ORDNER   Ordner mit den Figuren-WebP (Standard assets/figuren)
--alle   jede Zeile ausgeben, sonst nur Minimum je Thema und Feld
--groesse=N  Bilder vorher auf N px verkleinern (wie in der App, z. B.
         136 = Handy 360 px breit bei Pixeldichte 2); Saum dann 1 px

Gemessen wird der äußere Saum der Silhouette: alle deckenden Pixel
(Alpha >= 0,9), die höchstens 3 px vom Rand entfernt sind. Der weiche
Bodenschatten (halbtransparent) zählt nicht zur Figur. Je Figur und Feld
zählt der Median des Saums; zusätzlich der Anteil der Saum-Pixel mit
mindestens 3:1. OK heißt: Median >= 3:1 UND mindestens 90 % der
Saum-Pixel >= 3:1 (der Umriss ist durchgehend, nicht nur im Mittel, klar). Feldfarben wie in lib/ui/hbc_theme.dart (Grund und Tief,
das Feld ist ein Verlauf von Grund nach Tief).
"""
import os
import sys

import numpy as np
from PIL import Image
from scipy import ndimage

FELDER = {
    "dunkel": {"hell": "D9C7A3", "hellTief": "C7B28B",
               "dunkel": "8E6C45", "dunkelTief": "85643F"},
    "hell": {"hell": "F3E3C3", "hellTief": "E8D3AB",
             "dunkel": "AE7C50", "dunkelTief": "A57449"},
}


def lin(c):
    c = np.asarray(c, dtype=np.float64) / 255.0
    return np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)


def lum(rgb):
    l = lin(rgb)
    return 0.2126 * l[..., 0] + 0.7152 * l[..., 1] + 0.0722 * l[..., 2]


def hex_rgb(h):
    return np.array([int(h[i:i + 2], 16) for i in (0, 2, 4)], dtype=np.float64)


def saum(pfad, breite=3, groesse=None):
    bild = Image.open(pfad).convert("RGBA")
    if groesse:
        bild = bild.resize((groesse, groesse), Image.LANCZOS)
        breite = max(1, round(breite * groesse / 384))
    a = np.asarray(bild, dtype=np.float64)
    maske = a[..., 3] >= 0.9 * 255
    innen = ndimage.binary_erosion(maske, iterations=breite)
    rand = maske & ~innen
    return a[rand]  # N x 4


def kontrast(pixel, feld):
    """Pixel über die Feldfarbe legen, Kontrast je Pixel."""
    al = pixel[:, 3:4] / 255.0
    rgb = pixel[:, :3] * al + feld * (1 - al)
    l1 = lum(rgb)
    l2 = lum(feld)
    hi = np.maximum(l1, l2)
    lo = np.minimum(l1, l2)
    return (hi + 0.05) / (lo + 0.05)


# Farben vor der Kontrast-Runde (02.01.2027), zum Vergleich: --alt-felder
ALT = {
    "dunkel": {"hell": "D9C7A3", "hellTief": "C7B28B",
               "dunkel": "7A5C3A", "dunkelTief": "634829"},
    "hell": {"hell": "F3E3C3", "hellTief": "E8D3AB",
             "dunkel": "B9875A", "dunkelTief": "A3724A"},
}


def main():
    global FELDER
    if "--alt-felder" in sys.argv:
        FELDER = ALT
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    alle = "--alle" in sys.argv
    ordner = args[0] if args else "assets/figuren"
    namen = sorted(n for n in os.listdir(ordner) if n.endswith(".webp"))
    groesse = next((int(a.split("=")[1]) for a in sys.argv if a.startswith("--groesse=")), None)
    saeume = {n: saum(os.path.join(ordner, n), groesse=groesse) for n in namen}
    gesamt_min = {}
    print("Thema   Feld        Figur   Median  Anteil>=3:1   (schlechteste Figur je Feld)")
    for thema, felder in FELDER.items():
        for feldname, h in felder.items():
            feld = hex_rgb(h)
            werte = []
            for n, px in saeume.items():
                k = kontrast(px, feld)
                werte.append((float(np.median(k)), float((k >= 3).mean()), n))
                if alle:
                    print(f"{thema:7} {feldname:11} {n[:-5]:7} {werte[-1][0]:6.2f}  {werte[-1][1]*100:5.1f} %")
            med, ant, n = min(werte)
            figur_art = {}
            for m, _, nn in werte:
                figur_art.setdefault(nn[:2], []).append(m)
            print(f"{thema:7} {feldname:11} {n[:-5]:7} {med:6.2f}  {ant*100:5.1f} %"
                  f"   je Figur min: " + " ".join(f"{k}={min(v):.2f}" for k, v in sorted(figur_art.items())))
            schlechtester_anteil = min(a for _, a, _ in werte)
            alt = gesamt_min.get(thema, (99, 1.0))
            gesamt_min[thema] = (min(alt[0], med), min(alt[1], schlechtester_anteil))
    for thema, (m, a) in gesamt_min.items():
        ok = m >= 3 and a >= 0.9
        print(f"MINIMUM {thema}: Median {m:.2f}:1, Anteil >=3:1 mindestens {a*100:.1f} %  "
              f"{'OK' if ok else 'NICHT OK'}")


main()
