#!/usr/bin/env python3
"""読み物 第45巻「量子統計」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、本文とは独立に確かめる。
定数は CODATA の値、物質の値（銅の電子の数密度、デバイ温度、窒素・HD の段、白色矮星の質量と半径）は本編 第45巻と同じ値。
図の式は readers/r45/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r45/checks/check_r45.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import re
import sys

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
CH = {i: (HERE / f"ch{i}.typ").read_text() for i in range(1, 7)}
OUT = (HERE / "outro.typ").read_text()
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def ab(a, b, tol):
    return abs(a - b) <= tol


def has(ch, *ws):
    """本文に、その数がその形で書いてあること（本文を直したら、ここで気づく）"""
    t = CH[ch] if ch in CH else OUT
    return all(w in t for w in ws)


h = 6.62607015e-34
hb = h / (2 * math.pi)
kB = 1.380649e-23
NA = 6.02214076e23
R = kB * NA
me = 9.1093837e-31
ev = 1.602176634e-19
u = 1.66053907e-27
G = 6.6743e-11
c = 2.99792458e8
sig = math.pi**2 * kB**4 / (60 * hb**3 * c**2)
bW = h * c / (4.965114 * kB)
Msun = 1.989e30
atm = 101325.0
lam = lambda m, T: h / math.sqrt(2 * math.pi * m * kB * T)  # noqa: E731


def simpson(f, a, b, n=2000):
    s = f(a) + f(b)
    d = (b - a) / n
    for i in range(1, n):
        s += f(a + i * d) * (4 if i % 2 else 2)
    return s * d / 3


# ── 見取り図 ────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^\n]*?\),\s*(\d)\)", FIG))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が、章のファイル {chs} をすべて指す（第6章は2か所）", tags == [1, 2, 3, 4, 5, 6, 6] and chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
D = list(itertools.product(range(3), repeat=2))
B = list(itertools.combinations_with_replacement(range(3), 2))
F = list(itertools.combinations(range(3), 2))
check("第1章・図1.1 2個を3つの箱へ：番号つき 9、何個でも 6、1個まで 3", (len(D), len(B), len(F)) == (9, 6, 3))
same = [sum(a == b for a, b in s) for s in (D, B, F)]
check("第1章・図1.1 そろう入れ方は 3、3、0（割合 1/3、1/2、0）", same == [3, 3, 0] and sp.Rational(3, 9) == sp.Rational(1, 3) and sp.Rational(3, 6) == sp.Rational(1, 2))
check("第1章 別々の箱の入れ方は番号つきで2回ずつ（6 = 2×3）、9÷2 = 4.5", len(D) - same[0] == 2 * len(F) and 9 / 2 == 4.5)
n100 = 100
nb, nf = math.comb(n100 + 1, 2), math.comb(n100, 2)
check("第1章 箱100個：5000、5050、4950 で、差は 1%", 100 * 100 / 2 == 5000 and nb == 5050 and nf == 4950 and abs(nb / 5000 - 1) <= 0.01 + 1e-12 and abs(nf / 5000 - 1) <= 0.01 + 1e-12)
Ncu_spoon = 30 / 63.546 * NA
check(f"第1章 銅のスプーン 30 g ほどで自由な電子 {Ncu_spoon:.1e} 個（10の23乗個くらい）", 1e23 < Ncu_spoon < 1e24)
r, k = sp.symbols("r k", positive=True)
half = sp.Rational(1, 2)
check("第1章 r = 1/2：フェルミ (1/2)/(3/2) = 1/3", half / (1 + half) == sp.Rational(1, 3))
Zb = sp.summation(half**k, (k, 0, sp.oo))
Sb = sp.summation(k * half**k, (k, 0, sp.oo))
check("第1章 r = 1/2：ボースの重みの和 2、個数×重みの和 2、平均 1", Zb == 2 and Sb == 2 and Sb / Zb == 1)
xs = sum(0.5**n / math.factorial(n) for n in range(40))
check("第1章 番号をつけて数え n! で割ると、平均は r（r = 1/2）", ab(sum(n * 0.5**n / math.factorial(n) for n in range(40)) / xs, 0.5, 1e-12))
check("第1章 1/3 = 1÷(2+1)、1 = 1÷(2−1)。一般に r/(1±r) = 1/(1/r ± 1)", sp.simplify(r / (1 + r) - 1 / (1 / r + 1)) == 0 and sp.simplify(r / (1 - r) - 1 / (1 / r - 1)) == 0)
check("第1章 1/e ≈ 0.37、r = 1/2 は図の横軸で ln 2 ≈ 0.69", ab(1 / math.e, .37, .003) and ab(math.log(2), .693, .001) and "let xr = calc.ln(2)" in FIG)
fF = lambda x: 1 / (math.exp(x) + 1)  # noqa: E731
fB = lambda x: 1 / (math.exp(x) - 1)  # noqa: E731
check("第1章 5倍上で 0.0067 個と 0.0068 個", round(fF(5), 4) == .0067 and round(fB(5), 4) == .0068 and has(1, "0.0067 個", "0.0068 個"))
check("第1章・図1.2 フェルミ粒子：μ の 3k_BT 下で 0.95 個（ほとんど埋まる）、すぐ下では半分ほど", fF(-3) > .95 and .5 < fF(-.1) < .55)
check("図1.2 3つの点：1、1/2、1/3 と、曲線の式", ab(fB(math.log(2)), 1, 1e-12) and ab(math.exp(-math.log(2)), .5, 1e-12) and ab(fF(math.log(2)), 1 / 3, 1e-12) and "1 / (calc.exp(x) - 1)" in FIG and "1 / (calc.exp(x) + 1)" in FIG)

# ── 第2章 ─────────────────────────────────────────
ncu = 8.47e28
eF = hb**2 / (2 * me) * (3 * math.pi**2 * ncu)**(2 / 3)
TF = eF / kB
vF = math.sqrt(2 * eF / me)
check("第2章 銅 1 mol は約 64 g", round(63.546) == 64)
check("第2章 原子のゆれ 3R = 24.9 J、電子の予想 1.5R = 12.5 J、合わせて約 37 J", ab(3 * R, 24.9, .05) and ab(1.5 * R, 12.5, .05) and ab(4.5 * R, 37, .5))
check("第2章 半径2倍の球で点は8倍、エネルギーは4倍（高さ4倍までに状態8倍）", 2**3 == 8 and 2**2 == 4 and ab(4**1.5, 8, 1e-12))
cnt = lambda rr: sum(1 for a in range(-41, 42) for b in range(-41, 42) for d in range(-41, 42) if a * a + b * b + d * d <= rr * rr)  # noqa: E731
q = cnt(40) / cnt(20)
check(f"第2章 格子の点を数える：半径 20 → 40 で {q:.2f} 倍（約8倍）", ab(q, 8, .1))
# 第41巻の数え方（正の整数、間隔 π/L、球の8分の1）と、この章の数え方（正負と0、間隔 2π/L、球の全体）
wall = sum(1 for a in range(1, 81) for b in range(1, 81) for d in range(1, 81) if a * a + b * b + d * d <= 6400)
check(f"第2章 壁ではね返る波で数えても、左右に進む波で数えても、状態の数は同じ（体積では 1/8 × 2³ = 1。80π/L まで数えると {wall} と {cnt(40)}、大きな箱ほど近づく）", 2**3 / 8 == 1 and rel(wall, cnt(40), .04))
check(f"第2章 銅 ε_F = {eF / ev:.2f} eV、T_F = {TF:.3g} K（約8万 K）、速さ {vF / 1e3:.0f} km/s（約1600 km/s）", ab(eF / ev, 7.0, .06) and rel(TF, 8e4, .03) and rel(vF, 1.6e6, .02))
kT = kB * 300
check(f"第2章 300 K の k_BT = {kT / ev:.4f} eV。7.0 eV の {eF / kT:.0f} 分の1（270分の1ほど）", ab(kT / ev, .026, .0002) and rel(eF / kT, 270, .02))
check(f"第2章 動ける電子は {1 / (1.5 * kT / eF):.0f} 個に1個（180個に1個）。数の割合は高さの割合の1.5倍（g(ε_F) = 3N/2ε_F）", rel(1 / (1.5 * kT / eF), 180, .02))


def ways(q, n=10):
    """高さ1〜n に1人ずつ並んだ n 人に、合わせて q 段ぶんを渡す並び方（番号なし）と、動いた人の数の最大"""
    base = set(range(1, n + 1))
    res = []
    for s in itertools.combinations(range(1, n + q + 1), n):
        if sum(s) - sum(base) == q:
            res.append(s)
    return res


w1, w3 = ways(1), ways(3)
check("第2章・図2.2 1段ぶんなら1通り（10番が上がる）", len(w1) == 1 and w1[0] == tuple(range(1, 10)) + (11,))
check("第2章 3段ぶんでも、下の7人はどの並び方でも動かない（動くのは上の3人まで）", all(set(range(1, 8)) <= set(s) for s in w3) and any(8 not in s for s in w3))
Ce = math.pi**2 / 2 * R * 300 / TF
check(f"第2章 銅の電子の熱容量 {Ce:.3f} J（約0.15 J）、12.5 J の {Ce / (1.5 * R) * 100:.2f}%（1.2%）", ab(Ce, .15, .002) and ab(Ce / (1.5 * R), .012, .0002))
check("第2章 自由に受け取れるとき（3/2）に対する割合は、T/T_F の π²/3 ≈ 3.3 倍（3.3 × 1/270 で 1.2%）", ab(math.pi**2 / 2 / 1.5, 3.3, .02) and ab(3.3 / 270, .012, .0003) and has(2, "約3.3倍"))
check("第2章 測定値 6.95e-4 は、自由な電子の計算 5.0e-4 の約1.4倍", ab(6.95e-4 / (math.pi**2 / 2 * R / TF), 1.4, .03))
x = sp.symbols("x", real=True)
I2 = simpson(lambda t: t * t * math.exp(t) / (math.exp(t) + 1)**2, -40, 40)
check("第2章 電子比熱の係数：∫x²eˣ/(eˣ+1)² = π²/3 と g(ε_F) = 3N/2ε_F から π²/2", ab(I2, math.pi**2 / 3, 1e-8) and sp.Rational(3, 2) / 3 == sp.Rational(1, 2))
KT = .08
MU = 1 - math.pi**2 / 12 * KT**2
g = lambda e: 1.5 * math.sqrt(e)  # noqa: E731
Nn = simpson(lambda s: 2 * s * g(s * s) / (math.exp((s * s - MU) / KT) + 1), 0, 1.7, 4000)
check(f"図2.3 橙の線の面積（電子の数）が、温度0と同じ：{Nn:.4f}", ab(Nn, 1, 1e-3) and "KT23 = 0.08" in FIG)
check(f"図2.3 k_BT = 0.08ε_F は、銅の室温の {KT * eF / kT:.1f} 倍（約20倍）", ab(KT * eF / kT, 20, 2.5))

# ── 第3章 ─────────────────────────────────────────
Ne = Msun / (2 * u)
R0 = (9 * math.pi / 4)**(2 / 3) * hb**2 / (me * G) * Ne**(5 / 3) / Msun**2
rho = Msun / (4 / 3 * math.pi * R0**3)
ne = Ne / (4 / 3 * math.pi * R0**3)
xF = hb * (3 * math.pi**2 * ne)**(1 / 3) / (me * c)
vv = xF / math.sqrt(1 + xF**2)
check(f"第3章 半径 {R0 / 1e3:.0f} km（約 7200 km）、角砂糖1個（1 cm³）で {rho * 1e-6 / 1e3:.2f} トン（1 トンをこえる）", rel(R0, 7.2e6, .01) and rho * 1e-6 > 1000)
check("第3章 地球の半径 6400 km とくらべて 1.1 倍ほど", 1.05 < R0 / 6.4e6 < 1.2)
check(f"第3章 いちばん速い電子は光の速さの {vv:.2f} 倍（6割をこえる）", .6 < vv < .7)
P = .4 * ncu * eF
check(f"第3章 銅の電子の縮退圧 {P / atm / 1e4:.1f} 万気圧（約38万）", rel(P / atm, 3.8e5, .01))
V, A0 = sp.symbols("V A", positive=True)
check("第3章 P = (2/3)E₀/V と E₀ = (3/5)Nε_F から P = (2/5)nε_F", sp.Rational(2, 3) * sp.Rational(3, 5) == sp.Rational(2, 5) and sp.simplify(-sp.diff(A0 * V**sp.Rational(-2, 3), V) - sp.Rational(2, 3) * A0 * V**sp.Rational(-5, 3)) == 0)
Er = lambda s: (1 / s**2, -2 / s)  # noqa: E731
Eh = lambda s: (1 / s, -1.5 / s)  # noqa: E731
check("第3章・図3.1左 半径 2、1、1/2：電子 0.25、1、4、重力 −1、−2、−4、合計 −0.75、−1、0", [Er(s) for s in (2, 1, .5)] == [(.25, -1), (1, -2), (4, -4)] and [sum(Er(s)) for s in (2, 1, .5)] == [-.75, -1, 0])
check("図3.1右 電子 0.5、1、2、重力 −0.75、−1.5、−3、合計 −0.25、−0.5、−1（下がり続ける）", [Eh(s) for s in (2, 1, .5)] == [(.5, -.75), (1, -1.5), (2, -3)] and [sum(Eh(s)) for s in (2, 1, .5)] == [-.25, -.5, -1])
s = sp.symbols("s", positive=True)
check("第3章 1/R² − 2/R は R = 1 で最小", sp.solve(sp.diff(1 / s**2 - 2 / s, s), s) == [1] and sp.diff(1 / s**2 - 2 / s, s, 2).subs(s, 1) > 0)
check("第3章 同じ大きさで質量8倍：光の速さに近い電子のエネルギー 16 倍（M^(4/3)）、重力 64 倍（M²）", ab(8**(4 / 3), 16, 1e-9) and 8**2 == 64)
B3 = lambda M: .6 * G * M * M  # noqa: E731


def eps_avg(p):
    """フェルミ運動量 p = p_F/(m c) のとき、1電子の平均の運動エネルギー（m c² 単位）"""
    f = lambda t: 3 * t * t * (math.sqrt(1 + (p * t)**2) - 1)  # noqa: E731
    return simpson(f, 0, 1, 200)


def rmin(Mr):
    M = Mr * Msun
    N = M / (2 * u)
    pf = lambda Rr: hb * (9 * math.pi * N / 4)**(1 / 3) / Rr / (me * c)  # noqa: E731
    E = lambda Rr: N * eps_avg(pf(Rr)) * me * c * c - B3(M) / Rr  # noqa: E731
    lo, hi = 1e4, 3e7
    gr = (math.sqrt(5) - 1) / 2
    for _ in range(80):
        a, b = hi - gr * (hi - lo), lo + gr * (hi - lo)
        if E(a) < E(b):
            hi = b
        else:
            lo = a
    return (lo + hi) / 2 / 1e6


tab = [(float(a), float(b)) for a, b in re.findall(r"\((\d\.\d+), (\d+\.\d+)\)", FIG[FIG.index("#let REL32"):FIG.index("#let fig32")])]
worst = max(abs(rmin(m) - v) for m, v in tab if 0 < v)
check(f"図3.2 赤い線の表 {len(tab)} 点が、E(R) を最小にした半径と合う（ずれの最大 {worst:.3f}×1000 km）", worst < .02 and len(tab) == 21)
Mch = (1.25 * (9 * math.pi / 4)**(1 / 3))**1.5 * (hb * c / G)**1.5 / (2 * u)**2 / Msun
check(f"図3.2・第3章 一様な密度の見積もりの上限 {Mch:.2f}（約1.75倍）", ab(Mch, 1.75, .01) and ab(tab[-1][0], Mch, .01))
check(f"第3章 太陽と同じ質量で、光の速さを考えた半径 {rmin(1.0) * 1e3:.0f} km（約 5100 km）", ab(rmin(1.0), 5.1, .05) and has(3, "約 5100 km"))
check("図3.2 破線の係数 7.247（1000 km）", rel(R0 / 1e6, 7.247, .002) and "7.247" in FIG)
omega3, Mchx = 2.01824, None
Mchx = omega3 * math.sqrt(3 * math.pi) / 2 * (hb * c / G)**1.5 / (2 * u)**2 / Msun
check(f"第3章 密度の違いまで入れた上限 {Mchx:.2f}（約1.4倍）", ab(Mchx, 1.4, .06))
check("図3.2 シリウスBの点 (1.02, 5.6) は、赤い線（5.0）と破線（7.2）のあいだ", rmin(1.02) < 5.6 < 7.247 * 1.02**(-1 / 3) and "(1.02 * sx, 5.6 * sy)" in FIG)

# ── 第4章 ─────────────────────────────────────────
z32 = sum(1 / j**1.5 for j in range(1, 200001)) + 2 / math.sqrt(200000.5)
mRb = 86.909 * u
n4 = 1e5 / (1e-5)**3
Tc = 2 * math.pi * hb**2 / (mRb * kB) * (n4 / z32)**(2 / 3)
check(f"第4章 1辺 0.01 mm に10万個：1.0e20 /m³、空気の {2.45e25 / n4:.3g} 分の1（約25万分の1）", rel(n4, 1e20, 1e-9) and rel(2.45e25 / n4, 2.5e5, .03))
check("第4章 ルビジウム87：電子37＋陽子37＋中性子50 = 124（偶数）", (37 + 37 + 50) == 124 and 124 % 2 == 0)
check(f"第4章 T_c = {Tc * 1e9:.0f} nK（400 nK）、ζ(3/2) = {z32:.3f}（約2.6）", rel(Tc, 4e-7, .01) and ab(z32, 2.612, .001))
g1, g2 = h**2 / (2 * mRb * 1e-10) / kB, 3 * h**2 / (8 * mRb * 1e-10) / kB
check(f"第4章 段の差は {g2 * 1e9:.2f}〜{g1 * 1e9:.2f} nK（約 1 nK）、100 nK はその {100 / (g1 * 1e9):.0f}〜{100 / (g2 * 1e9):.0f} 倍（100倍）", .8 < g2 * 1e9 < 1.2 and .8 < g1 * 1e9 < 1.2)
T4 = 1e-7
st = (1e-5)**3 / lam(mRb, T4)**3
check(f"第4章 番号をつけて数えると、100 nK で {st:.0f} の状態（何千もの）に散らばり、いちばん低い状態には {1e5 / st:.0f} 個（20個ほど）", 1000 < st < 9999 and ab(1e5 / st, 21, 1.5))
check("第4章 1000万分の1 K = 100 nK、1 nK = 10億分の1 K", ab(1 / 1e7, 100e-9, 1e-20) and 1e-9 == 1 / 1e9)
check(f"第4章 すぐ上の状態の個数：100 nK で {kB * T4 / (kB * g1):.0f}（何十個）、400 nK で {4 * kB * T4 / (kB * g1):.0f}（何百個）", 10 < T4 / g1 < 100 and 100 < 4 * T4 / g1 < 1000)
check("第4章・図4.1 温度 1/4 で 1/8：12500 と 87500（87.5%）", 1e5 * .25**1.5 == 12500 and 1e5 - 12500 == 87500)
check("図4.1・4.2 温度 1/2 で 35355（3万5000）と 64645（6万5000、65%）", ab(1e5 * .5**1.5, 35000, 500) and ab(1 - .5**1.5, .65, .005))
check("図4.1 点の数：1点 2500 個で 40、14＋26、5＋35", 40 * 2500 == 100000 and round(35355 / 2500) == 14 and 40 - 14 == 26 and 5 * 2500 == 12500 and 35 * 2500 == 87500 and "(7, 2, 14, 26" in FIG and "(5, 1, 5, 35" in FIG)
L4, d4 = lam(mRb, 4e-7), n4**(-1 / 3)
check(f"第4章 波の広がり {L4 * 1e6:.2f} μm（0.30）、間隔 {d4 * 1e6:.2f} μm（0.22）", ab(L4 * 1e6, .30, .005) and ab(d4 * 1e6, .22, .006))
Jz = simpson(lambda t: 2 * t * t / math.expm1(t * t) if t > 1e-6 else 2.0, 0, 7, 4000)
check("第4章 上の状態の合計が有限：∫√x/(eˣ−1)dx = (√π/2)ζ(3/2)", ab(Jz, math.sqrt(math.pi) / 2 * z32, 1e-3))

# ── 第5章 ─────────────────────────────────────────
bx = lambda t: t / math.expm1(t)  # noqa: E731
check("第5章 1つの箱のエネルギー：0.58、0.16、0.00045（k_BT 単位）", ab(bx(1), .58, .003) and ab(bx(3), .16, .004) and ab(bx(10), .00045, .000005))
check("第5章・図5.2 箱の多さをかけると 0.58、1.41、0.045、等分配則は 1、9、100", ab(bx(1), .58, .003) and ab(9 * bx(3), 1.41, .006) and ab(100 * bx(10), .045, .0005) and [t * t for t in (1, 3, 10)] == [1, 9, 100])
check("第5章 振動数2倍のところに、同じ幅で4倍の箱（ω²）", 2**2 == 4)
kev = kB / ev
n300, n5800 = 1 / math.expm1(2 / (kev * 300)), 1 / math.expm1(2 / (kev * 5800))
check(f"第5章 300 K、2 eV の箱：{n300:.1e} 個（1兆の1兆倍 = 1e24 箱でも {n300 * 1e24:.0e} 個で、1個に届かない）", n300 * 1e24 < 1)
check(f"第5章 5800 K では {1 / n5800:.0f} 箱に1個（50個くらい）", ab(1 / n5800, 50, 5))
xm = 2.82144
check("第5章 山は k_BT の約2.8倍", ab(3 * (1 - math.exp(-xm)), xm, 1e-4) and "2.82144" in FIG)
uu = lambda E, T: (E / (kev * T))**3 / math.expm1(E / (kev * T))  # noqa: E731
r3, r6 = uu(1.65, 3000) / uu(3.26, 3000), uu(1.65, 6000) / uu(3.26, 6000)
check(f"第5章・図5.3 目に見える端どうしの比：3000 K で {r3:.0f} 倍（約70）、6000 K で {r6:.1f} 倍（約3）", ab(r3, 70, 6) and ab(r6, 3, .2))
check(f"第5章 3000 K の山は {xm * kev * 3000:.2f} eV で赤外線の側（1.65 eV より下）", xm * kev * 3000 < 1.65)
check("第5章 目に見える光 1.65〜3.26 eV は、波長 750〜380 nm", ab(h * c / ev / 1.65 * 1e9, 751, 2) and ab(h * c / ev / 3.26 * 1e9, 380, 2))
check(f"図5.3 6000 K の山を1とする割り算の数 1.42144", ab(xm**3 / math.expm1(xm), 1.42144, 1e-4))
check("第5章 温度2倍で、箱8倍×エネルギー2倍 = 16倍 = 2⁴", 2**3 * 2 == 16 == 2**4)
js = 1361 * (1.496e11 / 6.96e8)**2
check(f"第5章 太陽の表面 {js / 1e4:.0f} 万 W/m²（約6300万）、温度 {(js / sig)**.25:.0f} K（約5800）", rel(js, 6.3e7, .01) and ab((js / sig)**.25, 5800, 50))
check(f"第5章 310 K の山 {bW / 310 * 1e6:.2f} μm（約9.3）、太陽の山 {bW / 5772 * 1e9:.0f} nm（約500）", ab(bW / 310 * 1e6, 9.3, .06) and ab(bW / 5772 * 1e9, 500, 3))
wsun = h * c / (xm * kB * 5772)
check(f"第5章 太陽の山は、振動数で見ると波長 {wsun * 1e9:.0f} nm にあたる（赤外線）", wsun * 1e9 > 780)

# ── 第6章 ─────────────────────────────────────────
In2 = 14.003 / 2 * u * (1.10e-10)**2
thr = hb**2 / (2 * In2 * kB)
check(f"第6章 窒素：回転 {thr:.2f} K（約2.9）、振動 3390 K、3390/300 = {3390 / 300:.1f}（11.3）", ab(thr, 2.9, .05) and ab(3390 / 300, 11.3, 1e-9))
check(f"第6章 HD：5490/300 = {5490 / 300:.1f}（約18倍）、1段上は {1 / math.exp(-5490 / 300):.1e} 個に1個（1億個に1個くらい）", ab(5490 / 300, 18, .4) and .5e8 < math.exp(5490 / 300) < 2e8)


def crot(y):
    z = a = b = 0.0
    for l in range(200):
        q = l * (l + 1)
        w = (2 * l + 1) * math.exp(-y * q)
        z += w
        a += w * q
        b += w * q * q
    return y * y * (b / z - (a / z)**2)


cvib = lambda t: t * t * math.exp(t) / math.expm1(t)**2 if t < 300 else 0.0  # noqa: E731
C61 = lambda T: 1.5 + crot(65.7 / T) + cvib(5490 / T)  # noqa: E731
check(f"図6.1 HD：10 K で {C61(10):.2f}、300 K で {C61(300):.2f}、1万 K で {C61(1e4):.2f}（1.5、2.5、3.5 の段）", ab(C61(10), 1.5, .01) and ab(C61(300), 2.5, .02) and ab(C61(1e4), 3.5, .04))
check(f"図6.1 回る動きは数十 K で起きる（30 K で {C61(30) - 1.5:.2f}）、振動は 1000 K 近くから（800 K で {C61(800) - 2.5:.2f}）", .3 < C61(30) - 1.5 < .9 and .03 < C61(800) - 2.5 < .15)
peak61 = max((C61(T), T) for T in range(20, 200))
check(f"図6.1 {peak61[1]} K で山（{peak61[0]:.2f}）。50 K あたりで 2.5 を少しこえる", 45 < peak61[1] < 60 and 2.55 < peak61[0] < 2.65)
check("図6.1 回転の和を l ≤ 25 で切り、y < 0.04 で1とした誤差は 0.01 より小さい", ab(crot(.04), 1, .01) and math.exp(-.04 * 26 * 27) * 53 < 1e-9)
check("第6章 温度半分：波の数 1/8、1つのエネルギー 1/2、合わせて 1/16（T⁴）、熱容量は T³", .5**3 * .5 == 1 / 16)
Cd = 12 * math.pi**4 / 5 * R * (10 / 343)**3
check(f"第6章 銅 10 K：{Cd:.3f} J（0.048）", ab(Cd, .048, .0005))


def debye(t):
    """C/(3Nk_B)：3t³∫₀^{1/t} x⁴eˣ/(eˣ−1)² dx"""
    X = min(1 / t, 60)
    return 3 * t**3 * simpson(lambda q: q**4 * math.exp(q) / math.expm1(q)**2 if q > 1e-9 else 0.0, 0, X, 1200)


Croom = 3 * R * debye(300 / 343)
check(f"第6章 室温（300 K）の銅のゆれ {Croom:.1f} J の {Croom / Cd:.0f} 分の1（約500）", ab(Croom / Cd, 500, 25))
gam, AA = 6.95e-4, 12 * math.pi**4 / 5 * R / 343**3
check(f"第6章・第2章 電子の分が大きくなるのは {math.sqrt(gam / AA):.1f} K より下（数 K）", 2 < math.sqrt(gam / AA) < 6)
cold, warm = debye(20 / 343) / debye(10 / 343), debye(300 / 343) / debye(150 / 343)
check(f"第6章 銅の熱容量は、20 K → 10 K で {cold:.2f} 分の1（T³）、300 K → 150 K では {warm:.2f} 分の1（「うんと冷えた」が要る）", ab(cold, 8, .05) and warm < 1.3)
check("第6章 デバイ模型の T³：t = 0.03 で (4π⁴/5)t³ と 1% 以内", rel(debye(.03), 4 * math.pi**4 / 5 * .03**3, .01))


def deb80(t):
    X = min(1 / t, 40)
    return 3 * t**3 * sum((X * (i + .5) / 80)**4 * math.exp(X * (i + .5) / 80) / math.expm1(X * (i + .5) / 80)**2 for i in range(80)) * X / 80


check("図6.2 図の中の和（80区間）が、正確な積分と 0.5% 以内", all(rel(deb80(t), debye(t), .005) for t in (.03, .05, .1, .2, .3, .5)))
check("図6.2 左の段：k_BT = 4.5 なら4本、2.25 なら2本が下（1方向では半分）", sum(q <= 4.5 for q in range(1, 9)) == 4 and sum(q <= 2.25 for q in range(1, 9)) == 2)
mN2 = 28.006 * u
nair = atm / (kB * 300)
LN = lam(mN2, 300)
check(f"第6章 窒素 λ = {LN * 1e9:.4f} nm（0.019）、間隔 {nair**(-1 / 3) * 1e9:.2f} nm（3.4）、{nair**(-1 / 3) / LN:.0f} 倍（180倍）", ab(LN * 1e9, .019, .0002) and ab(nair**(-1 / 3) * 1e9, 3.4, .05) and ab(nair**(-1 / 3) / LN, 180, 3))
box = (3e-9)**3
check(f"第6章 3 nm の立方体：{box / LN**3 / 1e4:.0f} 万通り（約390万）、分子 {nair * box:.2f} 個（0.66）、{1 / (nair * LN**3) / 1e4:.0f} 万に1個（約600万）", rel(box / LN**3, 3.9e6, .02) and ab(nair * box, .66, .005) and rel(1 / (nair * LN**3), 6e6, .03))
ruler = {
    "空気": (nair * LN**3, 1.7e-7, .02),
    "ヘリウムの気体（4.2 K、1気圧）": (atm / (kB * 4.2) * lam(4.0026 * u, 4.2)**3, .13, .05),
    "原子が集まりはじめるとき": (z32, 2.612, .001),
    "白色矮星の電子（10⁷ K）": (ne * lam(me, 1e7)**3 / 2, 2.5e3, .03),
    "銅の電子（300 K）": (ncu * lam(me, 300)**3 / 2, 3.4e3, .02),
}
for name, (v, w, tol) in ruler.items():
    check(f"図6.3 {name}：nλ³/g_s = {v:.3g}（図 {w:g}）", rel(v, w, tol))
check("図6.3 図に書いた値", all(q in FIG for q in ("mark-at(1.7e-7", "mark-at(0.13", "mark-at(2.612", "mark-at(2.5e3", "mark-at(3.4e3")))
check("第6章 空気 1000万分の2 くらい、銅の電子は 3000 をこえる", ab(ruler["空気"][0] * 1e7, 2, .4) and ruler["銅の電子（300 K）"][0] > 3000)
a = sp.symbols("a", positive=True)
w = sp.symbols("w", positive=True)
for name, sg in (("フェルミ", 1), ("ボース", -1)):
    # n λ³/g = w ∓ w²/2^{3/2}、Pλ³/(g k_BT) = w ∓ w²/2^{5/2}
    ww = a + sg * a**2 / 2**sp.Rational(3, 2)
    pr = sp.series((ww - sg * ww**2 / 2**sp.Rational(5, 2)) / a, a, 0, 2).removeO()
    co = sp.simplify(pr.coeff(a, 1))
    check(f"第6章 圧力の最初のずれ（{name}）：{co}（{'高く' if sg > 0 else '低く'}なる）", sp.simplify(co - sg / 2**sp.Rational(5, 2)) == 0)

# ── おわりに ────────────────────────────────────────
check("おわりに 銅の電子の高さ 8万 K", rel(TF, 8e4, .03) and "8万 K" in OUT)

# ── 本文の数が、確かめた形のまま残っているか ─────────────────
for ch, ws in {
    1: ("5050 通り", "4950 通り", "$9 div 2 = 4.5$", "約0.37"),
    2: ("24.9 J", "12.5 J", "約 37 J", "約 7.0 eV", "約8万 K", "約 1600 km", "約 0.026 eV", "270分の1", "1.5倍", "180個に1個", "約 0.15 J", "1.2%", "約1.4倍"),
    3: ("1 トンをこえます", "約38万気圧", "約 7200 km", "6400 km", "6割", "16倍", "64倍", "約1.75倍", "約1.4倍", "約1.02倍", "約 5600 km"),
    4: ("10万個", "約25万分の1", "約 1 nK", "100倍", "20個ほど", "1万2500個", "8万7500個", "約2.6", "約 0.30 μm", "約 0.22 μm"),
    5: ("0.58、0.16、0.00045", "0.58、1.41、0.045", "約2.8倍", "約70倍", "約3倍", "16倍", "1361 W", "約6300万 W", "約 5800 K", "約 9.3 μm", "約 500 nm"),
    6: ("約 2.9 K", "約 3390 K", "11.3", "約 66 K", "約 5490 K", "約18倍", "1億個", "約 343 K", "0.048 J", "約500分の1", "約390万通り", "0.66 個", "600万個", "0.019 nm", "3.4 nm", "180倍", "0.13", "3000 をこえます", "1000万 K"),
}.items():
    miss = [q for q in ws if q not in CH[ch]]
    check(f"第{ch}章 本文の数 {len(ws)} 個が、確かめた形で書いてある" + (f"（ない：{miss}）" if miss else ""), not miss)

widths43 = [lam(mRb, t * 1e-9) for t in (1600, 400)]
check("図4.3 同じ密度で温度を4分の1にすると波長は2倍になり、平均間隔を超える",
      [round(w * 1e6, 2) for w in widths43] == [0.15, 0.30] and widths43[0] < d4 < widths43[1])

sys.exit(0 if ok_all else 1)
