#!/usr/bin/env python3
"""読み物 第41巻「量子力学Ⅳ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、本文とは独立に確かめる。
図の式は readers/r41/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r41/checks/check_r41.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp

HBAR, H, ME, QE = 1.054571817e-34, 6.62607015e-34, 9.1093837e-31, 1.602176634e-19
EPS0, KB, MN, CL = 8.8541878128e-12, 1.380649e-23, 1.67492750e-27, 2.99792458e8
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def rel(a, b, tol):
    return abs(float(a) / float(b) - 1) <= tol


def integ(f, a, b, n=200001):
    x = np.linspace(a, b, n)
    y = f(x)
    return float(np.sum((y[1:] + y[:-1]) / 2) * (x[1] - x[0]))


HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def has(stem, *words):
    return all(w in TXT[stem] for w in words)


# ── 見取り図 ─────────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIG)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
eps = math.pi**2 * HBAR**2 / (2 * ME * 1e-18) / QE
check(f"第1章 1 nm の箱の目盛り ε = {eps:.4f} eV は 0.376", near(eps, 0.376, 0.0005) and has("ch1", "0.376 eV"))
check("第1章 3ε = 1.13、6ε = 2.26 eV", near(3 * eps, 1.13, 0.005) and near(6 * eps, 2.26, 0.005))
check("第1章 1.1² = 1.21、1+1+4÷1.21 ≈ 5.31、4+1+1÷1.21 ≈ 5.83", near(1.1**2, 1.21, 1e-12) and near(2 + 4 / 1.21, 5.31, 0.005) and near(5 + 1 / 1.21, 5.83, 0.005))
check("第1章 のばした箱：2.00 eV と 2.19 eV", near((2 + 4 / 1.21) * eps, 2.00, 0.005) and near((5 + 1 / 1.21) * eps, 2.19, 0.005))
check("図1.2 9ε = 3.38、のばした箱の 1.06、3.12、3.32 eV", near(9 * eps, 3.38, 0.006) and near((2 + 1 / 1.21) * eps, 1.06, 0.005) and near((5 + 4 / 1.21) * eps, 3.12, 0.005) and near((8 + 1 / 1.21) * eps, 3.32, 0.005))


def states(s):
    n = int(math.isqrt(s)) + 1
    return [(a, b, c) for a in range(1, n + 1) for b in range(1, n + 1) for c in range(1, n + 1) if a * a + b * b + c * c == s]


check("第1章 縮退：3ε は1つ、6ε は3つ、9ε は3つ", [len(states(k)) for k in (3, 6, 9)] == [1, 3, 3])
check("第1章 27ε は (5,1,1) の仲間3つと (3,3,3) だけ", sorted(states(27)) == sorted([(5, 1, 1), (1, 5, 1), (1, 1, 5), (3, 3, 3)]))
check("第1章 (2,1,1) の波は x = L/2 の面で0、(1,2,1) は y = L/2 の面で0", near(math.sin(2 * math.pi * 0.5), 0, 1e-12) and math.sin(math.pi * 0.5) == 1)


def count(emax):
    n = int(math.sqrt(emax)) + 1
    a = np.arange(1, n + 1)
    r = emax - (a[:, None] ** 2 + a[None, :] ** 2)
    r = r[r >= 1]
    return int(np.floor(np.sqrt(r) + 1e-9).sum())


v = lambda e: math.pi / 6 * e**1.5  # noqa: E731
check(f"第1章・図1.3 E = 60ε：半径 {math.sqrt(60):.3f}、数えた数 {count(60)}、体積 {v(60):.1f}", near(math.sqrt(60), 7.75, 0.005) and count(60) == 178 and near(v(60), 243, 0.5))
check(f"第1章 E = 6000ε：数えた数 {count(6000)}、体積 {v(6000):.0f}、ずれ {v(6000) / count(6000) - 1:.3f}", count(6000) == 236300 and near(v(6000), 243347, 0.5) and near(v(6000) / count(6000) - 1, 0.03, 0.001))
n1cm = v(1 / (eps * 1e-14))
check(f"第1章 1 cm の箱、1 eV までの状態の数 {n1cm:.2e} はおよそ 2×10²¹", 1.8e21 < n1cm < 2.5e21)
check("図1.3(a) n_z = 1 の層の円の半径は √59", "calc.sqrt(59)" in FIG and "i * i + j * j + 1 <= emax" in FIG)
check("図1.3 1〜7 の範囲で E ≤ 60ε の組をすべて数えられる（8² + 1 + 1 > 60）", 8 * 8 + 2 > 60)

# ── 第2章 ─────────────────────────────────────────


def rot(ax, t):
    c, s = math.cos(t), math.sin(t)
    return np.array({"x": [[1, 0, 0], [0, c, -s], [0, s, c]], "y": [[c, 0, s], [0, 1, 0], [-s, 0, c]], "z": [[c, -s, 0], [s, c, 0], [0, 0, 1]]}[ax])


q = math.pi / 2
ez = np.array([0, 0, 1.0])
check("図2.1 x 軸 → y 軸で鉛筆は −y（図では左）、y 軸 → x 軸で +x（図では手前）", np.allclose(rot("y", q) @ rot("x", q) @ ez, [0, -1, 0]) and np.allclose(rot("x", q) @ rot("y", q) @ ez, [1, 0, 0]))
vt = np.array([1.0, 2.0, 3.0])
check("図2.1 の 90° 回転の式 x:(x,−z,y)、y:(z,y,−x) は回転行列と同じ", np.allclose(rot("x", q) @ vt, [1, -3, 2]) and np.allclose(rot("y", q) @ vt, [3, 2, -1]) and "(x, -z, y)" in FIG and "(z, y, -x)" in FIG)


def lmat(l2):
    """2l = l2 の角運動量の行列（ħ = 1、m = l, …, −l の順）"""
    l = l2 / 2
    ms = [l - k for k in range(l2 + 1)]
    lz = np.diag(ms).astype(complex)
    lp = np.zeros((l2 + 1, l2 + 1), complex)
    for k in range(1, l2 + 1):
        m = ms[k]
        lp[k - 1, k] = math.sqrt((l - m) * (l + m + 1))
    lx, ly = (lp + lp.conj().T) / 2, (lp - lp.conj().T) / 2j
    return lx, ly, lz, lp


for l2 in (1, 2, 4, 7):
    lx, ly, lz, lp = lmat(l2)
    l = l2 / 2
    com = lambda a, b: a @ b - b @ a  # noqa: E731
    check(f"第2章 l = {l}：[Lx,Ly] = iLz、[Lz,L+] = L+、L² = l(l+1)、L−L+ = Lx²+Ly²−Lz、段の数 2l+1", np.allclose(com(lx, ly), 1j * lz) and np.allclose(com(lz, lp), lp) and np.allclose(lx @ lx + ly @ ly + lz @ lz, l * (l + 1) * np.eye(l2 + 1)) and np.allclose(lp.conj().T @ lp, lx @ lx + ly @ ly - lz) and len(lz) == l2 + 1)
lm_ = lmat(4)[3].conj().T
check("第2章 [Lz, L−] = −L−（1段下がる）", np.allclose(lmat(4)[2] @ lm_ - lm_ @ lmat(4)[2], -lm_))
x, y, z = sp.symbols("x y z", real=True)
f = sp.Function("f")(x, y, z)
Lx = lambda g: -sp.I * (y * sp.diff(g, z) - z * sp.diff(g, y))  # noqa: E731
Ly = lambda g: -sp.I * (z * sp.diff(g, x) - x * sp.diff(g, z))  # noqa: E731
Lz = lambda g: -sp.I * (x * sp.diff(g, y) - y * sp.diff(g, x))  # noqa: E731
check("第2章 r × p から作った演算子で [Lx, Ly] = iħLz（ħ = 1）", sp.simplify(sp.expand(Lx(Ly(f)) - Ly(Lx(f)) - sp.I * Lz(f))) == 0)
check("第2章・図2.2 l = 2：6 = m² + 残り（4+2、1+5、0+6）、m = 3 は 9 > 6", [(m * m, 6 - m * m) for m in (2, 1, 0)] == [(4, 2), (1, 5), (0, 6)] and 9 > 6)
check("第2章 いちばん上の x・y の分は lħ²（l = 2 で 2）、l² + l = l(l+1)", 6 - 4 == 2)
check(f"第2章・図2.3 √6 = {math.sqrt(6):.3f}、傾き {math.degrees(math.acos(2 / math.sqrt(6))):.1f}°", near(math.sqrt(6), 2.45, 0.005) and near(math.degrees(math.acos(2 / math.sqrt(6))), 35, 0.5))
a100 = math.degrees(math.acos(100 / math.sqrt(100 * 101)))
check(f"第2章 l = 100：長さ {math.sqrt(10100):.2f}、傾き {a100:.2f}° < 6°", near(math.sqrt(10100), 100.5, 0.005) and a100 < 6)

# ── 第3章 ─────────────────────────────────────────
ph, th = sp.symbols("phi theta", real=True)
for m in (1, 2, -1):
    e = sp.exp(sp.I * m * ph)
    check(f"第3章 −iħ∂/∂φ が e^(i·{m}·φ) から {m}ħ を読む。1周で元に戻る", sp.simplify(-sp.I * sp.diff(e, ph) / e) == m and sp.simplify(e.subs(ph, 2 * sp.pi)) == 1)
check("図3.1(c) m = ±1/2 は1周で符号が逆", sp.exp(sp.I * sp.pi) == -1 and near(math.cos(math.pi), -1, 1e-12))


def L2(g):
    return -(sp.diff(sp.sin(th) * sp.diff(g, th), th) / sp.sin(th) + sp.diff(g, ph, 2) / sp.sin(th) ** 2)


Ys = {(0, 0): sp.Integer(1), (1, 0): sp.cos(th), (1, 1): sp.sin(th) * sp.exp(sp.I * ph), (2, 0): 3 * sp.cos(th) ** 2 - 1, (2, 1): sp.sin(th) * sp.cos(th) * sp.exp(sp.I * ph), (2, 2): sp.sin(th) ** 2 * sp.exp(2 * sp.I * ph)}
check("図3.2 6つの形は L² の固有関数で、固有値 l(l+1)", all(sp.simplify(L2(g) - l * (l + 1) * g) == 0 for (l, m), g in Ys.items()))
g32 = {"(1,0)": lambda t: math.cos(t) ** 2, "(1,1)": lambda t: math.sin(t) ** 2, "(2,0)": lambda t: (3 * math.cos(t) ** 2 - 1) ** 2 / 4, "(2,1)": lambda t: 4 * (math.sin(t) * math.cos(t)) ** 2, "(2,2)": lambda t: math.sin(t) ** 4}
check("図3.2 どの形も最大が1にそろう", all(near(max(g(k * math.pi / 720) for k in range(721)), 1, 1e-4) for g in g32.values()))
d = math.radians
check("第3章 l = 1、m = 1：0°、45°、90° で 0、1/2、1。m = 0：1、1/2、0", all(near(math.sin(d(a)) ** 2, b, 1e-12) and near(math.cos(d(a)) ** 2, 1 - b, 1e-12) for a, b in ((0, 0), (45, 0.5), (90, 1))))
check("第3章 m が0でない波は北極（θ = 0）で0", all(g.subs(th, 0) == 0 for (l, m), g in Ys.items() if m))
check("第3章 e^{iφ} + e^{−iφ}：0° で 1 + 1 = 2、90° で i + (−i) = 0。2cosφ と同じ", near(abs(np.exp(1j * q) + np.exp(-1j * q)), 0, 1e-12) and sp.simplify((sp.exp(sp.I * ph) + sp.exp(-sp.I * ph)).rewrite(sp.cos) - 2 * sp.cos(ph)) == 0)
px = sp.sin(th) * sp.cos(ph)
check("第3章 p_x は L² の固有関数（l = 1）だが、L_z の固有関数ではない", sp.simplify(L2(px) - 2 * px) == 0 and sp.simplify(sp.diff(px, ph) / px).has(ph))
r, l, mu, V0 = sp.symbols("r l mu V0", positive=True)
R = sp.Function("R")(r)
lhs = -(sp.diff(r**2 * sp.diff(R, r), r) / r**2)
check("第3章 u = rR で −(1/r²)(r²R')' = −u''/r（1次元と同じ形）", sp.simplify(lhs + sp.diff(r * R, r, 2) / r) == 0)
check("第3章 同じ角運動量で距離が半分なら、速さ2倍、L²/(2mr²) は4倍", 1 / 0.5 == 2 and 1 / 0.5**2 == 4)
w_ = 1 / 0.5**2   # m r² ω が同じ
check("第3章 距離が半分なら角速度4倍、速さ（距離×角速度）2倍、運動エネルギー4倍", w_ == 4 and 0.5 * w_ == 2 and (0.5 * w_) ** 2 == 4)
Ve = lambda l_, r_: -2 / r_ + l_ * (l_ + 1) / r_**2  # noqa: E731
xs = np.linspace(0.8, 13.5, 127001)
check("図3.4 谷底は l = 1 で 2（−1/2）、l = 2 で 6（−1/6）。l が大きいほど外へずれる", near(xs[np.argmin(Ve(1, xs))], 2, 1e-3) and near(xs[np.argmin(Ve(2, xs))], 6, 1e-3) and near(Ve(1, 2), -0.5, 1e-12) and near(Ve(2, 6), -1 / 6, 1e-12))
unit = HBAR**2 / (2 * MN * (5e-15) ** 2) / QE / 1e6
k1 = 4.493
for _ in range(50):
    k1 -= (math.sin(k1) / k1 - math.cos(k1)) / (math.cos(k1) / k1 - math.sin(k1) / k1**2 + math.sin(k1))
check(f"第3章 5.0 fm の球の中性子：l = 0 が {math.pi**2 * unit:.2f} MeV、l = 1 が {k1**2 * unit:.2f} MeV", near(math.pi**2 * unit, 8, 0.5) and near(k1**2 * unit, 17, 0.5) and has("ch3", "約 8 MeV", "約 17 MeV"))
check(f"第4章 同じ球の l = 0 の2番目は {4 * math.pi**2 * unit:.1f} MeV で約 33、l = 1 の 17 MeV とそろわない", near(4 * math.pi**2 * unit, 33, 0.5))
check("第3章 玉なら届かない 2a₀ より外にいる確率は約4分の1", near(13 * math.exp(-4), 0.25, 0.013) and near(integ(lambda t: 4 * t * t * np.exp(-2 * t), 2, 40), 13 * math.exp(-4), 1e-6))

# ── 第4章 ─────────────────────────────────────────
a0 = 4 * math.pi * EPS0 * HBAR**2 / (ME * QE**2)
ER = HBAR**2 / (2 * ME * a0**2) / QE
hc = H * CL / QE * 1e9
check(f"第4章 a₀ = {a0:.3e} m は 5.3×10⁻¹¹、E₁ = −{ER:.3f} eV、hc = {hc:.1f} eV·nm", near(a0 * 1e11, 5.3, 0.05) and near(ER, 13.6, 0.01) and near(hc, 1240, 0.5))


def useries(kap, rho, n=200):
    cc, tot, pw = 1.0, 0.0, 1.0
    for k in range(n):
        tot += cc * pw
        pw *= rho
        cc *= 2 * (kap * (k + 1) - 1) / ((k + 1) * (k + 2))
    return rho * math.exp(-kap * rho) * tot


check("図4.1 κ = 1 の波は ρe^{−ρ}（山が1つ、遠くで0）", all(near(useries(1, t), t * math.exp(-t), 1e-12) for t in (0.5, 1, 3, 9)))
check("図4.1 κ = 0.95（下へはずれる）、1.05（上へはずれる）", useries(0.95, 9) < -0.58 and useries(1.05, 9) > 0.58)
check("図4.1 項を110で切っても、描く範囲では値が変わらない", all(near(useries(k, t, 110), useries(k, t, 200), 1e-9) for k in (0.95, 1.05) for t in (3, 6, 9)))
check("図4.1 エネルギー −12.3、−13.6、−15.0 eV", near(13.6 * 0.95**2, 12.3, 0.05) and near(13.6 * 1.05**2, 15.0, 0.05))
h_ = 1e-3
un, up, big = 0.0, 1e-3, 0.0   # 正のエネルギー（+5.0 eV）の l = 0 の波を、中心から外へのばす（ρ は 60 まで）
for i_ in range(1, 60000):
    un, up = up, 2 * up - un + 1e-6 * (-2 / (i_ * 1e-3) - 5.0 / 13.6) * up
    big = max(big, abs(up))
check(f"第4章 0より上（+5.0 eV）なら、ふくらまずに波打ち続ける（いちばん大きいところで {big:.2f}）", big < 2)
for kap in (0.95, 1.05):
    t = 2.0
    upp = (useries(kap, t + h_) - 2 * useries(kap, t) + useries(kap, t - h_)) / h_**2
    check(f"図4.1 κ = {kap} の級数は u'' = (−2/ρ + κ²)u を満たす", near(upp, (-2 / t + kap**2) * useries(kap, t), 1e-5))
check("第4章 −13.6÷9 ≈ −1.51、−13.6÷4 = −3.40、差 1.89 eV、1240÷1.89 ≈ 656 nm", near(13.6 / 9, 1.51, 0.005) and near(13.6 / 4, 3.40, 1e-9) and near(3.40 - 1.51, 1.89, 1e-9) and near(1240 / 1.89, 656, 0.6))
lam = lambda lo, hi: hc / (ER * (1 / lo**2 - 1 / hi**2))  # noqa: E731
check(f"第4章・図4.2 波長 {lam(2, 3):.1f}、{lam(2, 4):.1f}、{lam(2, 5):.1f}、{lam(2, 6):.1f}、{lam(1, 2):.1f} nm", all(near(lam(*k), w, 0.6) for k, w in (((2, 3), 656), ((2, 4), 486), ((2, 5), 434), ((2, 6), 410), ((1, 2), 122))))
check("第4章 n = 2 → 1 の差 10.2 eV", near(13.6 * 0.75, 10.2, 1e-9))
check("第4章・図4.2 1 + 3 + … + (2n − 1) = n²（1、4、9、16）", [sum(2 * k + 1 for k in range(n)) for n in (1, 2, 3, 4)] == [1, 4, 9, 16])
P = lambda t: 4 * t * t * np.exp(-2 * t)  # noqa: E731
tt = np.linspace(0, 10, 100001)
check("図4.3 P の山は a₀、全体は1、a₀ の内側は 32%、平均は 1.5a₀", near(tt[np.argmax(P(tt))], 1, 1e-3) and near(integ(P, 0, 40), 1, 1e-6) and near(integ(P, 0, 1), 0.32, 0.005) and near(integ(lambda t: t * P(t), 0, 40), 1.5, 1e-6))
rows = [(k, math.exp(-2 * k), k * k, math.exp(-2 * k) * k * k) for k in (0.5, 1, 2)]
check("第4章 濃さ 0.37、0.14、0.018／殻の広さ 1/4、1、4／積 0.09、0.14、0.07", all(near(a[1], b[0], b[3]) and a[2] == b[1] and near(a[3], b[2], 0.005) for a, b in zip(rows, ((0.37, 0.25, 0.09, 0.005), (0.14, 1, 0.14, 0.005), (0.018, 4, 0.07, 0.0005)))))
s = sp.symbols("s", positive=True)  # 雲の広がりを s 倍にした 1s（a₀ と E_R を単位）
u = 2 * s ** sp.Rational(-3, 2) * r * sp.exp(-r / s)
T = sp.integrate(sp.diff(u, r) ** 2, (r, 0, sp.oo))
Vv = sp.integrate(-2 / r * u**2, (r, 0, sp.oo))
check("第4章 広がり s 倍の雲：運動エネルギー 13.6/s²、引力 −27.2/s eV", sp.simplify(T - 1 / s**2) == 0 and sp.simplify(Vv + 2 / s) == 0)
check("第4章 s = 1：−27.2 + 13.6 = −13.6。s = 1/2：−54.4 + 54.4 = 0。s = 2：−13.6 + 3.4 = −10.2", all(near(-27.2 / a, b, 1e-9) and near(13.6 / a**2, c_, 1e-9) and near(b + c_, e_, 1e-9) for a, b, c_, e_ in ((1, -27.2, 13.6, -13.6), (0.5, -54.4, 54.4, 0), (2, -13.6, 3.4, -10.2))))
E_s = sp.simplify(T + Vv)
check("第4章 縮めても広げても上がる（s = 1 で最小）", sp.solve(sp.diff(E_s, s), s) == [1] and sp.diff(E_s, s, 2).subs(s, 1) > 0)
check("第4章 1240 eV·nm は hc（プランク定数と光の速さの積）", near(hc, 1239.84, 0.01))

# ── 第5章 ─────────────────────────────────────────
cards = [(a, b, c) for a in range(3) for b in range(3) for c in range(3) if a + b + c == 2]
check("第5章・図5.1 N = 2 は (2,0,0) の仲間3つと (1,1,0) の仲間3つの6個、l = 2 と 0 で 5 + 1", len(cards) == 6 and sum(1 for k in cards if 2 in k) == 3 and sum(2 * k + 1 for k in (2, 0)) == 6)
check("図5.1 札の名前が6組とも図にある", all(f"$({a}, {b}, {c})$" in FIG for a, b, c in cards))
gs = sp.exp(-(x**2 + y**2 + z**2) / 2)
Hs = lambda g: (-sum(sp.diff(g, k, 2) for k in (x, y, z)) + (x**2 + y**2 + z**2) * g) / 2  # noqa: E731
f200, f110 = (2 * x**2 - 1) * gs, x * y * gs
fr = (2 * (x**2 + y**2 + z**2) - 3) * gs
check("第5章 (2,0,0)、(1,1,0)、2r² − 3 の波は、どれもエネルギー (7/2)ħω", all(sp.simplify(Hs(g) - sp.Rational(7, 2) * g) == 0 for g in (f200, f110, fr)))
check("第5章 3枚を足すと 2(x²+y²+z²) − 3、丸いので L_z をかけると0（L_x、L_y も）", sp.expand((2 * x**2 - 1) + (2 * y**2 - 1) + (2 * z**2 - 1) - (2 * (x**2 + y**2 + z**2) - 3)) == 0 and all(sp.simplify(op(fr)) == 0 for op in (Lx, Ly, Lz)))
check("第5章 いちばん下は (3/2)ħω", sp.simplify(Hs(gs) - sp.Rational(3, 2) * gs) == 0)
check("第5章 一様な A：5 − 2 = 3 − 0 = 3", 5 - 2 == 3 - 0 == 3)
kk, aa = sp.symbols("k a", real=True)
psi1 = sp.exp(sp.I * kk * x)
psi2 = sp.exp(sp.I * (kk - aa) * x)
D = lambda g, A: -sp.I * sp.diff(g, x) - A * g  # noqa: E731
check("第5章 A を a から 0 に選び直すと、運動量 k は k − a に、(p − qA)² の値は同じ", sp.simplify(D(D(psi1, aa), aa) / psi1 - D(D(psi2, 0), 0) / psi2) == 0)
B, qq, mm, ky = sp.symbols("B q m k_y", positive=True)
check("第5章 A = (0, Bx, 0) で (ħk_y − qBx)²/(2m) = mω_c²(x − x₀)²/2、ω_c = qB/m", sp.simplify((ky - qq * B * x) ** 2 / (2 * mm) - mm * (qq * B / mm) ** 2 * (x - ky / (qq * B)) ** 2 / 2) == 0)
wc = QE / ME
check("第5章 1周の時間 2πm/(|q|B) から、角振動数は |q|B/m", rel(2 * math.pi / (2 * math.pi * ME / QE), wc, 1e-12))
check(f"第5章 1 T の電子：間隔 {HBAR * wc / QE:.3e} eV、1 cm² に {QE * 1e-4 / H:.2e} 個、1辺 {math.sqrt(H / QE) * 1e9:.1f} nm", near(HBAR * wc / QE * 1e4, 1.16, 0.005) and near(QE * 1e-4 / H / 1e10, 2.4, 0.05) and near(math.sqrt(H / QE) * 1e9, 64, 0.5))
check(f"第5章 室温 300 K の熱のエネルギー {KB * 300 / QE:.4f} eV は間隔の {KB * 300 / (HBAR * wc):.0f} 倍（200倍以上）", near(KB * 300 / QE, 0.026, 0.0005) and KB * 300 / (HBAR * wc) > 200)
g2 = (np.arange(1, 1300)[:, None] ** 2 + np.arange(1, 1300)[None, :] ** 2).ravel()
b2 = [int(((g2 > 4e5 * k_) & (g2 <= 4e5 * (k_ + 1))).sum()) for k_ in range(4)]
check(f"第5章 面（2方向）の箱の状態を同じ幅ごとに数えると {b2}（1%以内で均等）", max(b2) / min(b2) < 1.01)
# 2次元の状態の数 S m E/(2πħ²) の、幅 ħω_c の分は、磁束の数 qBS/h
check("第5章・図5.2 幅 ħω_c の中の状態の数 = 1つの段の状態の数 qBS/h（均等に並ぶ）", rel(ME * HBAR * wc / (2 * math.pi * HBAR**2), QE / H, 1e-9))

# ── 第6章 ─────────────────────────────────────────
al = sp.symbols("alpha", real=True)
check("第6章 e^{imφ} を α 回すと e^{−imα} がかかる", all(sp.simplify(sp.exp(sp.I * m * (ph - al)) - sp.exp(-sp.I * m * al) * sp.exp(sp.I * m * ph)) == 0 for m in (-1, 0, 1, 2)))
check("第6章 p_x を 90° 回す：−i·e^{iφ} + i·e^{−iφ} = 2sinφ", sp.simplify((-sp.I * sp.exp(sp.I * ph) + sp.I * sp.exp(-sp.I * ph)).rewrite(sp.sin) - 2 * sp.sin(ph)) == 0 and near(abs(np.exp(-1j * q) + 1j), 0, 1e-12))
check("第6章 cos60° = 1/2、sin60° = √3/2、確率 1/4、3/8、3/8（足して1）", near(math.cos(d(60)), 0.5, 1e-12) and near(math.sin(d(60)) ** 2, 0.75, 1e-12) and 1 / 4 + 3 / 8 + 3 / 8 == 1)
lx, ly, lz, lp = lmat(2)
w, U = np.linalg.eigh(ly)
rotm = U @ np.diag(np.exp(-1j * d(60) * w)) @ U.conj().T
pr = np.abs(rotm @ np.array([0, 1, 0])) ** 2
check(f"図6.2 l = 1 の行列で y 軸のまわりに 60° 回した確率 {np.round(pr, 4)}", np.allclose(pr, [3 / 8, 1 / 4, 3 / 8]))
check("図6.2 p_z を y 軸のまわりに +60° 回すと、軸は z から x の側へ倒れる", np.allclose(rot("y", d(60)) @ ez, [math.sin(d(60)), 0, 0.5]))
t10 = d(10)
M = rot("x", t10) @ rot("y", t10) @ rot("x", -t10) @ rot("y", -t10)
ang = math.degrees(math.acos((np.trace(M) - 1) / 2))
axv = np.array([M[2, 1] - M[1, 2], M[0, 2] - M[2, 0], M[1, 0] - M[0, 1]])
axv = axv / np.linalg.norm(axv)
check(f"第6章 10° ずつ回して戻す：残りは {ang:.3f}°、軸の z 成分 {axv[2]:.3f}（ほぼ z 軸、+の向き）", near(ang, 1.7, 0.05) and axv[2] > 0.99)
check(f"第6章 10° = {t10:.4f} rad、2乗 {t10**2:.4f} rad = {math.degrees(t10**2):.3f}°", near(t10, 0.175, 0.0005) and near(t10**2, 0.030, 0.0005) and near(math.degrees(t10**2), 1.7, 0.05))
check("第6章 回しても l は変わらない：L² は Lx、Ly、Lz のどれとも交換", all(np.allclose((lx @ lx + ly @ ly + lz @ lz) @ a, a @ (lx @ lx + ly @ ly + lz @ lz)) for a in (lx, ly, lz)))

levels11 = [round(eps * (nx**2 + 1 + 1), 2) for nx in (1, 2)]
check("図1.1 立方体の横方向だけを変えると全エネルギーは2倍", levels11 == [1.13, 2.26])
check("図6.1 手前を向く軸のまわりに90度回すと横向きから縦向きへ",
      np.allclose(rot("z", math.pi / 2) @ [1, 0, 0], [0, 1, 0]))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
