#!/usr/bin/env python3
"""第38巻 図2.1 の点の位置を作る（模擬）。2つのスリットを通った電子が当たる位置を、
確率密度 P(x) ∝ cos²(πx/Δ)·exp(−x²/(2σ²))（横）と一様（縦）にしたがって乱数で選ぶ。
単位は 0.01 cm。パネルは幅 3.4 cm・高さ 2.2 cm、Δ = 0.40 cm、σ = 0.80 cm、乱数の種 2026。
出力：Typst の平らな配列 (x0, y0, x1, y1, ...)。最初の 20 個・300 個・3000 個を3枚の図に使う。"""
import math
import random

W, H = 3.4, 2.2
DELTA, SIG = 0.40, 0.80
N = 3000
rng = random.Random(2026)


def p(x):
    return math.cos(math.pi * x / DELTA) ** 2 * math.exp(-x * x / (2 * SIG * SIG))


pts = []
while len(pts) < N:
    x = rng.uniform(-W / 2, W / 2)
    if rng.random() < p(x):
        y = rng.uniform(0, H)
        pts.append((round((x + W / 2) * 100), round(y * 100)))

if __name__ == "__main__":
    flat = [v for xy in pts for v in xy]
    lines = []
    for i in range(0, len(flat), 40):
        lines.append("  " + ", ".join(str(v) for v in flat[i:i + 40]) + ",")
    print("#let hits = (\n" + "\n".join(lines) + "\n)")
