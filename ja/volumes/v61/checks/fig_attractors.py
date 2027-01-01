#!/usr/bin/env python3
"""第61巻 第7節 図7.1・図7.2 のデータ。
図7.1：ローレンツ方程式（σ = 10、b = 8/3、r = 28）の軌道を (x, z) に写したもの。(1, 1, 1) から出発し、
t = 0〜5 を捨てて t = 5〜45 を 0.004 ごとに RK4 で解き、2 点ごとに記録する。あわせて x(t)（t = 0〜30）。
図7.2：エノン写像 x' = 1 − 1.4x² + y、y' = 0.3x のアトラクタ（10⁶ 点）の画像と、拡大した画像。
出力：volumes/v61/lorenz.json、volumes/v61/henon.png、volumes/v61/henon_zoom.png。使い方：python3 -B ja/volumes/v61/checks/fig_attractors.py"""
import json
import pathlib

import numpy as np
from PIL import Image

D = pathlib.Path(__file__).resolve().parent.parent
S, B, R = 10.0, 8.0 / 3.0, 28.0


def f(v):
    x, y, z = v
    return np.array([S * (y - x), R * x - y - x * z, x * y - B * z])


def rk4(v, h):
    k1 = f(v); k2 = f(v + h / 2 * k1); k3 = f(v + h / 2 * k2); k4 = f(v + h * k3)
    return v + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)


h = 0.004
v = np.array([1.0, 1.0, 1.0])
ts, xs = [], []
proj = []
for k in range(int(45 / h) + 1):
    t = k * h
    if t <= 30 and k % 5 == 0:
        ts.append(round(t, 3)); xs.append(round(float(v[0]), 3))
    if t >= 5 and k % 2 == 0:
        proj.append([round(float(v[0]), 3), round(float(v[2]), 3)])
    v = rk4(v, h)
(D / "lorenz.json").write_text(json.dumps({"xz": proj, "t": ts, "x": xs}, separators=(",", ":")))

# エノン写像
a, b = 1.4, 0.3
n = 1_000_000
x, y = 0.1, 0.1
for _ in range(1000):
    x, y = 1 - a * x * x + y, b * x
pts = np.empty((n, 2))
for i in range(n):
    x, y = 1 - a * x * x + y, b * x
    pts[i] = (x, y)
np.save("/tmp/henon_pts.npy", pts)


def render(xr, yr, W, H, out, dens):
    cnt = np.zeros((H, W))
    m = (pts[:, 0] >= xr[0]) & (pts[:, 0] < xr[1]) & (pts[:, 1] >= yr[0]) & (pts[:, 1] < yr[1])
    q = pts[m]
    cols = ((q[:, 0] - xr[0]) / (xr[1] - xr[0]) * W).astype(int)
    rows = ((yr[1] - q[:, 1]) / (yr[1] - yr[0]) * H).astype(int)
    np.add.at(cnt, (rows, cols), 1)
    al = np.clip(np.sqrt(cnt / dens), 0, 1)
    blue = np.array([0x1f, 0x5f, 0xa8], dtype=float)
    img = (255 * (1 - al[..., None]) + blue * al[..., None]).astype(np.uint8)
    Image.fromarray(img, "RGB").save(out, dpi=(400, 400))
    return int(m.sum())


n1 = render((-1.4, 1.4), (-0.42, 0.42), 1100, 660, D / "henon.png", 4.0)
n2 = render((0.55, 0.75), (0.15, 0.21), 880, 660, D / "henon_zoom.png", 1.5)
print(len(proj), "点（ローレンツ）", n1, n2)
