#!/usr/bin/env python3
"""Erzeugt alle Klänge von HoneyBadger Chess aus reiner Mathematik.

Keine fremden Samples, keine Aufnahmen: jeder Klang entsteht hier aus
Sinuswellen, gefiltertem Rauschen und Hüllkurven. Damit gehören die Klänge
vollständig zum Projekt (Lizenz wie das Repo) und lassen sich jederzeit
reproduzierbar neu bauen:

    python3 tool/klaenge_erzeugen.py          # schreibt assets/sounds/*.wav

Klangidee („Holz und Messing“): Züge klingen wie eine Holzfigur auf einem
Holzbrett, Schlagen wie zwei Figuren, die aneinanderstoßen, Schach wie eine
kleine Messingglocke, Partieende wie ein kurzer Akkord. Alles leise und kurz,
damit es auch nach 100 Zügen nicht nervt.
"""
import pathlib
import wave

import numpy as np
from scipy.signal import butter, lfilter

RATE = 44100
ZIEL = pathlib.Path(__file__).resolve().parent.parent / "assets" / "sounds"
rng = np.random.default_rng(20270101)  # fester Startwert → immer gleiche Dateien


def t(sek):
    return np.arange(int(RATE * sek)) / RATE


def huelle(n, anschlag=0.002, abfall=0.08):
    x = np.arange(n) / RATE
    a = np.clip(x / anschlag, 0, 1)
    return a * np.exp(-x / abfall)


def bandpass(sig, lo, hi, ordnung=2):
    b, a = butter(ordnung, [lo / (RATE / 2), hi / (RATE / 2)], btype="band")
    return lfilter(b, a, sig)


def holz(grund=190.0, dauer=0.22, hell=1.0):
    """Holzklopfen: kurzer Rauschimpuls + gedämpfte Eigenresonanzen."""
    x = t(dauer)
    n = len(x)
    klick = bandpass(rng.standard_normal(n), 1800 * hell, 5200 * hell) * huelle(n, 0.0005, 0.006)
    koerper = sum(
        amp * np.sin(2 * np.pi * grund * f * x) * huelle(n, 0.001, abf)
        for f, amp, abf in [(1.0, 1.0, 0.045), (2.76, 0.45, 0.025), (5.40, 0.2, 0.012)]
    )
    return 0.55 * klick + 0.8 * koerper


def glocke(freqs, dauer=0.9, abfall=0.35):
    x = t(dauer)
    n = len(x)
    sig = np.zeros(n)
    for i, f in enumerate(freqs):
        for teil, amp in [(1.0, 1.0), (2.0, 0.35), (3.01, 0.15), (4.2, 0.08)]:
            sig += amp / (i + 1) ** 0.3 * np.sin(2 * np.pi * f * teil * x) * huelle(n, 0.003, abfall / teil**0.5)
    return sig


def versetzt(*teile):
    """(start_sek, signal) zusammenmischen."""
    laenge = max(int(s * RATE) + len(sig) for s, sig in teile)
    out = np.zeros(laenge)
    for s, sig in teile:
        i = int(s * RATE)
        out[i : i + len(sig)] += sig
    return out


def schreibe(name, sig, lautheit=0.5):
    sig = sig / (np.max(np.abs(sig)) + 1e-9) * lautheit
    # 5 ms sanft ausblenden, damit nichts knackt
    aus = min(len(sig), int(0.005 * RATE))
    sig[-aus:] *= np.linspace(1, 0, aus)
    pcm = (sig * 32767).astype("<i2")
    ZIEL.mkdir(parents=True, exist_ok=True)
    with wave.open(str(ZIEL / f"{name}.wav"), "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(RATE)
        w.writeframes(pcm.tobytes())
    print(f"{name}.wav  {len(pcm) / RATE:.2f} s")


def main():
    schreibe("zug", holz(190, 0.2), 0.45)
    schreibe("schlagen", versetzt((0, holz(240, 0.18, 1.2)), (0.045, 1.3 * holz(150, 0.28, 0.8))), 0.6)
    schreibe("schach", glocke([1318.5, 1975.5], 0.7, 0.25), 0.35)
    # C-Dur-Akkord, aufgefächert: kurzer, freundlicher Schluss
    schreibe("ende", versetzt((0, glocke([523.25], 1.4, 0.6)), (0.09, glocke([659.25], 1.3, 0.6)),
                              (0.18, glocke([783.99], 1.2, 0.6)), (0.27, glocke([1046.5], 1.1, 0.5))), 0.45)
    schreibe("siegel_ok", versetzt((0, glocke([880.0], 0.6, 0.2)), (0.11, glocke([1318.5], 0.8, 0.3))), 0.35)
    x = t(0.45)
    brumm = (np.sign(np.sin(2 * np.pi * 110 * x)) * 0.3 + np.sin(2 * np.pi * 116 * x)) * huelle(len(x), 0.01, 0.18)
    schreibe("siegel_falsch", bandpass(brumm, 80, 1200), 0.4)


if __name__ == "__main__":
    main()
