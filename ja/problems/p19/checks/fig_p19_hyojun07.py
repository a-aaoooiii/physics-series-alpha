#!/usr/bin/env python3
"""問題集 第19巻 標準7 の図（半分だけ無限に長いソレノイドの、磁場の流線）のデータを確かめる。
軸対称な磁場の流線は、磁束関数 ψ = s A_φ の等高線（半径 s の円を通る磁束は 2πψ）。
半分だけのソレノイド（z ≤ 0、半径1、μ0nI = 1）の ψ を、円電流の A_φ（楕円積分）の和で計算する。
使い方：python3 -B ja/problems/p19/checks/fig_p19_hyojun07.py          図のデータが流線になっているかを確かめる
        python3 -B ja/problems/p19/checks/fig_p19_hyojun07.py --write  problems/p19/hyojun07-lines.json を作り直す"""
import json
import math
import pathlib
import sys

import numpy as np
from scipy.special import ellipe, ellipk

OUT = pathlib.Path(__file__).resolve().parent.parent / "hyojun07-lines.json"
# 奥で軸から s0 の流線。磁束を8等分したまん中の円（s0² = 1/16, 3/16, …）を通る
FRAC = [(2 * j + 1) / 16 for j in range(8)]


def loop_psi(s, dz):
    """半径1の円電流（μ0I = 1）の s A_φ。"""
    k2 = np.minimum(4 * s / ((1 + s) ** 2 + dz**2), 1 - 1e-13)
    k = np.sqrt(k2)
    return s / (2 * np.pi * k) * np.sqrt(1 / s) * ((2 - k2) * ellipk(k2) - 2 * ellipe(k2))


# 積分の刻み：z' = 0 から −12 までは細かく、その先は遠くの式（磁気双極子）で足す
NZ = 24000
ZP = -12 * (np.arange(NZ) + 0.5) / NZ
DZ = 12 / NZ


def psi(s, z):
    """点 (s, z) の磁束関数。遠く（z' < −12）は双極子 s²/(4(s²+Z²)^{3/2}) を積分した式。"""
    near = loop_psi(s, z - ZP).sum() * DZ
    Z = z + 12
    far = 0.25 * (1 - Z / math.hypot(s, Z))
    return near + far


def trace_contour():
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    ss = np.linspace(0.01, 2.35, 235)
    zs = np.linspace(-3.6, 2.7, 316)
    P = np.array([[psi(a, b) for b in zs] for a in ss])
    lines = []
    for fr in FRAC:
        cs = plt.contour(zs, ss, P, levels=[0.5 * fr])
        segs = [g for g in cs.allsegs[0] if len(g) > 10]
        seg = max(segs, key=len)
        if seg[0][0] > seg[-1][0]:
            seg = seg[::-1]
        if abs(seg[0][1] - math.sqrt(fr)) > 0.1:  # 奥（z = −3.6）の内側から始める
            seg = seg[::-1]
        lines.append(dict(s0=round(math.sqrt(fr), 4), end=fr < 0.5, pts=thin(seg, 0.002)))
    return lines


def thin(p, tol):
    """折れ線の点を減らす（ずれが tol 以下）。"""
    p = np.asarray(p)
    keep = [0]
    i = 0
    while i < len(p) - 1:
        j = min(i + 2, len(p) - 1)
        last = i + 1
        while j < len(p):
            a, b = p[i], p[j]
            n = np.hypot(*(b - a)) + 1e-12
            q = p[i + 1:j]
            d = np.abs((b[0] - a[0]) * (q[:, 1] - a[1]) - (b[1] - a[1]) * (q[:, 0] - a[0])) / n
            if d.max(initial=0) > tol:
                break
            last = j
            j += 1
        keep.append(last)
        i = last
    return [[round(float(x), 3), round(float(y), 3)] for x, y in p[keep]]


if __name__ == "__main__":
    if "--write" in sys.argv:
        OUT.write_text(json.dumps(trace_contour()))
        print("書き出し", OUT, sum(len(x["pts"]) for x in json.loads(OUT.read_text())), "点")
    good = True
    for ln in json.loads(OUT.read_text()):
        pts = ln["pts"][:: max(1, len(ln["pts"]) // 12)]
        lv = 0.5 * ln["s0"] ** 2
        bad = max(abs(psi(max(s, 1e-3), z) - lv) for z, s in pts)
        cross = [p for p in ln["pts"] if p[0] > 0.02]
        ok = bad < 0.006 and (len(cross) > 0) == ln["end"]
        good &= ok
        print(("OK  " if ok else "NG  ") + f"標準7 図の流線（奥で s0 = {ln['s0']}R）が磁束関数の等高線にのり、{'端の面から出る' if ln['end'] else '壁を抜けて z ≤ 0 の側にとどまる'}（ずれ {bad:.4f}）")
    sys.exit(0 if good else 1)
