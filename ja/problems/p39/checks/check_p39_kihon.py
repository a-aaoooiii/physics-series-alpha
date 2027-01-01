#!/usr/bin/env python3
"""問題集 第39巻「量子力学Ⅱ」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（つなぎの条件の連立1次方程式、差分で解いた固有値、数値積分）で確かめる。各行が OK か NG で始まる。
使い方: python3 -B ja/problems/p39/checks/check_p39_kihon.py"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import brentq

pi = math.pi
C = 0.0381  # ħ²/(2m)（電子、eV·nm²。問題文で与えた値）
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(repr(float(exact)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def close(a, b, tol=1e-9):
    return abs(a - b) <= tol * max(1.0, abs(b))


def step(q):
    """段（手前の波数1、先の波数 q）のつなぎの条件を、連立1次方程式として解いた r、t"""
    A = np.array([[-1, 1], [1j, 1j * q]], dtype=complex)  # −r + t = 1、i r + i q t = i
    return np.linalg.solve(A, np.array([1, 1j]))


def fd_levels(V, x, n):
    """ħ²/2m = 1 のシュレディンガー方程式を差分で解く（両端で0）。"""
    h = x[1] - x[0]
    return eigh_tridiagonal(2 / h**2 + V, -np.ones(len(x) - 1) / h**2, select="i", select_range=(0, n - 1))


# ── 基本1　はね返りの割合から、段を言い当てる ─────────────────
qs = sp.symbols("q", positive=True)
sol = sorted(sp.solve(sp.Eq(((1 - qs) / (1 + qs)) ** 2, sp.Rational(1, 25)), qs))
check("基本1(1) |r|² = 1/25 の k'/k は 2/3 と 3/2 だけ", sol == [sp.Rational(2, 3), sp.Rational(3, 2)])
check("基本1(1) V0 = (1 − q²)E = 5E/9、−5E/4", [1 - v**2 for v in sol] == [sp.Rational(5, 9), sp.Rational(-5, 4)])
for q, r0, t0, d0, nm in ((2 / 3, 0.2, 1.2, 1.44, "上り"), (3 / 2, -0.2, 0.8, 0.64, "下り")):
    r, t = step(q)
    check(f"基本1(2) {nm}：r = {r0}、t = {t0}、段の先の密度 {d0}", close(r, r0) and close(t, t0) and close(abs(t) ** 2, d0))
    sg = 1 if r0 > 0 else -1
    ok = all(close(abs(cmath.exp(1j * z) + r * cmath.exp(-1j * z)) ** 2, 1.04 + sg * 0.40 * math.cos(2 * z)) for z in np.linspace(-9, 0, 50))
    check(f"基本1(2) {nm}：x < 0 の密度 1.04 {'+' if sg > 0 else '−'} 0.40 cos 2kx、山 1.44・谷 0.64、x = 0 で {d0}", ok and close(1.04 + 0.40, 1.44) and close(1.04 - 0.40, 0.64) and close(1.04 + sg * 0.40, d0))
    check(f"基本1(3) {nm}：(k'/k)t² = 0.96 = 24/25、R + T = 1", close(q * abs(t) ** 2, 0.96) and close(abs(r) ** 2 + q * abs(t) ** 2, 1))
check("基本1 運動エネルギー (E − V0)/E = 4/9 で速さ 2/3 倍、9/4 で 3/2 倍", close(math.sqrt(1 - 5 / 9), 2 / 3) and close(math.sqrt(1 + 5 / 4), 1.5))
check("基本1 極限：R → 0 で q → 1（V0 → 0）", all(abs(1 - ((1 - s * 1e-5) / (1 + s * 1e-5)) ** 2) < 1e-4 for s in (1, -1)))
q = math.sqrt(1 - 1 / 3)
check("基本1 誤り V0 = E/3 なら k'/k ≈ 0.82、はね返る割合 約 0.010（0.04 に戻らない）", shown(q, "0.82") and shown(abs(step(q)[0]) ** 2, "0.010"))
check("基本1 誤り T = t² だと上りで 1.44 > 1、下りの和 0.04 + 0.64 = 0.68", 1.2**2 > 1 and close(0.04 + 0.64, 0.68))

# ── 基本2　すき間を変えて、壁の高さを測る ──────────────────────
ln10, ln11 = 2.30, 0.095  # 問題文で与えた値
check("基本2 与えた値 ln10 = 2.30、ln1.1 = 0.095", shown(math.log(10), "2.30") and shown(math.log(1.1), "0.095"))
kap = ln10 / 0.10 / 2
check("基本2(1) 2κ = 23.0、κ = 11.5 /nm、V0 − E = 5.0 eV", close(2 * kap, 23.0) and close(kap, 11.5) and shown(C * kap**2, "5.0"))
E, V0 = 1.0, 1.0 + C * kap**2


def Texact(a):
    return 1 / (1 + V0**2 * math.sinh(kap * a) ** 2 / (4 * E * (V0 - E)))


T = [Texact(a) for a in (0.50, 0.60, 0.70)]
check("基本2(1) 正確な透過率でも、0.10 nm ごとに ln T が 2.30 下がる（κ = 11.5）", abs(math.log(T[0] / T[1]) - 2.30) < 1e-3 and abs(math.log(T[1] / T[2]) - 2.30) < 1e-3)
check("基本2(1) 厚い壁の式の係数は a によらない（正確な式との比が 1）", all(abs(16 * E * (V0 - E) / V0**2 * math.exp(-2 * kap * a) / Texact(a) - 1) < 1e-4 for a in (0.5, 0.6, 0.7)))
check("基本2(2) Δa = 0.095/23.0 ≈ 0.004 nm、その差で電流は 1.1 倍", shown(ln11 / (2 * kap), "0.004") and abs(Texact(0.6 - ln11 / 23.0) / Texact(0.6) - 1.1) < 0.001)
check("基本2(2) 原子の大きさ 0.1〜0.3 nm の数十分の1", 20 < 0.1 / 0.00413 < 80 and 20 < 0.3 / 0.00413 < 80)
check("基本2(3) 0.20 nm 奥の原子は 1/100", abs(Texact(0.70) / Texact(0.50) * 100 - 1) < 0.01)
check("基本2 確かめ κa = 5.75、e^(−2κa) ≈ 10⁻⁵", close(kap * 0.5, 5.75) and shown(math.exp(-11.5) * 1e5, "1"))
check("基本2 誤り 傾き −κ だと κ = 23.0、V0 − E は4倍の約 20 eV", close(C * 23.0**2 / (C * kap**2), 4) and shown(C * 23.0**2, "20"))
kl = 1 / 0.10 / 2
check("基本2 誤り 常用対数の傾きだと κ = 5.0、0.10 nm で e^(−1.0) ≈ 0.37 倍", close(kl, 5.0) and shown(math.exp(-2 * kl * 0.10), "0.37"))

# ── 基本3　次の束縛状態が生まれる瞬間 ──────────────────────────
for j in (1, 2, 3):
    f = lambda u, j=j: math.cos(j * pi * (u + 1) / 2)
    d = lambda u, j=j: -j * pi / 2 * math.sin(j * pi * (u + 1) / 2)
    nodes = sum(1 for a, b in zip(np.linspace(-1, 1, 1000)[:-1], np.linspace(-1, 1, 1000)[1:]) if f(a) * f(b) < 0)
    check(f"基本3(1) j = {j}：両端で傾き0、節は {j} 個", abs(d(-1)) < 1e-12 and abs(d(1)) < 1e-12 and nodes == j)
e = [C * 9.87 * j**2 / 0.80**2 for j in (1, 2, 3)]
check("基本3(2) 0.59、2.35、5.29 eV", shown(e[0], "0.59") and shown(e[1], "2.35") and shown(e[2], "5.29") and e[1] < 3.0 < e[2])


def nbound(V, half=0.40, wide=12.0):
    """深さ V（eV）の有限井戸の束縛状態の数を、差分で数える（箱の半分の幅 wide nm）"""
    x = np.linspace(-wide, wide, 24001)[1:-1]
    w = fd_levels(np.where(np.abs(x) < half, 0.0, V / C), x, 6)[0]
    return int(np.sum(w * C < V * (1 - 1e-9)))


check("基本3(2) 深さ 3.0 eV の井戸の束縛状態は、数値で解いて3つ", nbound(3.0) == 3)
check("基本3(2) 境目の前後で数が変わる：0.45 eV で1、0.80 eV で2、2.0 eV で2、2.8 eV で3", [nbound(v) for v in (0.45, 0.80, 2.0, 2.8)] == [1, 2, 2, 3])
R = math.sqrt(3.0 / C) * 0.40
check("基本3 確かめ R ≈ 3.55、2R/π ≈ 2.26 で3つ", shown(R, "3.55") and shown(2 * R / pi, "2.26") and math.ceil(2 * R / pi) == 3)
w = [C * 9.87 * j**2 / 0.40**2 for j in (1, 2)]
check("基本3 誤り 幅に a を入れると 2.35、9.40 eV で、3.0 eV の井戸は2つになる", shown(w[0], "2.35") and shown(w[1], "9.40") and w[0] < 3.0 < w[1])

# ── 基本4　まんなかが平らな波動関数（c = 1、ε = 1） ──────────────


def box(V1, b=1.0, n=2):
    x = np.linspace(-(b + 1), b + 1, 8003)[1:-1]
    return x, *fd_levels(np.where(np.abs(x) < b, V1, 0.0), x, n)


for b in (0.5, 1.0, 2.0):
    x, w, v = box(pi**2 / 4, b)
    g = np.abs(v[:, 0])
    mid = np.abs(x) < b
    check(f"基本4(1)(2) b = {b}c：V1 = π²/4 のとき E = V1、まんなかは平ら、確率 2b/(2b + c)", abs(w[0] / (pi**2 / 4) - 1) < 2e-3 and np.ptp(g[np.abs(x) < 0.98 * b]) / g.max() < 5e-3 and abs(np.sum(g[mid] ** 2) - 2 * b / (2 * b + 1)) < 2e-3)
check("基本4 π²/4 = 2.47、π² = 9.87", shown(pi**2 / 4, "2.47") and shown(pi**2, "9.87"))


def cond(e, V1):
    """基底状態（偶関数）の、壁での値（x = 1 でつないで x = 2 まで）"""
    k = math.sqrt(e)
    q = cmath.sqrt(e - V1)
    f, d = cmath.cos(q).real, (-q * cmath.sin(q)).real
    return f * math.cos(k) + d / k * math.sin(k)


for V1, lo, hi, txt, fig in ((0.0, 0.1, 2.0, "0.62", 0.61685), (1.0, 0.5, 2.4, "1.41", 1.41105), (6.0, 2.0, 5.9, "4.29", 4.28735)):
    e = brentq(cond, lo, hi, args=(V1,))
    check(f"基本4(3) V1 = {V1:g}ε の基底状態は {txt}ε（図の値 {fig}）", shown(e, txt) and abs(e - fig) < 1e-5 and abs(box(V1)[1][0] / e - 1) < 3e-3)
k = math.sqrt(4.28735)
p = math.sqrt(6 - 4.28735)
check("基本4 図2 V1 = 6ε の φ のいちばん大きい値 2.26248（まんなかを1として）、くぼみになる", k > pi / 2 and abs(math.cosh(p) / math.sin(k) - 2.26248) < 1e-4)
z = brentq(lambda y: math.sin(y) + y * math.cos(y), 1.6, 3.1)
check("基本4(4) tan z = −z のいちばん小さい解 2.03（図の値 2.02876）、V1 = 4.12ε", shown(z, "2.03") and abs(z - 2.02876) < 1e-5 and shown(2.03**2, "4.12") and shown(z * z, "4.12"))
x, w, v = box(z * z)
i = (np.abs(x) < 0.98) & (np.abs(x) > 0.02)
check("基本4(4) その V1 で、2番目の状態の E = V1、まんなかで φ/x が一定、節は1つ", abs(w[1] / z**2 - 1) < 2e-3 and np.ptp(v[i, 1] / x[i]) / abs(v[i, 1] / x[i]).max() < 1e-2 and int(np.sum(v[:-1, 1] * v[1:, 1] < 0)) == 1)
check("基本4 確かめ b → 0 で π²/4 は幅 2c の無限井戸の E1、kc = π は E2", close(pi**2 / 2**2, pi**2 / 4) and close(4 * pi**2 / 2**2, pi**2))
z2 = brentq(lambda y: math.sin(y) - y * math.cos(y), 4.0, 4.6)
check("基本4 誤り tan z = z のいちばん小さい解 4.49 > π（両側に節ができる）", shown(z2, "4.49") and z2 > pi)
check("基本4 誤り kc = π だと 9.87ε。V1 = 6ε で、もう E < V1", 4.28735 < 6 < pi**2)
ws = [box(V)[1][:2] for V in (200.0, 2000.0)]
check("基本4 もう一歩 V1 を高くすると、下の2つの準位が 9.87ε に下から近づく", all(a < pi**2 for u in ws for a in u) and all(abs(ws[1][n] - pi**2) < abs(ws[0][n] - pi**2) for n in (0, 1)) and abs(ws[1][0] / pi**2 - 1) < 0.05)

# ── 基本5　重い水素の分子は、切れにくい ─────────────────────────
wH, De, kT = 0.54, 4.75, 0.0259
wD = wH / math.sqrt(2)
check("基本5(1) ħω_D ≈ 0.382 eV（約 0.38）、零点エネルギー 0.27 eV と 0.191 eV（約 0.19）", shown(wD, "0.382") and shown(wD, "0.38") and close(wH / 2, 0.27) and shown(wD / 2, "0.19") and shown(wD / 2, "0.191"))
check("基本5(2) 4.48 eV と 4.56 eV", close(De - wH / 2, 4.48) and shown(De - wD / 2, "4.56"))
dE = (wH - wD) / 2
check("基本5(3) 差 0.079 eV（丸めた値の引き算では 0.08）、指数 3.1、約20倍（1けた）", shown(4.56 - 4.48, "0.08") and shown(dE, "0.079") and shown(dE / kT, "3.1") and shown(math.exp(dE / kT) / 10, "2") and shown(math.exp(3) / 10, "2"))
check("基本5 確かめ 0.27 × 0.293 ≈ 0.079、3000 K で指数 0.31、約 1.4 倍", shown(1 - 1 / math.sqrt(2), "0.293") and shown(0.27 * 0.293, "0.079") and shown(dE / kT / 10, "0.31") and shown(math.exp(dE / kT / 10), "1.4"))
check("基本5 誤り ħω が半分だと零点 0.135 eV、e^5.2 ≈ 180 倍", close(wH / 4, 0.135) and shown((0.27 - 0.135) / kT, "5.2") and shown(math.exp(5.2) / 10, "18") and shown(math.exp(0.135 / kT) / 10, "18"))
check("基本5 誤り 足すと 5.02 eV で、D2 のほうが小さくなる", close(De + 0.27, 5.02) and De + wD / 2 < De + wH / 2)
mu = (1 * 2 / 3) / (1 / 2)
check("基本5 もう一歩 HD：換算質量 4/3 倍、零点 0.23 eV、4.52 eV", close(mu, 4 / 3) and shown(0.27 / math.sqrt(mu), "0.23") and shown(De - 0.27 / math.sqrt(mu), "4.52"))

# ── 基本6　直交と節だけで、上の状態を作る（ℓ = 1） ──────────────
x, c1, c2 = sp.symbols("x c1 c2", real=True)


def G(f, w=1):
    return sp.integrate(sp.expand(f) * sp.exp(-w * x**2), (x, -sp.oo, sp.oo))


I0 = G(1)
check("基本6 与えた積分 x² で I0/2、x⁴ で 3I0/4", sp.simplify(G(x**2) - I0 / 2) == 0 and sp.simplify(G(x**4) - 3 * I0 / 4) == 0)
c = sp.solve(G(x**2 - c1), c1)[0]
cp = sp.solve(G(x * (x**3 - c1 * x)), c1)[0]
check("基本6(2) c = 1/2、c' = 3/2", c == sp.Rational(1, 2) and cp == sp.Rational(3, 2))
check("基本6(2) パリティのちがう組は、c、c' がどんな値でも直交する", G(x * (x**2 - c1)) == 0 and G(x**3 - c1 * x) == 0 and sp.simplify(G((x**2 - c2) * (x**3 - c1 * x))) == 0)
check("基本6(3) 節 ±0.71ℓ、±1.22ℓ で、3つの範囲に1つずつ", shown(math.sqrt(0.5), "0.71") and shown(math.sqrt(1.5), "1.22") and -math.sqrt(1.5) < -math.sqrt(0.5) < 0 < math.sqrt(0.5) < math.sqrt(1.5))


def ratio0(poly, w=sp.Rational(1, 2)):
    f = poly * sp.exp(-w * x**2)
    return sp.limit(sp.diff(f, x, 2) / f, x, 0)


check("基本6(4) φ''/φ → −5、−7（E = 5/2、7/2 ħω）", ratio0(x**2 - c) == -5 and ratio0(x**3 - cp * x) == -7)
for nm, poly, En in (("φ2", x**2 - c, sp.Rational(5, 2)), ("φ3", x**3 - cp * x, sp.Rational(7, 2)), ("φ4", x**4 - 3 * x**2 + sp.Rational(3, 4), sp.Rational(9, 2))):
    f = poly * sp.exp(-x**2 / 2)
    check(f"基本6 {nm} が方程式を満たす（E = {En} ħω）", sp.simplify(-sp.diff(f, x, 2) / 2 + x**2 / 2 * f - En * f) == 0)
sr = lambda poly, n: sp.series(poly * sp.exp(-x**2 / 2), x, 0, n).removeO()
check("基本6(4) 展開 −1/2 + 5x²/4、−3x/2 + 7x³/4", sp.expand(sr(x**2 - c, 3) - (-sp.Rational(1, 2) + sp.Rational(5, 4) * x**2)) == 0 and sp.expand(sr(x**3 - cp * x, 4) - (-sp.Rational(3, 2) * x + sp.Rational(7, 4) * x**3)) == 0)
check("基本6 確かめ φ0、φ1 では −1、−3", ratio0(sp.Integer(1)) == -1 and ratio0(x) == -3)
cw = sp.solve(G(x**2 - c1, sp.Rational(1, 2)), c1)[0]
check("基本6 誤り 重みを1つ分にすると c = 1、φ''/φ → −3（φ1 と同じ 3/2 ħω）", cw == 1 and ratio0(x**2 - cw) == -3)
check("基本6 誤り 指数関数を1とみなすと、どちらも −4（2 ħω）", ratio0(x**2 - c, 0) == -4 and ratio0(x**3 - cp * x, 0) == -4)
s4 = sp.solve([G(x**4 + c1 * x**2 + c2), G((x**2 - c) * (x**4 + c1 * x**2 + c2))], [c1, c2])
check("基本6 もう一歩 φ4 の多項式 x⁴ − 3x² + 3/4", s4[c1] == -3 and s4[c2] == sp.Rational(3, 4))
ys = np.linspace(0, 4, 400001)
check("基本6 図1 のそろえ方 0.5730、0.67782", abs(np.abs((ys**2 - 0.5) * np.exp(-ys**2 / 2)).max() - 0.5730) < 5e-5 and abs(np.abs((ys**3 - 1.5 * ys) * np.exp(-ys**2 / 2)).max() - 0.67782) < 5e-6)

# ── 基本7　縞の位置で、井戸か壁かを見分ける（k = 1、mα/ħ² = 1） ───


def delta(beta):
    """傾きのとび −2βkφ(0)（β > 0 が引力）のつなぎの条件を、連立1次方程式で解いた r、t（k = 1）"""
    A = np.array([[-1, 1], [1j, 1j + 2 * beta]], dtype=complex)  # −r + t = 1、it − i(1 − r) = −2βt
    return np.linalg.solve(A, np.array([1, 1j]))


for beta, nm, mn, mx in ((1.0, "引力", -1 / 16, -5 / 16), (-1.0, "斥力", -7 / 16, -3 / 16)):
    r, t = delta(beta)
    check(f"基本7(1) {nm}：r = (−1 {'+' if beta > 0 else '−'} i)/2、t = (1 {'+' if beta > 0 else '−'} i)/2、R = 1/2", close(r, (-1 + beta * 1j) / 2) and close(t, (1 + beta * 1j) / 2) and close(abs(r) ** 2, 0.5))
    dens = lambda u: abs(cmath.exp(2j * pi * u) + r * cmath.exp(-2j * pi * u)) ** 2
    form = lambda u: 1.5 + math.sqrt(2) * math.cos(4 * pi * u - beta * 3 * pi / 4)
    check(f"基本7(2) {nm}：密度が 3/2 + √2 cos(2kx ∓ 135°)、x = 0 で 1/2 = |t|²", all(close(dens(u), form(u)) for u in np.linspace(-1, 0, 41)) and close(dens(0), 0.5) and close(abs(t) ** 2, 0.5))
    u = np.linspace(-0.49999, 0, 500001)
    d = np.abs(np.exp(2j * pi * u) + r * np.exp(-2j * pi * u)) ** 2
    check(f"基本7(2) {nm}：いちばん近い谷 {mn}λ、山 {mx}λ、値 0.086 と 2.91", abs(u[d.argmin()] - mn) < 1e-5 and abs(u[d.argmax()] - mx) < 1e-5 and shown(d.min(), "0.086") and shown(d.max(), "2.91"))
    s = (dens(0) - dens(-1e-7)) / (1e-7 * 2 * pi)  # kx での傾き
    check(f"基本7(3) {nm}：すぐ左の |φ|² の傾きは {'+' if beta > 0 else '−'}2k", abs(s - 2 * beta) < 1e-4)
check("基本7 確かめ E → 0（β → ±∞）で r → −1、x = 0 の値が0", all(abs(delta(b)[0] + 1) < 1e-3 for b in (1e4, -1e4)))
check("基本7 確かめ 山と谷の平均 1.5、間隔 4λ/16", shown((2.914 + 0.086) / 2, "1.5") and close(-1 / 16 + 5 / 16, 0.25) and close(-3 / 16 + 7 / 16, 0.25))
check("基本7 誤り 偏角を −45° とすると x = 0 で 2.5", close(1.5 + math.sqrt(2) * math.cos(pi / 4), 2.5))

# ── 基本8　帯の端の波を描く（a = 1） ───────────────────────────
F = lambda y, P: math.cos(y) + P * math.sin(y) / y
check("基本8(1) ka = π では、どの P でも右辺が −1（cos Ka = cos π）", all(close(F(pi, P), -1) for P in (0.1, 3, 50)))
low = lambda P: brentq(lambda y: F(y, P) - 1, 1e-6, pi - 1e-9)
for P in (0.5, 3.0, 20.0):
    y = low(P)
    jump = y * math.sin(y / 2) - (-y * math.sin(y / 2))  # 右の傾き − 左の傾き
    check(f"基本8(2) P = {P:g}：Ka = 0 の解で (ka/2)tan(ka/2) = P/2、傾きのとび 2Pφ", close(y / 2 * math.tan(y / 2), P / 2, 1e-6) and close(jump, 2 * P * math.cos(y / 2), 1e-6))
y3 = low(3.0)
check("基本8(3) P = 3 の下の端 ka = 1.98（1.976）、3.9E0、上の端 9.9E0、壁の上の値 0.55", shown(y3, "1.98") and shown(y3, "1.976") and abs(y3 - 1.97648) < 1e-5 and shown(1.98**2, "3.9") and shown(y3**2, "3.9") and shown(pi**2, "9.9") and shown(math.cos(0.99), "0.55"))
check("基本8(3) tan 0.99 = 1.52、0.99 × 1.52 ≈ 1.50", shown(math.tan(0.99), "1.52") and shown(0.99 * 1.52, "1.50"))
check("基本8(4) 弱い壁で (ka)² ≈ 2P（E ≈ λ/a）", all(abs(low(P) ** 2 / (2 * P) - 1) < P for P in (0.1, 0.01, 0.001)))
lam, a, m, hb = sp.symbols("lambda a m hbar", positive=True)
check("基本8(4) 2P E0 = λ/a", sp.simplify(2 * (m * lam * a / hb**2) * hb**2 / (2 * m * a**2) - lam / a) == 0)
check("基本8(4) 強い壁で ka → π", pi - low(1e4) < 1e-3)
check("基本8 確かめ −0.40 + 1.39 = 0.99", shown(math.cos(1.98), "-0.40") and shown(3 * math.sin(1.98) / 1.98, "1.39") and shown(F(1.98, 3), "0.99"))
ye = 2 * brentq(lambda u: u * math.tan(u) - 3, 0.1, 1.5)
check("基本8 誤り とびを片側だけにすると ka ≈ 2.38、右辺は約 0.14", shown(ye, "2.38") and shown(F(ye, 3), "0.14"))
y2 = brentq(lambda y: F(y, 3.0) + 1, pi + 0.1, 2 * pi - 0.1)
check("基本8 もう一歩 2番目の帯の下の端 −(ka/2)cot(ka/2) = P/2、ka ≈ 4.35", close(-(y2 / 2) / math.tan(y2 / 2), 1.5, 1e-6) and shown(y2, "4.35") and y2 > pi)

# ── 基本9　狭い通路に入れない粒子 ──────────────────────────────
p2 = 9.87
check("基本9(1) 狭いほうの下限 0.15 eV < 1.0 eV < 無限井戸の 1.50 eV（下限の π² 倍、約10倍）", shown(C / 0.25, "0.15") and shown(p2 * C / 0.25, "1.50") and C / 0.25 < 1.0 < p2 * C / 0.25 and shown(p2, "10"))
check("基本9(2) U は、広いほうで 0.376（0.38）eV、狭いほうで4倍の 1.50 eV", shown(p2 * C, "0.376") and shown(p2 * C, "0.38") and shown(4 * p2 * C, "1.50"))
W, X, Y, A0 = sp.symbols("W X Y A0", positive=True)
ph = sp.Function("phi")
psi = ph(X) * sp.sin(sp.pi * Y / W)
check("基本9(2) 変数分離で −φ'' + (π/W)²φ が残る", sp.simplify((-sp.diff(psi, X, 2) - sp.diff(psi, Y, 2)) / sp.sin(sp.pi * Y / W) - (-sp.diff(ph(X), X, 2) + (sp.pi / W) ** 2 * ph(X))) == 0)
check("基本9(2) 段の高さ 3 × 0.376 ≈ 1.13 eV、進む向き 0.62 eV", shown(3 * p2 * C, "1.13") and shown(1.0 - p2 * C, "0.62"))
kn = math.sqrt((4 * p2 * C - 1.0) / C)
check("基本9(2) κ ≈ 3.6 /nm、1/(2κ) ≈ 0.14 nm", shown(kn, "3.6") and shown(1 / (2 * kn), "0.14") and shown(math.sqrt(0.50 / C), "3.6"))
check("基本9(2) 横の2番目の状態は、広いほうでも 1.50 eV（1.0 eV の電子は使えない）", 4 * p2 * C > 1.0)
check("基本9(3) いちばん狭い幅 0.61 nm（√0.0381 = 0.195）", shown(math.sqrt(C), "0.195") and shown(pi * math.sqrt(C), "0.61") and shown(3.14 * 0.195, "0.61"))
check("基本9 確かめ k ≈ 5.1 /nm、波長 1.23 nm、その半分が 0.61 nm", shown(1 / 0.195, "5.1") and shown(2 * pi * math.sqrt(C), "1.23") and shown(pi * math.sqrt(C), "0.61"))
check("基本9 誤り 幅が半分で2倍だと 0.75 eV（正しくは4倍）", shown(2 * p2 * C, "0.75") and 0.75 < 1.0)
sy = math.sqrt(quad(lambda s: (s - 0.5) ** 2 * 2 * math.sin(pi * s) ** 2, 0, 1)[0])
check("基本9 σ_y は W/2 以下、無限井戸の σ_y σ_p = 0.568ħ ≥ ħ/2", sy <= 0.5 and shown(sy * pi, "0.568"))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
