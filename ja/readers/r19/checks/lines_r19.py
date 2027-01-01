#!/usr/bin/env python3
"""読み物第19巻の図4.1・図6.1 の流線のデータ（readers/r19/lines.json）をつくる。

軸のまわりに対称な場の流線は、軸を含む平面の上で、流束の関数 ψ（半径 s の円を通る流束 ÷ 2π）の等高線になる。
  円電流（半径 a）：ψ = s A_φ。A_φ は完全楕円積分で書ける（本編第19巻第5節の図5.1(b) と同じ式）。
  電荷の組（+ が z = h、− が z = −h）：ψ = −cosθ₊ + cosθ₋（θ± はそれぞれの電荷から見た、軸からの角）。
図6.1 の左右は、赤道（z = 0）を同じ距離で横切る流線どうしを描く。遠くではほぼ同じ形になることも、ここで数で確かめる。
使い方: python3 -B ja/readers/r19/checks/lines_r19.py          （lines.json と比べて OK / NG を出す）
        python3 -B ja/readers/r19/checks/lines_r19.py --write  （lines.json を書く）
"""
import json
import pathlib
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np
from scipy.special import ellipe, ellipk

OUT = pathlib.Path(__file__).resolve().parent.parent / "lines.json"


def psi_loop(s, z, a):
    s = np.maximum(s, 1e-9)
    m = np.minimum(4 * a * s / ((a + s) ** 2 + z ** 2), 1 - 1e-12)
    k = np.sqrt(m)
    return s * np.sqrt(a / s) / k * ((1 - m / 2) * ellipk(m) - ellipe(m))


def psi_pair(s, z, h):
    return -(z - h) / np.hypot(s, z - h) + (z + h) / np.hypot(s, z + h)


def simplify(p, tol):
    p = np.asarray(p)
    if len(p) < 3:
        return p
    a, b = p[0], p[-1]
    ab, n = b - a, np.hypot(*(b - a))
    d = np.hypot(*(p - a).T) if n < 1e-12 else np.abs(ab[0] * (p[:, 1] - a[1]) - ab[1] * (p[:, 0] - a[0])) / n
    i = int(np.argmax(d))
    if d[i] <= tol:
        return np.vstack([a, b])
    return np.vstack([simplify(p[: i + 1], tol)[:-1], simplify(p[i:], tol)])


def lines(f, xs, box, tol=0.004):
    s = np.linspace(0.0004, box[0], 700)
    z = np.linspace(-box[1], box[1], 701)
    S, Z = np.meshgrid(s, z)
    lev = sorted({float(f(np.array(x), np.array(0.0))) for x in xs})
    fig = plt.figure()
    cs = plt.contour(S, Z, f(S, Z), levels=lev)
    out = []
    for segs in cs.allsegs:
        for g in segs:
            if len(g) > 3:
                out.append([[round(float(x), 3), round(float(y), 3)] for x, y in simplify(g, tol)])
    plt.close(fig)
    return out + [[[-x, y] for x, y in g] for g in out]


A, H = 0.26, 0.2
data = {
    # 図4.1（右）：半径 1 の円電流。赤道の内側の交点 0.2〜0.87（本編図5.1(b) と同じ選び方）
    "near": lines(lambda s, z: psi_loop(s, z, 1.0), (0.2, 0.4, 0.58, 0.74, 0.87), (2.3, 1.75)),
    # 図6.1（左）：半径 A の円電流。（右）：z = ±H の電荷の組。どちらも赤道を 0.55、0.95、1.5、2.3 で横切る線
    "loop": lines(lambda s, z: psi_loop(s, z, A), (0.55, 0.95, 1.5, 2.3), (1.75, 1.5)),
    "pair": lines(lambda s, z: psi_pair(s, z, H), (0.55, 0.95, 1.5, 2.3), (1.75, 1.5)),
    "A": A, "H": H,
}


def width_at(f, x0, r):
    """赤道を x0 で横切る線が、中心から距離 r の円を横切る角（軸から測る）。"""
    lev = float(f(np.array(x0), np.array(0.0)))
    th = np.linspace(0.02, np.pi / 2, 20001)
    v = f(r * np.sin(th), r * np.cos(th)) - lev
    j = np.where(np.sign(v[:-1]) != np.sign(v[1:]))[0]
    return float(np.degrees(th[j[-1]]))


if __name__ == "__main__":
    if "--write" in sys.argv:
        OUT.write_text(json.dumps(data))
        print("書いた", OUT, {k: len(v) for k, v in data.items() if isinstance(v, list)})
    ok = OUT.exists() and json.loads(OUT.read_text()) == data
    print(("OK  " if ok else "NG  ") + "図4.1・図6.1 lines.json が、流束の関数の等高線と一致する")
    # 遠くの形：点の双極子の流線 r = C sin²θ（x0 = 2.3、r = 1.5 なら θ = asin√(1.5/2.3)）と比べる
    ideal = np.degrees(np.arcsin(np.sqrt(1.5 / 2.3)))
    a1 = width_at(lambda s, z: psi_loop(s, z, A), 2.3, 1.5)
    a2 = width_at(lambda s, z: psi_pair(s, z, H), 2.3, 1.5)
    ok2 = abs(a1 - a2) < 2 and abs(a1 - ideal) < 2
    print(("OK  " if ok2 else "NG  ") + f"図6.1 外側の流線は左右でほぼ同じ形（中心から1.5の点の角：輪 {a1:.1f}°、電荷の組 {a2:.1f}°、双極子の式 {ideal:.1f}°）")
    sys.exit(0 if ok and ok2 else 1)
