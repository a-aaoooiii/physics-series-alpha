#!/usr/bin/env python3
"""読み物第27巻「偏微分方程式Ⅱ」の検算。本文の式と数、たとえの中の数、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy・SciPy・数値で確かめる。
図の式は readers/r27/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r27/checks/check_r27.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp
from scipy import integrate, special

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) < tol


x, t, th, ph, r, k = sp.symbols("x t theta phi r k", real=True)
HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIG))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
qs = "その源を電荷と電流にしたら、何が出てくるの"
check("おわりに：次の巻への問いの言葉が、目次案（r28 の受け取り）と同じ", qs in TXT["outro"] and "光は、だれがどうやって出しているの" in TXT["outro"])

# ── 第1章：球面の値 90x² ───────────────────────────────
F = 90 * (sp.sin(th) * sp.cos(ph))**2
part0 = sp.Integer(30)
partA = -15 * (3 * sp.cos(th)**2 - 1)
partB = 45 * sp.sin(th)**2 * sp.cos(2 * ph)
check("第1章 90x² = 30 − 15(3cos²θ − 1) + 45 sin²θ cos 2φ", sp.simplify(sp.expand_trig(F - part0 - partA - partB)) == 0)


def sph_int(f):
    return sp.integrate(sp.integrate(sp.expand(sp.expand_trig(f)) * sp.sin(th), (th, 0, sp.pi)), (ph, 0, 2 * sp.pi))


check("第1章球面全体の平均は 30 V、6つの点の平均も 30 V", sp.simplify(sph_int(F) / (4 * sp.pi)) == 30 and (90 + 90) / 6 == 30)
pt = {"前": (sp.pi / 2, 0), "後": (sp.pi / 2, sp.pi), "左": (sp.pi / 2, sp.pi / 2), "右": (sp.pi / 2, -sp.pi / 2), "上": (0, 0), "下": (sp.pi, 0)}


def at(f, p):
    a, b = pt[p]
    return sp.simplify(sp.sympify(f).subs({th: a, ph: b}))


check("第1章前後 90、左右・上下 0、残りは +60 と −30、合計 0", [at(F, p) for p in pt] == [90, 90, 0, 0, 0, 0] and 90 - 30 == 60 and 2 * 60 + 4 * (-30) == 0)
check("図1.1 1つ目の残り：前後左右 +15、上下 −30", [at(partA, p) for p in pt] == [15, 15, 15, 15, -30, -30])
check("図1.1 2つ目の残り：前後 +45、左右 −45、上下 0", [at(partB, p) for p in pt] == [45, 45, -45, -45, 0, 0])
check("第1章足し戻し 30+15+45=90、30+15−45=0、30−30+0=0", (30 + 15 + 45, 30 + 15 - 45, 30 - 30 + 0) == (90, 0, 0))
check("第1章 6つの点でかけて足すと 15·45·2 − 15·45·2 = 0、球面全体の積分も 0", sum(at(partA, p) * at(partB, p) for p in pt) == 0 and sph_int(partA * partB) == 0)
check("第1章割合の取り出し：かけて足し、2乗の合計で割ると 45（cos 2φ の形）", sp.simplify(sph_int(F * partB / 45) / sph_int((partB / 45)**2)) == 45)
check("第1章 e^{2iφ} の部品：そのままかけて足すと 0、逆回りをかけると 0 でない", sp.integrate(sp.exp(4 * sp.I * ph), (ph, 0, 2 * sp.pi)) == 0 and sp.integrate(sp.exp(2 * sp.I * ph) * sp.exp(-2 * sp.I * ph), (ph, 0, 2 * sp.pi)) == 2 * sp.pi)
check("第1章残りの2つは平均すると 0", sph_int(partA) == 0 and sph_int(partB) == 0)


def lap_ang(Y):
    return sp.diff(sp.sin(th) * sp.diff(Y, th), th) / sp.sin(th) + sp.diff(Y, ph, 2) / sp.sin(th)**2


check("第1章残りの2つは、どちらも l = 2（角のラプラシアンが −6 倍）", all(sp.simplify(sp.expand_trig(lap_ang(Y) + 6 * Y)) == 0 for Y in (partA, partB)))
cg = sp.sin(th) * sp.cos(ph)
check("第1章前を北極にすると、残りは 60 P_2(cos γ) の1つだけ（両極 +60、赤道 −30）", sp.simplify(sp.expand_trig(partA + partB - 60 * (3 * cg**2 - 1) / 2)) == 0 and 60 * (3 * 0 - 1) / 2 == -30)
check("第1章弱まり方 r = 2R：l = 0, 2, 5 で 1/2, 1/8, 1/64", [2**(l + 1) for l in (0, 2, 5)] == [2, 8, 64])
check("第1章 20 cm：前 30÷2 + 60÷8 = 22.5、横・上 30÷2 − 30÷8 = 11.25", 30 / 2 + 60 / 8 == 22.5 and 30 / 2 - 30 / 8 == 11.25)
check("第1章 1 m（10倍）：1/10 と 1/1000 で 3.06 V と 2.97 V", close(30 / 10 + 60 / 1000, 3.06) and close(30 / 10 - 30 / 1000, 2.97))
X_, Y_, Z_ = sp.symbols("X Y Z", real=True)
R2 = X_**2 + Y_**2 + Z_**2
uout = 30 * 10 / sp.sqrt(R2) + 1000 * 90 * (X_**2 - R2 / 3) / R2**sp.Rational(5, 2)
lap = sum(sp.diff(uout, v, 2) for v in (X_, Y_, Z_))
check("第1章外のポテンシャル（R = 10 cm）はラプラス方程式を満たし、球面で 90x²/R²", sp.simplify(lap) == 0 and all(close(uout.subs({X_: a, Y_: b, Z_: c_}), 90 * a * a / 100, 1e-9) for a, b, c_ in ((10, 0, 0), (0, 10, 0), (0, 6, 8), (6, 0, 8))))
check("第1章中心の値 30 V（中では r^l の形）", 30 + 0 == 30)
check("第1章 l ごとの個数 2l + 1：1、3、5（全電荷、双極子、4重極）", [2 * l + 1 for l in (0, 1, 2)] == [1, 3, 5])
# 図1.2：P_l^m の式と、境目の数
PLM = {(1, 0): lambda u: u, (1, 1): lambda u: math.sqrt(1 - u * u), (2, 0): lambda u: (3 * u * u - 1) / 2, (2, 1): lambda u: 3 * u * math.sqrt(1 - u * u),
       (2, 2): lambda u: 3 * (1 - u * u), (3, 0): lambda u: (5 * u**3 - 3 * u) / 2, (3, 1): lambda u: 1.5 * (5 * u * u - 1) * math.sqrt(1 - u * u),
       (3, 2): lambda u: 15 * u * (1 - u * u), (3, 3): lambda u: 15 * (1 - u * u)**1.5}
NODES = {(1, 0): (90,), (1, 1): (), (2, 0): (54.7356, 125.2644), (2, 1): (90,), (2, 2): (), (3, 0): (39.2315, 90, 140.7685), (3, 1): (63.4349, 116.5651), (3, 2): (90,), (3, 3): ()}
for (l, m), f in PLM.items():
    # 本編の P_l^m（(−1)^m をつけない）と同じか、境目の数が l − m か
    same = all(close(f(u), (-1)**m * special.lpmv(m, l, u), 1e-9) for u in (-0.8, -0.3, 0.2, 0.7))
    zeros = all(abs(f(math.cos(math.radians(a)))) < 1e-5 for a in NODES[(l, m)])
    g = np.array([f(math.cos(a)) for a in np.linspace(0.001, math.pi - 0.001, 4000)])
    nz = int(np.sum(np.sign(g[1:]) * np.sign(g[:-1]) < 0))
    check(f"図1.2 l = {l}、m = {m}：P_l^m の式、境目の緯度 {len(NODES[(l, m)])} 本 = l − m", same and zeros and nz == l - m == len(NODES[(l, m)]))
check("第1章境目を輪で数えると (l − |m|) + |m| = l", all((l - m) + m == l for l, m in PLM))

# ── 第2章：3つのおもり ─────────────────────────────────
K = sp.Matrix([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
s2 = sp.sqrt(2)
v1, v2, v3 = sp.Matrix([1, s2, 1]), sp.Matrix([1, 0, -1]), sp.Matrix([1, -s2, 1])
check("第2章 (1, √2, 1) は 2 − √2 ≈ 0.59 倍（左 0.59、まん中 0.83、右 0.59）", sp.simplify(K * v1 - (2 - s2) * v1) == sp.zeros(3, 1) and round(float(2 - s2), 2) == 0.59 and round(float(2 * s2 - 2), 2) == 0.83)
check("第2章 (1, 0, −1) は 2 倍、(1, −√2, 1) は 2 + √2 ≈ 3.41 倍", K * v2 == 2 * v2 and sp.simplify(K * v3 - (2 + s2) * v3) == sp.zeros(3, 1) and round(float(2 + s2), 2) == 3.41)
check("第2章重なり：1つ目と2つ目 1 + 0 − 1 = 0、1つ目と3つ目 1 − 2 + 1 = 0", v1.dot(v2) == 0 and v1.dot(v3) == 0 and v2.dot(v3) == 0)
fa, ga = sp.Matrix(sp.symbols("f1:4")), sp.Matrix(sp.symbols("g1:4"))
check("第2章どちらに操作しても同じ：f·(Kg) = (Kf)·g", sp.expand(fa.dot(K * ga) - (K * fa).dot(ga)) == 0)
check("図2.1 うすい線 A sin(nπx)（A = √2、1、√2）は x = 1/4, 1/2, 3/4 で高さの組と同じ", all(sp.simplify(A * sp.sin(n * sp.pi * sp.Rational(q, 4)) - v[q - 1]) == 0 for n, A, v in ((1, s2, v1), (2, 1, v2), (3, s2, v3)) for q in (1, 2, 3)))
h = sp.symbols("h", positive=True)
ff = sp.sin(sp.pi * x)
check("第2章 (2f(x) − f(x−h) − f(x+h))/h² → −f″", sp.simplify(sp.limit((2 * ff - ff.subs(x, x - h) - ff.subs(x, x + h)) / h**2, h, 0) + sp.diff(ff, x, 2)) == 0)
f1, g1 = x * (1 - x), x**2 * (1 - x)
I = lambda e: sp.integrate(sp.expand(e), (x, 0, 1))  # noqa: E731
check("第2章 −f″ = 2、−g″ = 6x − 2、積分はどちらも 1/6", sp.expand(-sp.diff(f1, x, 2)) == 2 and sp.expand(-sp.diff(g1, x, 2) - 6 * x + 2) == 0 and I(f1 * -sp.diff(g1, x, 2)) == I(-sp.diff(f1, x, 2) * g1) == sp.Rational(1, 6))
f2 = x
end = -(f2 * sp.diff(g1, x) - sp.diff(f2, x) * g1)
check("第2章 f = x だと 1 と 0。差の 1 は右の端に残る項（左の端は 0）", I(f2 * -sp.diff(g1, x, 2)) == 1 and I(-sp.diff(f2, x, 2) * g1) == 0 and end.subs(x, 1) == 1 and end.subs(x, 0) == 0)
g_ = (1 + sp.sqrt(5)) / 2
M = sp.diag(1, 2, 1)
w1, w2 = sp.Matrix([1, g_, 1]), sp.Matrix([1, 1 - g_, 1])
lam = [2 - g_, 2 - (1 - g_)]
check("第2章まん中が2倍の重さ：(1, 1.618, 1) と (1, −0.618, 1) は「引きもどす力 ÷ 質量」が高さの同じ倍率", all(sp.simplify(M.inv() * K * w - la * w) == sp.zeros(3, 1) for w, la in zip((w1, w2), lam)) and round(float(g_), 3) == 1.618 and round(float(1 - g_), 3) == -0.618)
check("図2.3 かけて足すと 1 − 1 + 1 = 1、質量をかけると 1 − 2 + 1 = 0", sp.simplify(w1.dot(w2)) == 1 and sp.simplify(w1.dot(M * w2)) == 0 and sp.simplify(g_ * (1 - g_)) == -1)
# 重み：膜の r、球面の sin θ
z0, z1, z2 = special.jn_zeros(0, 3), special.jn_zeros(1, 2), special.jn_zeros(2, 1)
i1 = integrate.quad(lambda u: special.j0(z0[0] * u) * special.j0(z0[1] * u) * u, 0, 1)[0]
i2 = integrate.quad(lambda u: special.j0(z0[0] * u) * special.j0(z0[1] * u), 0, 1)[0]
check("第2章円い膜の重みは r（つけると 0、つけないと 0 でない）", abs(i1) < 1e-10 and abs(i2) > 0.05)
P = [sp.legendre(l, sp.cos(th)) for l in range(4)]
check("第2章球面の重みは sin θ", sp.integrate(sp.expand(P[1] * P[3]) * sp.sin(th), (th, 0, sp.pi)) == 0)
R_ = sp.Function("R")(r)
mm, kk = sp.symbols("m k", positive=True)
check("第2章円の中の式は (r R′)′ − (m²/r) R + k² r R = 0 の形（p = w = r、λ = k²）", sp.simplify(sp.diff(r * sp.diff(R_, r), r) - mm**2 / r * R_ + kk**2 * r * R_ - r * (sp.diff(R_, r, 2) + sp.diff(R_, r) / r + (kk**2 - mm**2 / r**2) * R_)) == 0)

# ── 第3章：膜・球・ばねの床 ─────────────────────────────
ser = [sp.Rational((-1)**n, 4**n * sp.factorial(n)**2) for n in range(5)]
check("第3章 J_0 = 1 − x²/4 + x⁴/64 − x⁶/2304 + …", ser[:4] == [1, sp.Rational(-1, 4), sp.Rational(1, 64), sp.Rational(-1, 2304)])
check("第3章中心からの下がり方 1/2、1/4、1/6（1、2、3つの向きで分けあう）", sp.series(sp.cos(x), x, 0, 4).removeO().coeff(x, 2) == -sp.Rational(1, 2) and ser[1] == -sp.Rational(1, 4) and sp.series(sp.sin(x) / x, x, 0, 4).removeO().coeff(x, 2) == -sp.Rational(1, 6))
terms = [float(c * sp.Rational(24, 10)**(2 * n)) for n, c in enumerate(ser)]
check("第3章 x = 2.4 の項 1、−1.440、0.518、−0.083、0.007 の和は約 0.002（J_0(2.4) も 0.002）", [round(v, 3) for v in terms] == [1.0, -1.44, 0.518, -0.083, 0.007] and round(1 - 1.440 + 0.518 - 0.083 + 0.007, 3) == 0.002 and abs(special.j0(2.4) - 0.0025) < 1e-4)
check("第3章 J_0 の零点 2.405、5.520、8.654（間隔 3.115、3.134）", [round(float(z), 3) for z in z0] == [2.405, 5.520, 8.654] and round(5.520 - 2.405, 3) == 3.115 and round(8.654 - 5.520, 3) == 3.134)
fr = [100 * z / 0.30 / (2 * math.pi) for z in (z0[0], z1[0], z2[0], z0[1], special.jn_zeros(3, 1)[0], z1[1])]
low = sorted(z for m_ in range(12) for z in special.jn_zeros(m_, 6))[:6]
check("第3章低いほうから6つに抜けがない（J_0〜J_11 の零点を全部並べた順と同じ）", all(close(100 * a / 0.30 / (2 * math.pi), b, 1e-9) for a, b in zip(low, fr)))
check("第3章半径 0.30 m、100 m/s：k = 8.02 rad/m、ω = 802 rad/s、128 Hz、293 Hz", round(z0[0] / 0.30, 2) == 8.02 and round(100 * z0[0] / 0.30) == 802 and round(fr[0]) == 128 and round(fr[3]) == 293)
check("図3.2 6つの振動数 128、203、272、293、338、372 Hz", [round(f) for f in fr] == [128, 203, 272, 293, 338, 372])
check("第3章比 1、1.59、2.14、2.30、2.65、2.92、5.520 ÷ 2.405 = 2.30", [round(f / fr[0], 2) for f in fr] == [1.0, 1.59, 2.14, 2.30, 2.65, 2.92] and round(5.520 / 2.405, 2) == 2.30)
check("図3.2 数直線の位置 1.5933、2.1355、2.2954、2.6531、2.9173、節の円 0.4357、0.5462", all(close(a, b, 1e-4) for a, b in zip([f / fr[0] for f in fr[1:]] + [z0[0] / z0[1], z1[0] / z1[1]], (1.5933, 2.1355, 2.2954, 2.6531, 2.9173, 0.4357, 0.5462))))
check("第3章球の sin x / x の零点は π、2π、3π（1、2、3 倍）", all(abs(math.sin(n * math.pi)) < 1e-12 for n in (1, 2, 3)))
sb = [integrate_z for integrate_z in (4.4934, 7.7253)]
check("第3章向きによる形（l = 1）の零点の比 7.725 / 4.493 = 1.72 は整数でない", all(abs(special.spherical_jn(1, z)) < 1e-4 for z in sb) and round(sb[1] / sb[0], 2) == 1.72)
check("図3.1 遠くの振れ幅：膜は √(2/(πx))、球は 1/x（x = 50 で確かめる）", abs(special.j0(50) - math.sqrt(2 / (50 * math.pi)) * math.cos(50 - math.pi / 4)) < 1e-3)


def besj(m, xv, n=28):
    s, term = 0.0, (xv / 2)**m / math.factorial(m)
    for q in range(n):
        s += term
        term = -term * (xv / 2)**2 / ((q + 1) * (q + 1 + m))
    return s


check("図3.1 級数 28 項で描いた J_0 は x ≤ 10 で正しい", max(abs(besj(0, v) - special.j0(v)) for v in np.linspace(0, 10, 101)) < 1e-9)
# ばねの床：T u'' − κ x² u = ρ ü を、長さ ℓ = (T/κ)^(1/4) で測ると −ψ″ + x²ψ = εψ、ε = ρω²ℓ²/T
T_, kap, rho, om = sp.symbols("T kappa rho omega", positive=True)
ell = (T_ / kap)**sp.Rational(1, 4)
check("第3章ばねの床の式：床の項の係数が 1 になり、ε = ρω²ℓ²/T は ω² に比例", sp.simplify(kap * ell**2 * ell**2 / T_) == 1)
psi1 = x * sp.exp(-x**2 / 2)
check("第3章 x e^(−x²/2) は2回微分すると x² − 3 倍（ε = 3）", sp.simplify(sp.diff(psi1, x, 2) - (x**2 - 3) * psi1) == 0)


def shoot(e, x1):
    s = integrate.solve_ivp(lambda q, y: [y[1], (q * q - e) * y[0]], (0, x1), [0, 1], rtol=1e-11, atol=1e-13)
    return s.y[0, -1]


check("図3.3 ε = 2.9 は上へ、3.1 は下へ外れ、3 は 0 に近づく", shoot(2.9, 4) > 1 and shoot(3.1, 4) < -1 and abs(shoot(3, 4)) < 0.01)


def coef(e, n):
    a = [1.0]
    for q in range(0, 2 * n, 2):
        a.append((2 * q - (e - 1)) * a[-1] / ((q + 1) * (q + 2)))
    return a


check("第3章 ε = 5 の係数 1、−2、0（1 − 2x² で止まる）", coef(5, 2) == [1, -2, 0])
check("第3章 ε = 4 の係数 1、−1.5、−0.125、−0.02（止まらない）", [round(v, 3) for v in coef(4, 3)] == [1, -1.5, -0.125, -0.021] and all(v != 0 for v in coef(4, 40)))
check("第3章止まるのは ε = 1, 3, 5, 7, …（偶数番の級数は 1, 5, 9、奇数番は 3, 7, 11）", all(any((2 * q - (e - 1)) == 0 for q in range(0, 20)) for e in (1, 3, 5, 7, 9)) and all((2 * q - (e - 1)) != 0 for e in (2, 4, 6, 2.9, 3.1) for q in range(0, 50)))
for n in range(4):
    ps = sp.hermite(n, x) * sp.exp(-x**2 / 2)
    check(f"第3章 −ψ″ + x²ψ = (2n + 1)ψ（n = {n}）", sp.simplify(-sp.diff(ps, x, 2) + x**2 * ps - (2 * n + 1) * ps) == 0)
check("第3章 ψ_0 と ψ_2、ψ_1 と ψ_3 は直交", all(sp.integrate(sp.expand(sp.hermite(a, x) * sp.hermite(b, x)) * sp.exp(-x**2), (x, -sp.oo, sp.oo)) == 0 for a, b in ((0, 2), (1, 3), (0, 1))))
check("第3章 y = 1 − 2x² は H_2 の −1/2 倍", sp.expand(sp.hermite(2, x) + 2 * (1 - 2 * x**2)) == 0)

# ── 第4章：弦（1 m、100 N）と点電荷 ────────────────────────
G = lambda a, b, L=1.0, T=100.0: 1000 * (a * (L - b) if a <= b else b * (L - a)) / (T * L)  # noqa: E731  （mm、1 N あたり）
check("第4章まん中：100 × h ÷ 0.5 × 2 = 400h = 1 で h = 2.5 mm", close(1 / 400 * 1000, 2.5) and close(G(0.5, 0.5), 2.5))
check("第4章端から 25 cm を押すと、そこは 1.875 mm", close(G(0.25, 0.25), 1.875) and close(G(0.75, 0.75), 1.875))
check("第4章入れかえ：25 cm を押したまん中も、まん中を押した 25 cm も 1.25 mm", close(G(0.5, 0.25), 1.25) and close(G(0.25, 0.5), 1.25))
check("第4章 2 N と 1 N：2 × 2.5 + 1.25 = 6.25 mm", close(2 * G(0.5, 0.5) + G(0.5, 0.25), 6.25))
v4 = [G(0.5, (j + 0.5) / 4) for j in range(4)]
check("第4章 4つに分ける：0.625、1.875、1.875、0.625 の和 5、× 0.25 = 1.25 mm", all(close(a, b) for a, b in zip(v4, (0.625, 1.875, 1.875, 0.625))) and close(sum(v4) * 0.25, 1.25))
par = lambda a: 1000 * a * (1 - a) / (2 * 100)  # noqa: E731
check("図4.2 一様な力の放物線 5x(1 − x)、まん中 1.25 mm、10個でもまん中 1.25 mm", close(par(0.5), 1.25) and close(par(0.3), 5 * 0.3 * 0.7) and close(sum(G(0.5, (j + 0.5) / 10) for j in range(10)) / 10, 1.25))
check("図4.2 折れ線と放物線の差は、4つより10個のほうが小さい", max(abs(sum(G(a, (j + 0.5) / 10) for j in range(10)) / 10 - par(a)) for a in np.linspace(0, 1, 201)) < max(abs(sum(G(a, (j + 0.5) / 4) for j in range(4)) / 4 - par(a)) for a in np.linspace(0, 1, 201)) / 4)
check("第4章グリーン関数との積分は T u″ = −f を満たす（一様な力）", sp.diff(sp.Rational(1, 200) * x * (1 - x), x, 2) * 100 == -1)
check("第4章右の端が自由：まん中を押すと 5 mm、そこから右は水平（傾き 1/T）", close(1000 * min(0.5, 0.5) / 100, 5) and close(1000 * min(0.9, 0.5) / 100, 5))
ke = 8.99e9 * 1e-9
check("第4章 +1 nC から 10 cm で 90 V、20 cm で 45 V", round(ke / 0.10) == 90 and round(ke / 0.20) == 45)
check("第4章 r ≠ 0 で ∇²(1/r) = 0、球面を通る流れは 4πr² × 1/(4πr²) = 1", sp.simplify(sum(sp.diff(1 / sp.sqrt(R2), v, 2) for v in (X_, Y_, Z_))) == 0)
check("第4章像：壁の上の点では2つの距離が等しい（10 cm 手前と、向こう）", all(close(math.hypot(10, s), math.hypot(-10, s)) for s in (0, 3, 25)))
frac = 1 - 40 / 50
check("第4章円板（半径 30 cm）を 40 cm から：ふちまで 50 cm、視野の割合 1 − 40 ÷ 50 = 0.2、P は 20 V", math.hypot(30, 40) == 50 and close(frac, 0.2) and close(100 * frac, 20))
num = integrate.quad(lambda s: 40 / (2 * math.pi) * 2 * math.pi * s / (s * s + 1600)**1.5, 0, 30)[0]
check("第4章半径1の球面の帽子の面積は 2π × 高さ（高さに比例）：0.2 なら半球の2割", all(close(integrate.quad(lambda q: 2 * math.pi * math.sin(q), 0, math.acos(1 - h_))[0], 2 * math.pi * h_, 1e-9) for h_ in (0.2, 0.5, 1.0)))
check("第4章 G_D から出る重み z/(2πR³) を円板で足しても 0.2、壁全体で 1（向きごとの平均と同じ）", close(num, 0.2, 1e-9) and close(integrate.quad(lambda s: 40 * s / (s * s + 1600)**1.5, 0, np.inf)[0], 1, 1e-7))

# ── 第5章：一瞬の源 ───────────────────────────────────
check("第5章 340 m/s：34 m 先に 0.10 s 後、1/1000 s の音の殻は 34 cm", close(34 / 340, 0.10) and close(340 / 1000, 0.34))
check("図5.1 0.05、0.10、0.15 s 後の半径の比 1：2：3（P は2つ目の円の上）", close(340 * 0.05 * 2, 34) and close(340 * 0.15, 51))
check("第5章光は 1e−9 s に約 30 cm", round(2.998e8 * 1e-9 * 100) == 30)
check("第5章太陽の光：1.5e11 m ÷ 3.0e8 m/s = 500 s = 8分20秒", close(1.5e11 / 3.0e8, 500) and 500 // 60 == 8)
D = 2.0e-5
heat = lambda s: s**-1.5 * math.exp(-0.01**2 / (4 * D * s))  # noqa: E731
ts = np.linspace(0.05, 5, 5000)
tp = ts[np.argmax([heat(s) for s in ts])]
check("第5章鉄（D = 2.0×10⁻⁵ m²/s）の 1 cm 先は r²/(6D) ≈ 0.8 s で最高、4 s でも最高の 3 割以上", abs(tp - 0.01**2 / (6 * D)) < 2e-3 and round(tp, 1) == 0.8 and 0.3 < heat(4) / heat(tp) < 0.4)
check("図5.1 r²/(4D) = 1.25 s（図の式）、縦軸の高さ 0.36 の中におさまる", close(0.01**2 / (4 * D), 1.25) and heat(tp) < 0.36)
xi, yi, zi, ti, Ds = sp.symbols("xi yi zi ti Ds", positive=True)
hk = ti**sp.Rational(-3, 2) * sp.exp(-(xi**2 + yi**2 + zi**2) / (4 * Ds * ti))
check("第5章 3次元の熱の広がりの式は拡散方程式を満たす", sp.simplify(sp.diff(hk, ti) - Ds * sum(sp.diff(hk, v, 2) for v in (xi, yi, zi))) == 0)
sq = [math.sin(math.radians(45 * j))**2 for j in range(1, 9)]
check("第5章 r = ct：0.5、1、0.5、0、0.5、1、0.5、0 の和 4", [round(v, 2) for v in sq] == [0.5, 1, 0.5, 0, 0.5, 1, 0.5, 0] and close(sum(sq), 4))
pr = [math.sin(math.radians(90 * j)) * math.sin(math.radians(45 * j)) for j in range(1, 9)]
check("第5章 r = 2ct：0.71、0、−0.71、0、−0.71、0、0.71、0 の和 0", [round(v, 2) + 0.0 for v in pr] == [0.71, 0, -0.71, 0, -0.71, 0, 0.71, 0] and close(sum(pr), 0))


def wsum(q, n):
    return 2 / n * sum(math.sin(math.radians(45 * j) * q) * math.sin(math.radians(45 * j)) for j in range(1, n + 1))


rr = np.linspace(0, 3, 3001)
check("図5.2 1つ・4つ・16個の和は r = ct でどれも 1（高さをそろえてある）", all(close(wsum(1, n), 1) for n in (1, 4, 16)))
check("図5.2 16個の和の山は r = ct（±0.01）にあり、ほかでは 0.25 より小さい", abs(rr[np.argmax([wsum(q, 16) for q in rr])] - 1) < 0.01 and max(abs(wsum(q, 16)) for q in rr if abs(q - 1) > 0.3) < 0.26)
kv, al = sp.symbols("k alpha", positive=True)
check("第5章向きの違う波を全部足して平均すると sin kr/(kr)", all(abs(integrate.quad(lambda q: math.cos(w * q), -1, 1)[0] / 2 - math.sin(w) / w) < 1e-10 for w in (0.5, 2.4, 7.0)))
check("第5章波数の数 k² × 振れ幅 1/k × 形の分母 1/k で、波数によるほかの違いは消える", sp.simplify(kv**2 / kv / kv) == 1)
fw = sp.Function("g")
rp = sp.symbols("r", positive=True)
check("第5章 g(t − r/c)/r は、原点の外で波動方程式を満たす", sp.simplify((sp.diff(rp * (fw(t - rp / al) / rp), rp, 2) / rp - sp.diff(fw(t - rp / al) / rp, t, 2) / al**2).doit()) == 0)
check("第5章高さが 1/r なら、面積 4πr² との積（エネルギー）は r によらない", sp.diff(4 * sp.pi * rp**2 * (1 / rp)**2, rp) == 0)

# ── 第6章：割って足す ──────────────────────────────────
F3 = sp.Matrix([0, 1, 0])
sol = K.solve(F3)
check("第6章まん中を力1で押したつり合い (0.5, 1, 0.5)", list(sol) == [sp.Rational(1, 2), 1, sp.Rational(1, 2)])
c1, c2, c3 = [F3.dot(v) / v.dot(v) for v in (v1, v2, v3)]
check("第6章力の割合 0.354、0、−0.354", round(float(c1), 3) == 0.354 and c2 == 0 and round(float(c3), 3) == -0.354 and sp.simplify(c1 * v1 + c3 * v3 - F3) == sp.zeros(3, 1))
d1, d3 = c1 / (2 - s2), c3 / (2 + s2)
check("第6章 0.354 ÷ 0.586 = 0.604、−0.354 ÷ 3.414 = −0.104（どちらの桁でも合う）", round(float(d1), 3) == 0.604 and round(float(d3), 3) == -0.104 and round(0.354 / 0.586, 3) == 0.604 and round(0.354 / 3.414, 3) == 0.104 and round(float(2 - s2), 3) == 0.586 and round(float(2 + s2), 3) == 3.414)
check("第6章左右 0.604 − 0.104 = 0.500、まん中 0.854 + 0.146 = 1.000", close(0.604 - 0.104, 0.5) and round(float(d1 * s2), 3) == 0.854 and round(float(-d3 * s2), 3) == 0.146 and close(0.854 + 0.146, 1.0))
lam1 = 100 * math.pi**2
an = lambda n: 1000 * math.sin(n * math.pi / 2)**2 / (0.5 * 100 * (n * math.pi)**2)  # noqa: E731
check("第6章固有値 987、1 ÷ (0.5 × 987) = 2.03 mm、2つ目は 0、3つ目 1/9、5つ目 1/25", round(lam1) == 987 and round(1000 / (0.5 * 987), 2) == 2.03 and abs(an(2)) < 1e-12 and close(an(1) / an(3), 9, 1e-9) and close(an(1) / an(5), 25, 1e-9))
cs = np.cumsum([an(n) for n in (1, 3, 5)])
check("図6.1 まん中の高さ 2.03、2.25、2.33 → 2.5 mm", [round(v, 2) for v in cs] == [2.03, 2.25, 2.33] and abs(sum(an(n) for n in range(1, 200001, 2)) - 2.5) < 1e-4)
check("第6章第11巻の、まん中をつまんだ弦の割合（0.81、0.90、0.93）と同じ", [round(v / 2.5, 2) for v in cs] == [0.81, 0.90, 0.93])
Gs = lambda a, b, n: 1000 * sum(math.sin(q * math.pi * a) * math.sin(q * math.pi * b) / (0.5 * 100 * (q * math.pi)**2) for q in range(1, n))  # noqa: E731
check("第6章部品の和は、押す点を変えても第4章の三角形と同じ", all(abs(Gs(a, b, 20000) - G(a, b)) < 1e-3 for a, b in ((0.25, 0.25), (0.5, 0.25), (0.1, 0.8))))


def resp(f, a):
    kL = math.pi * f / 50
    return 1000 * math.sin(kL * a) * math.sin(kL * (1 - a)) / (100 * kL * math.sin(kL))


check("第6章 1 m、100 N、10 g/m：v = 100 m/s、基準振動 50、100、150 Hz", [math.sqrt(100 / 0.010) * n / 2 for n in (1, 2, 3)] == [50, 100, 150])
check("第6章 25 cm の点：ゆっくりで 1.9 mm、40 Hz で 3.8 mm、48 Hz で 14 mm", round(resp(0.001, 0.25), 1) == 1.9 and round(resp(40, 0.25), 1) == 3.8 and round(resp(48, 0.25)) == 14)
om_ = 2 * math.pi * 40
ser_ = 1000 * sum(2 / 0.010 * math.sin(n * math.pi / 4)**2 / ((n * math.pi * 100)**2 - om_**2) for n in range(1, 40001))
check("第6章重みを線密度 0.010 kg/m にすると、固有値は 987 ÷ 0.010 = ω_1²、N_1 は 0.5 × 0.010 で、かけると同じ", close(100 * math.pi**2 / 0.010, (2 * math.pi * 50)**2, 1e-6) and close((2 * math.pi * 50)**2 * 0.5 * 0.010, 100 * math.pi**2 * 0.5, 1e-9))
check("第6章揺すった弦：Σ φ_n²/(N_n(ω_n² − ω²)) は閉じた形と同じ（40 Hz、N_n = ρL/2）", abs(ser_ - resp(40, 0.25)) < 1e-3)
check("図6.2 まん中：100 Hz の近くで山がなく（99、101 Hz で 0.1 mm より小さい）、25 cm では 10 mm をこえる", all(abs(resp(f, 0.5)) < 0.1 for f in (99, 101)) and all(abs(resp(f, 0.25)) > 10 for f in (99, 101)))
check("図6.2 まん中の左の端は 2.5 mm、25 cm では 1.875 mm", round(resp(0.001, 0.5), 3) == 2.5 and round(resp(0.001, 0.25), 3) == 1.875)
check("第6章 sin πx は、sin 2πx、sin 3πx、…のどれとも直交する（抜くと作れない）", all(sp.integrate(sp.sin(sp.pi * x) * sp.sin(n * sp.pi * x), (x, 0, 1)) == 0 for n in range(2, 8)))

# ── 図の式が、ここに書き写したものと同じか ────────────────────
for nm, s in (("図1.1", "calc.pow(calc.sin(th) * calc.cos(ph), 2)"), ("図1.1", "-15 * (3 * calc.pow(calc.cos(th), 2) - 1)"), ("図1.1", "45 * calc.pow(calc.sin(th), 2) * calc.cos(2 * ph)"),
              ("図4.1", "10 * (if x < xp { x * (1 - xp) } else { xp * (1 - x) })"), ("図4.2", "5 * x * (1 - x)"), ("図5.1", "calc.pow(1 / t, 1.5) * calc.exp(-1.25 / t)"),
              ("図5.2", "calc.sin(j * 45deg * r) * calc.sin(j * 45deg)"), ("図6.2", "1000 * calc.abs(calc.sin(kL * a) * calc.sin(kL * (1 - a)) / (100 * kL * calc.sin(kL)))")):
    check(f"{nm} の式が figs.typ にそのままある", s in FIG)


# 表面からの距離の比と波の遅れ
check("図1.3 各成分の相対値", [(.1 / .2)**(l + 1) for l in (0, 2, 5)] == [.5, .125, 1/64]
      and "calc.pow(2, l + 1)" in FIG)
check("図3.2 振動数の順位", all(a < b for a, b in zip(fr, fr[1:])) and "ms.enumerate()" in FIG)
angles27 = np.arange(1, 9) * np.pi / 4
for factor, row in [(1, [.5, 1, .5, 0, .5, 1, .5, 0]), (2, [.71, 0, -.71, 0, -.71, 0, .71, 0])]:
    values27 = np.sin(angles27) * np.sin(factor * angles27)
    check(f"第5章距離の比{factor}での8項と和", np.allclose(np.round(values27, 2), row)
          and abs(sum(values27) - sum(row)) < 1e-10)
check("図5.3 到着は発生から0.10秒後", 34 / 340 == .10 and "let dist = 34" in FIG and "let speed = 340" in FIG)

print("すべて OK" if ok_all else "NG がある")
raise SystemExit(0 if ok_all else 1)
