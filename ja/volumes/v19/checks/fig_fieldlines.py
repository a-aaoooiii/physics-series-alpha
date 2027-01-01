"""第19巻 第5節の図（円電流とソレノイドの磁場の流線）のデータをつくる。

軸対称な磁場の流線は、子午面（s, z）の上で、磁束関数 ψ = s A_φ の等高線になる
（半径 s の円を通る磁束は 2π ψ）。円電流の A_φ は完全楕円積分で書ける：
  A_φ = (μ0 I / (π k)) √(a / s) [(1 − k²/2) K(k²) − E(k²)]、k² = 4 a s / ((a + s)² + z²)。
ソレノイドは、細かく並べた円電流の和として計算する。
長さの単位は、円電流の半径（ソレノイドでは、図の大きさに合わせた値）。μ0 I / π = 1 とおく。
出力：volumes/v19/fieldlines.json（図の座標の折れ線と、矢印の位置・向き）。
使い方：python3 -B ja/volumes/v19/checks/fig_fieldlines.py
"""
import json
import pathlib

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from scipy.special import ellipe, ellipk


def psi_loop(s, z, a=1.0, z0=0.0):
    s = np.maximum(s, 1e-9)
    m = 4 * a * s / ((a + s) ** 2 + (z - z0) ** 2)
    m = np.minimum(m, 1 - 1e-12)
    k = np.sqrt(m)
    A = 1 / k * np.sqrt(a / s) * ((1 - m / 2) * ellipk(m) - ellipe(m))
    return s * A


def simplify(pts, tol):
    """Douglas-Peucker で折れ線の点を減らす。"""
    pts = np.asarray(pts)
    if len(pts) < 3:
        return pts
    a, b = pts[0], pts[-1]
    ab = b - a
    n = np.hypot(*ab)
    if n < 1e-12:
        d = np.hypot(*(pts - a).T)
    else:
        d = np.abs(ab[0] * (pts[:, 1] - a[1]) - ab[1] * (pts[:, 0] - a[0])) / n
    i = int(np.argmax(d))
    if d[i] > tol:
        left = simplify(pts[: i + 1], tol)
        right = simplify(pts[i:], tol)
        return np.vstack([left[:-1], right])
    return np.vstack([a, b])


def contour_lines(S, Z, P, levels, tol=0.004):
    fig = plt.figure()
    cs = plt.contour(S, Z, P, levels=levels)
    out = []
    for segs in cs.allsegs:
        for seg in segs:
            if len(seg) < 4:
                continue
            seg = simplify(seg, tol)
            out.append([[round(float(x), 3), round(float(y), 3)] for x, y in seg])
    plt.close(fig)
    return out


def mirror(lines):
    return lines + [[[-x, y] for x, y in ln] for ln in lines]


root = pathlib.Path(__file__).resolve().parents[1]
data = {}

# ── 円電流（半径 1、z = 0）──────────────────────────
bx, bz = 2.4, 2.0
s = np.linspace(0.0005, bx, 900)
z = np.linspace(-bz, bz, 800)
S, Z = np.meshgrid(s, z)
P = psi_loop(S, Z)
starts = [0.2, 0.4, 0.58, 0.74, 0.87]
levels = sorted(float(psi_loop(np.array(x), np.array(0.0))) for x in starts)
lines = contour_lines(S, Z, P, levels)
arrows = []
for x in starts:  # 内側（z = 0 で上向き）
    arrows.append([x, 0.0, 0.0, 1.0])
for lev in levels:  # 外側で同じ ψ をとる点（z = 0 で下向き）
    xs = np.linspace(1.0005, bx, 20000)
    ps = psi_loop(xs, np.zeros_like(xs))
    j = np.argmin(np.abs(ps - lev))
    if abs(ps[j] - lev) < 1e-3 * lev and xs[j] < bx - 0.1:
        arrows.append([round(float(xs[j]), 3), 0.0, 0.0, -1.0])
data["loop"] = {"lines": mirror(lines), "arrows": arrows + [[-x, y, -dx, dy] for x, y, dx, dy in arrows], "box": [bx, bz]}

# ── ソレノイド（半径 0.5、長さ 2.4、z = −1.2〜1.2。電流の面を 240 本の円電流で近似）──
R, half, N = 0.5, 1.2, 240
bx2, bz2 = 2.0, 2.0
s2 = np.linspace(0.0005, bx2, 900)
z2 = np.linspace(-bz2, bz2, 900)
S2, Z2 = np.meshgrid(s2, z2)
zk = -half + (np.arange(N) + 0.5) * (2 * half / N)
P2 = sum(psi_loop(S2, Z2, a=R, z0=zz) for zz in zk) / N
starts2 = [0.12, 0.24, 0.35]
psi2 = lambda x: float(sum(psi_loop(np.array(x), np.array(0.0), a=R, z0=zz) for zz in zk) / N)
levels2 = sorted(psi2(x) for x in starts2)
lines2 = contour_lines(S2, Z2, P2, levels2)
arrows2 = [[x, 0.0, 0.0, 1.0] for x in starts2]
xs2 = np.linspace(R + 0.02, bx2 - 0.1, 400)
ps2 = np.array([psi2(x) for x in xs2])
for lev in levels2:  # 外側で同じ ψ をとる点（z = 0 で下向き）
    j = np.argmin(np.abs(ps2 - lev))
    if abs(ps2[j] - lev) < 2e-3 * lev:
        arrows2.append([round(float(xs2[j]), 3), 0.0, 0.0, -1.0])
# 外側の線には、x = 1.5 を横切る点に、磁場の向きの矢印をつける（向きは ψ の勾配から：B_s = −∂ψ/∂z / s、B_z = ∂ψ/∂s / s）
def bdir(x, y, h=1e-4):
    f = lambda u, v: sum(psi_loop(np.array(u), np.array(v), a=R, z0=zz) for zz in zk) / N
    bs = -(f(x, y + h) - f(x, y - h)) / (2 * h) / x
    bz = (f(x + h, y) - f(x - h, y)) / (2 * h) / x
    m = np.hypot(bs, bz)
    return float(bs / m), float(bz / m)
for ln in lines2:
    for (x0, y0), (x1, y1) in zip(ln[:-1], ln[1:]):
        if (x0 - 1.5) * (x1 - 1.5) < 0:
            t = (1.5 - x0) / (x1 - x0)
            yy = y0 + t * (y1 - y0)
            if abs(yy) < bz2 - 0.3:
                dx, dy = bdir(1.5, yy)
                arrows2.append([1.5, round(yy, 3), round(dx, 3), round(dy, 3)])
data["solenoid"] = {"lines": mirror(lines2), "arrows": arrows2 + [[-x, y, -dx, dy] for x, y, dx, dy in arrows2], "box": [bx2, bz2], "R": R, "half": half}

out = root / "fieldlines.json"
out.write_text(json.dumps(data, separators=(",", ":")))
n = sum(len(l) for l in data["loop"]["lines"]) + sum(len(l) for l in data["solenoid"]["lines"])
print(f"{out.name}: 点 {n} 個、{out.stat().st_size} バイト")
