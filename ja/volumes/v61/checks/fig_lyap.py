#!/usr/bin/env python3
"""第61巻 第6節 図6.1・図6.2 のデータ。
図6.1：r = 4 のロジスティック写像で、x₀ = 0.3 と x₀ = 0.3 + 10⁻¹⁰ から出発した2つの列（n = 0〜50）と、差の大きさ |δ_n|。
図6.2：リアプノフ指数 λ(r) = (1/N) Σ ln|r(1 − 2x_n)|（2.8 ≤ r ≤ 4、1200 点。各 r で 2000 回捨て、N = 6000）。
出力：volumes/v61/lyap.json。使い方：python3 -B ja/volumes/v61/checks/fig_lyap.py"""
import json
import math
import pathlib

import numpy as np

OUT = pathlib.Path(__file__).resolve().parent.parent / "lyap.json"
a, b = [0.3], [0.3 + 1e-10]
for _ in range(50):
    a.append(4 * a[-1] * (1 - a[-1]))
    b.append(4 * b[-1] * (1 - b[-1]))
delta = [abs(u - v) for u, v in zip(a, b)]
R = np.linspace(2.8, 4.0, 1201)
x = np.full(R.shape, 0.3)
for _ in range(2000):
    x = R * x * (1 - x)
acc = np.zeros(R.shape)
N = 6000
for _ in range(N):
    acc += np.log(np.maximum(np.abs(R * (1 - 2 * x)), 1e-300))
    x = R * x * (1 - x)
lam = acc / N
OUT.write_text(json.dumps({
    "a": [round(v, 6) for v in a], "b": [round(v, 6) for v in b],
    "logdelta": [round(math.log10(d), 4) if d > 0 else None for d in delta],
    "lam": [[round(float(r), 4), round(float(l), 4)] for r, l in zip(R, lam)],
}, separators=(",", ":")))
print(OUT, "λ(4) =", lam[-1], "first n with |δ|>0.1:", next(i for i, d in enumerate(delta) if d > 0.1))
