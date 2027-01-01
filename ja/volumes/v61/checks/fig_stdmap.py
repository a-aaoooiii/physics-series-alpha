#!/usr/bin/env python3
"""第61巻 第8節 図8.2 の画像：標準写像 p' = p + K sin θ、θ' = θ + p'（どちらも 2π でまとめる）の相図。
K = 0.5、0.97、2.0 の3枚。0 ≤ θ < 2π、0 ≤ p < 2π に、初めの点を 13 × 13 の格子と、θ = π・p の縦の列にとり、
各点を 3000 回写す。同時に接ベクトルを写して有限時間のリアプノフ指数を求め、0.02 より大きい軌道を橙（カオス）、
それ以外を青（規則的）で描く。出力：volumes/v61/stdmap_05.png・stdmap_097.png・stdmap_2.png（各 720 × 720 画素）。
使い方：python3 -B ja/volumes/v61/checks/fig_stdmap.py"""
import json
import math
import pathlib

import numpy as np
from PIL import Image

D = pathlib.Path(__file__).resolve().parent.parent
TWO = 2 * math.pi
NPIX = 720
BLUE = np.array([0x1f, 0x5f, 0xa8], dtype=float)
ORANGE = np.array([0xc9, 0x6a, 0x12], dtype=float)
info = {}
for K, name in ((0.5, "05"), (0.97, "097"), (2.0, "2")):
    g = np.linspace(0, TWO, 13, endpoint=False) + TWO / 26
    th0, p0 = np.meshgrid(g, g)
    th = np.concatenate([th0.ravel(), np.full(40, math.pi)])
    p = np.concatenate([p0.ravel(), np.linspace(0.05, TWO - 0.05, 40)])
    v = np.stack([np.ones_like(th), np.zeros_like(th)])
    lsum = np.zeros_like(th)
    N = 3000
    pts_t = np.empty((N, th.size)); pts_p = np.empty((N, th.size))
    for n in range(N):
        # 接ベクトル：δp' = δp + K cos θ δθ、δθ' = δθ + δp'
        dth, dp = v
        dp2 = dp + K * np.cos(th) * dth
        dth2 = dth + dp2
        nrm = np.hypot(dth2, dp2)
        lsum += np.log(nrm)
        v = np.stack([dth2 / nrm, dp2 / nrm])
        p = (p + K * np.sin(th)) % TWO
        th = (th + p) % TWO
        pts_t[n] = th; pts_p[n] = p
    lam = lsum / N
    chaotic = lam > 0.02
    img = np.full((NPIX, NPIX, 3), 255.0)
    for mask, col in ((chaotic, ORANGE), (~chaotic, BLUE)):
        tt = pts_t[:, mask].ravel(); pp = pts_p[:, mask].ravel()
        cols = np.clip((tt / TWO * NPIX).astype(int), 0, NPIX - 1)
        rows = np.clip(((1 - pp / TWO) * NPIX).astype(int), 0, NPIX - 1)
        cnt = np.zeros((NPIX, NPIX))
        np.add.at(cnt, (rows, cols), 1)
        a = np.clip(np.sqrt(cnt / 2.0), 0, 1)[..., None]
        img = img * (1 - a) + col * a
    Image.fromarray(img.astype(np.uint8), "RGB").save(D / f"stdmap_{name}.png", dpi=(430, 430))
    info[name] = {"K": K, "orbits": int(th.size), "chaotic": int(chaotic.sum())}
print(json.dumps(info))
