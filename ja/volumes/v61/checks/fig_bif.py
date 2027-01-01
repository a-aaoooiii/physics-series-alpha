#!/usr/bin/env python3
"""第61巻 第5節 図5.3 の画像：ロジスティック写像 x_{n+1} = r x_n (1 − x_n) の分岐図（2.8 ≤ r ≤ 4、0 ≤ x ≤ 1）。
各 r で 2000 回くり返して過渡を捨て、そのあと 600 回の x を、画素ごとの点の数として数える。
点の色は c.blue（#1f5fa8）で、点の多い画素ほど濃くする（下地は白）。軸と文字は本文の cetz で描く。
出力：volumes/v61/bif.png（横 1760 × 縦 880 画素、約 400 dpi で 11 cm × 5.5 cm）。使い方：python3 -B ja/volumes/v61/checks/fig_bif.py"""
import pathlib

import numpy as np
from PIL import Image

OUT = pathlib.Path(__file__).resolve().parent.parent / "bif.png"
W, H = 1760, 880
R0, R1 = 2.8, 4.0
rs = R0 + (R1 - R0) * (np.arange(W) + 0.5) / W
x = np.full(W, 0.3)
for _ in range(2000):
    x = rs * x * (1 - x)
cnt = np.zeros((H, W))
cols = np.arange(W)
for _ in range(600):
    x = rs * x * (1 - x)
    rows = np.clip(((1 - x) * H).astype(int), 0, H - 1)
    np.add.at(cnt, (rows, cols), 1)
# 濃さ：数が1でもはっきり見え、多いところは飽和する
a = np.clip(np.sqrt(cnt / 6.0), 0, 1)
blue = np.array([0x1f, 0x5f, 0xa8], dtype=float)
img = (255 * (1 - a[..., None]) + blue * a[..., None]).astype(np.uint8)
Image.fromarray(img, "RGB").save(OUT, dpi=(400, 400))
print(OUT, img.shape)
