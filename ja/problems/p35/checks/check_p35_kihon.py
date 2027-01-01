#!/usr/bin/env python3
"""問題集 第35巻「統計力学Ⅰ」基本1〜9 の検算（係 甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、数え上げ、SymPy（式）、
数値積分、乱数での抜き取りで確かめる。書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p35/checks/check_p35_kihon.py"""
import math
from decimal import ROUND_HALF_UP, Decimal
from itertools import combinations, permutations, product
from math import comb, exp, factorial, lgamma, log, pi, sqrt

import numpy as np
import sympy as sp
from scipy import integrate, optimize

ok_all = True
rng = np.random.default_rng(35)
kB = 1.381e-23


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で丸めたものか（"6.9e19" の形も可）"""
    m, _, e = text.partition("e")
    v = Decimal(repr(float(exact))).scaleb(-int(e or 0))
    return v.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def near(a, b, tol=1e-9):
    return abs(a - b) <= tol * max(1.0, abs(b))


def lnC(n, r):
    return lgamma(n + 1) - lgamma(r + 1) - lgamma(n - r + 1)


# ── 基本1　見る人が変わると、状態数はどう変わる？ ─────────────────
pats = [set(cc) for cc in combinations(range(8), 4)]     # 埋まった席の組
fig = {0, 1, 3, 6}                                        # 図1
left = lambda s: sum(1 for i in s if i < 4)
check("基本1 図1 は左に3つ、右に1つ", (left(fig), len(fig) - left(fig)) == (3, 1))
Wa = len(pats)
Wb = sum(1 for s in pats if left(s) == left(fig))
Wc = sum(1 for s in pats if s == fig)
check("基本1(1) W = 70、16、1（全部書き出して数える）", (Wa, Wb, Wc) == (70, 16, 1))
check("基本1(1) ln W = 4.25、2.77、0", shown(log(70), "4.25") and shown(log(16), "2.77") and shown(4 * 0.693, "2.77") and log(1) == 0)
cnt = [sum(1 for s in pats if left(s) == j) for j in range(5)]
check("基本1(2) 乙の5つは 1、16、36、16、1 で、合計 70", cnt == [1, 16, 36, 16, 1] and sum(cnt) == 70)
for m in (100, 1000, 10**6):
    check(f"基本1(3) ln C(m, m/2) ≈ m ln2 − (1/2)ln(πm/2)（m = {m}、ずれは 1/(4m) の程度）", abs(lnC(m, m // 2) - (m * log(2) - 0.5 * log(pi * m / 2))) < 0.3 / m + 1e-8 * m)
ms = sp.symbols("m", positive=True)
st = lambda x: x * sp.log(x) - x + sp.log(2 * sp.pi * x) / 2
check("基本1(3) スターリングの公式から出る（式のまま）", sp.simplify(sp.expand_log(st(ms) - 2 * st(ms / 2) - (ms * sp.log(2) - sp.log(sp.pi * ms / 2) / 2), force=True)) == 0)
for N in (400, 4000, 40000):
    d = lnC(N, N // 2) - 2 * lnC(N // 2, N // 4)
    check(f"基本1(4) ln W甲 − ln W乙 ≈ (1/2)ln(πN/8)（N = {N}）", abs(d - 0.5 * log(pi * N / 8)) < 2 / N + 1e-9 * N)
check("基本1(4) N = 10²⁰：ln(πN/8) = 45.1、差 22.6、与えた ln の値", shown(20 * 2.303 - 0.935, "45.1") and shown(0.5 * log(pi * 1e20 / 8), "22.6") and shown(0.5 * (20 * 2.303 - 0.935), "22.6") and shown(log(pi / 8), "-0.935") and shown(log(10), "2.303"))
check("基本1(4) ln W甲 = 6.93×10¹⁹、6.9×10¹⁹", shown(1e20 * log(2), "6.93e19") and shown(1e20 * log(2) - 0.5 * log(pi * 1e20 / 2), "6.9e19"))
check("基本1(5) 差の割合は 3×10⁻¹⁹", shown(0.5 * log(pi * 1e20 / 8) / (1e20 * log(2)), "3e-19") and shown(22.6 / 6.9e19, "3e-19"))
check("基本1(5) 乙の巨視状態は N/2 + 1 個（N = 8 で 5 個）", len(cnt) == 8 // 2 + 1)
check("基本1 確かめ：N = 8 で ln70 − ln36 = 0.66、(1/2)lnπ = 0.57", shown(log(70 / 36), "0.66") and shown(0.5 * log(pi), "0.57"))
check("基本1 確かめ：ln(N/2 + 1) = 45.4（N = 10²⁰）で 22.6 はこれ以下", shown(log(5e19 + 1), "45.4") and 22.6 < 45.4)
wrong = [comb(4, j) + comb(4, 4 - j) for j in range(5)]
check("基本1 誤り：足すと 8。5つでは 2,8,12,8,2 で合計 32", wrong == [2, 8, 12, 8, 2] and sum(wrong) == 32)
check("基本1 誤り：初めの2項だけなら、甲も乙も N ln2 で差は0", near(1000 * log(1000) - 2 * 500 * log(500), 2 * (500 * log(500) - 2 * 250 * log(250)), 1e-9))
g = lambda N, K: (K / 2) * log(pi * N / (2 * K)) - 0.5 * log(pi * N / 2)
check("基本1 もう一歩：K 区間の差の式（N = 4000、K = 4 で直接の値と）", abs(lnC(4000, 2000) - 4 * lnC(1000, 500) - g(4000, 4)) < 0.01)
check("基本1 もう一歩：K = 2 は (4) に、K = 10⁶ は 1.6×10⁷", near(g(1e20, 2), 0.5 * log(pi * 1e20 / 8)) and shown(g(1e20, 1e6), "1.6e7"))

# ── 基本2　熱が逆向きに流れる確率 ─────────────────────────


def ways(n, q):
    return 1 if n == 0 and q == 0 else sum(ways(n - 1, q - i) for i in range(q + 1)) if n > 0 else 0


W1 = [ways(3, k) for k in range(7)]
W2 = [ways(6, 6 - k) for k in range(7)]
W = [a * b for a, b in zip(W1, W2)]
check("基本2(1) W1 = 1,3,6,10,15,21,28 = C(k+2, 2)", W1 == [1, 3, 6, 10, 15, 21, 28] == [comb(k + 2, 2) for k in range(7)])
check("基本2(1) W2 = 462,252,126,56,21,6,1 = C(11−k, 5)", W2 == [462, 252, 126, 56, 21, 6, 1] == [comb(11 - k, 5) for k in range(7)])
check("基本2(1) W = 462,756,756,560,315,126,28、合計 3003 = C(14, 8)", W == [462, 756, 756, 560, 315, 126, 28] and sum(W) == 3003 == comb(14, 8) == ways(9, 6))
check("基本2(2) Σ kW = 6006、期待値 2、1個あたり 2/3 と 2/3", sum(k * w for k, w in enumerate(W)) == 6006 and 6006 / 3003 == 2 and near(2 / 3, 4 / 6))
check("基本2(3) 28/3003 = 0.0093（0.93%）、469/3003 = 0.16（16%）", shown(28 / 3003, "0.0093") and sum(W[4:]) == 469 and shown(469 / 3003, "0.16"))
check("基本2(4) 6回に1回ほど、4粒以上で 4/3 粒以上と 1/3 粒以下", 6 < 3003 / 469 < 7 and near(2 / 6, 1 / 3))
lnw = lambda s, k: lnC(k + 3 * s - 1, 3 * s - 1) + lnC(6 * s - k + 6 * s - 1, 6 * s - 1)
r = [(lnw(s, 2 * s) - lnw(s, 4 * s)) / s for s in (100, 1000, 10000)]
check("基本2(4) ln W の差は粒子の数に比例（差÷大きさが一定に近づく）。10²⁰ 個なら 9×10¹⁸ で、10¹⁹ の程度", shown(r[2] / 9 * 1e20, "9e18") and r[2] > 0 and abs(r[2] / r[1] - 1) < 0.01)
p10 = comb(89, 60) / comb(149, 60)
check("基本2 確かめ：10倍（30個・60個・60粒）で全部もどる確率 8.1×10⁻²⁰", shown(p10, "8.1e-20"))
check("基本2 誤り：足し算の合計は 1008", sum(a + b for a, b in zip(W1, W2)) == 1008)
check("基本2 誤り：1/7 = 14%、期待値3粒、1個あたり 1 と 1/2", shown(100 / 7, "14") and sum(range(7)) / 7 == 3)
W10 = [comb(k + 29, 29) * comb(60 - k + 59, 59) for k in range(61)]
check("基本2 もう一歩：10倍で、いちばん多いのは k = 20 だけ。期待値も 20", W10.index(max(W10)) == 20 and W10.count(max(W10)) == 1 and sum(k * w for k, w in enumerate(W10)) == 20 * sum(W10))
check("基本2 もう一歩：はじめは k = 1 と k = 2 が同じ高さ", W[1] == W[2] == max(W))

# ── 基本3　曲がった針金 ───────────────────────────────
b1, b2 = 1.0, 1 + math.tan(math.radians(60)) ** 2
check("基本3 b = 1 と 4、部分イの長さ 2ℓ", near(b2, 4) and near(1 / math.cos(math.radians(60)), 2))
check("基本3(1) 1/3 と 2/3", near(1 / (1 + sqrt(b2)), 1 / 3) and near(2 / 3, sqrt(b2) / (1 + sqrt(b2))))
# 時間を追う計算：道のり 0〜3ℓ を速さ1で往復
tt = np.arange(0, 6000, 0.001) + 0.0005
ss = np.abs((tt + 3) % 6 - 3)
check("基本3(1) 往復を時間で追っても 1/3", abs(np.mean(ss < 1) - 1 / 3) < 1e-3)
E, dE = 1.0, 1e-6
vb = [sqrt(2 * (E + dE) / b) - sqrt(2 * E / b) for b in (b1, b2)]
pb = [sqrt(2 * b * (E + dE)) - sqrt(2 * b * E) for b in (b1, b2)]
check("基本3(2) 速度の帯の幅 2 : 1、確率 2/3 と 1/3", abs(vb[0] / vb[1] - 2) < 1e-6 and abs(vb[0] / sum(vb) - 2 / 3) < 1e-6)
check("基本3(2) δẋ = δE/√(2mbE)", all(abs(v / (dE / sqrt(2 * b * E)) - 1) < 1e-5 for v, b in zip(vb, (b1, b2))))
check("基本3(3) 運動量の帯の幅 1 : 2、確率 1/3 と 2/3", abs(pb[1] / pb[0] - 2) < 1e-6 and abs(pb[0] / sum(pb) - 1 / 3) < 1e-6)
check("基本3(3) δp = √(mb/(2E)) δE", all(abs(p / (sqrt(b / (2 * E)) * dE) - 1) < 1e-5 for p, b in zip(pb, (b1, b2))))
xd, bb, mm, Y = sp.symbols("xd b m Y", positive=True)
check("基本3 p_x = ∂L/∂ẋ = m(1+y'²)ẋ", sp.diff(mm * (1 + Y**2) * xd**2 / 2, xd) - mm * (1 + Y**2) * xd == 0)
check("基本3(4) 部分イ：x = s/2、p_x = 2 p_s（4mẋ = 2mṡ）、面積の比は1、速度では (1/2)² 倍", near(4 * 0.5, 2) and near(0.5 * 2, 1) and near(0.5 * 0.5, 0.25))
check("基本3 図2：幅の比は (a) 1.5 : 0.75、(b) 0.75 : 1.5", 1.5 / 0.75 == 2)
check("基本3 確かめ：角→0 で、どちらも半分ずつ", all(abs(1 / (1 + (1 + math.tan(a) ** 2) ** q) - 0.5) < 1e-6 for a in (1e-4,) for q in (0.5, -0.5)))
check("基本3 誤り：p = mẋ なら (2) と同じ 2/3 と 1/3。イの |ẋ| はアの半分", near(sqrt(2 / b2) / sqrt(2 / b1), 0.5))
Es, rr, pr, pf = sp.symbols("E r p_r p_phi", positive=True)
a1, a2 = sp.sqrt(2 * mm * Es), rr * sp.sqrt(2 * mm * Es)          # 楕円 p_r²/2m + p_φ²/(2mr²) = E の半径
c1, c2 = sp.sqrt(2 * Es / mm), sp.sqrt(2 * Es / mm) / rr
check("基本3 もう一歩：運動量の楕円の面積 2πmEr、速度では 1/r に比例", sp.simplify(sp.pi * a1 * a2 - 2 * sp.pi * mm * Es * rr) == 0 and sp.simplify(sp.diff(sp.pi * c1 * c2 * rr, rr)) == 0)

# ── 基本4　トランプをよく切る ───────────────────────────
ln52f = log(factorial(52))
check("基本4 与えた値 ln52 = 3.9512、(1/2)ln(104π) = 2.895", shown(log(52), "3.9512") and shown(0.5 * log(104 * pi), "2.895"))
check("基本4(1) ln 52! = 156.4（正確な値、手計算の値とも）", shown(ln52f, "156.4") and shown(52 * 3.9512 - 52 + 2.895, "156.4"))
check("基本4(1) S = 2.16×10⁻²¹ J/K", shown(kB * ln52f, "2.16e-21") and shown(1.381e-23 * 156.4, "2.16e-21"))
check("基本4(2) ΔT = 5.4×10⁻²¹ K（C ln(1+ΔT/T) と1次で一致）", shown(kB * ln52f * 300 / 120, "5.4e-21"))
Nc = optimize.brentq(lambda y: log(kB) + y + log(y - 1), 10, 100)
Nsol = exp(Nc)
check("基本4(3) 1/k_B = 7.24×10²²、解は 1.5×10²¹ 枚", shown(1 / kB, "7.24e22") and shown(Nsol, "1.5e21"))
check("基本4(3) 途中：7.24×10²²/49 = 1.5×10²¹、ln N = 48.7、/47.7 = 1.5×10²¹", shown(7.24e22 / 49, "1.5e21") and shown(0.41 + 21 * 2.30, "48.7") and shown(7.24e22 / 47.7, "1.5e21") and shown(log(1.5), "0.41") and shown(log(10), "2.30"))
check("基本4(4) 1 J/300 K = 3.3×10⁻³ J/K、比は 1.5×10¹⁸、温度は 5×10⁻²¹ K", shown(1 / 300, "3.3e-3") and shown(1 / 300 / (kB * ln52f), "1.5e18") and shown(5.4e-21, "5e-21"))
check("基本4(4) 熱容量 120 J/K なら原子は 10²⁴ 個をこえる（1個あたり 3k_B 以下）", 120 / (3 * kB) > 1e24)
check("基本4 確かめ：1.5×10²¹×47.7 = 7.2×10²²、山の高さ 4.5×10¹⁷ m、光で約48年", shown(1.5e21 * 47.7, "7.2e22") and shown(1.5e21 * 0.30e-3, "4.5e17") and shown(4.5e17 / 2.998e8 / (365.25 * 86400), "48"))
check("基本4 誤り：52⁵² なら ln W = 205、2枚なら 4 と 2", shown(52 * log(52), "205") and len(list(product(range(2), repeat=2))) == 4 and len(list(permutations(range(2)))) == 2)
check("基本4 誤り：比例なら 2.4×10²² 枚、1枚あたり 3.0 と 47.7", shown(52 / 2.16e-21, "2.4e22") and shown(ln52f / 52, "3.0") and abs(Nc - 1 - 47.7) < 0.1)

# ── 基本5　S と E のグラフの、まっすぐなところ ───────────────────


def S5(e):
    if e <= 100:
        return log((100 + e) / 100)
    if e <= 200:
        return log(2) + (e - 100) / 200
    return log(2) + 0.5 + 2 * log((100 + e / 2) / 200)


def T5(e, h=1e-4, side=0):
    lo, hi = (e, e + h) if side > 0 else (e - h, e) if side < 0 else (e - h, e + h)
    return (hi - lo) / (S5(hi) - S5(lo))


check("基本5(1) S = 0、0.405、0.693、1.193、2.00", S5(0) == 0 and all(shown(S5(e), t) for e, t in ((50, "0.405"), (100, "0.693"), (200, "1.193"), (400, "2.00"))) and shown(1.193 + 2 * 0.405, "2.00"))
check("基本5(1) 温度 100、150、200、300 K", all(abs(T5(e, side=s) - t) < 0.01 for e, s, t in ((0, 1, 100), (50, 0, 150), (150, 0, 200), (400, -1, 300))))
check("基本5(1) つなぎ目（E = 100、200）で温度がつながる", all(abs(T5(e, side=1) - T5(e, side=-1)) < 0.01 for e in (100, 200)))
check("基本5(2) 100 kJ、0.500 kJ/K = 100/200", near(S5(200) - S5(100), 0.5) and 100 / 200 == 0.5)
check("基本5(3) 0.793 + 1.093 = 1.886、移しても変わらない（q = −20〜80）。その外では減る", shown(S5(120), "0.793") and shown(S5(180), "1.093") and shown(S5(120) + S5(180), "1.886") and all(near(S5(120 + q) + S5(180 - q), S5(120) + S5(180)) for q in range(-20, 81, 5)) and all(S5(120 + q) + S5(180 - q) < S5(120) + S5(180) - 1e-5 for q in (-40, -25, 85, 100)))
tot = lambda e: S5(e) + S5(200 - e)
eb = optimize.minimize_scalar(lambda e: -tot(e), bounds=(0, 200), method="bounded", options={"xatol": 1e-9}).x
check("基本5(4) 最大は 100 ずつ、どちらも 200 K", abs(eb - 100) < 0.01 and abs(T5(100, side=-1) - 200) < 0.01)
check("基本5(4) S(150) = 0.943、ΔS = 1.386 − 1.348 = 0.038", shown(S5(150), "0.943") and shown(2 * S5(100), "1.386") and near(2 * 0.693, 1.386) and near(0.405 + 0.943, 1.348) and near(1.386 - 1.348, 0.038) and shown(2 * S5(100) - S5(50) - S5(150), "0.038"))
check("基本5(4) 傾きの差 1/(100+E) − 1/200 は E < 100 で正、こえると合計は減る", tot(99) > tot(90) > tot(50) and tot(101) < tot(100))
check("基本5(5) ΔS = 2 ×（グラフ − 線分の中点）", near(2 * (S5(100) - (S5(50) + S5(150)) / 2), tot(100) - tot(50)))
check("基本5 確かめ：甲が受け取る 50 kJ = 乙が出す 50 kJ（潜熱の半分）", 100 - 50 == 150 - 100 == 100 / 2)
check("基本5 確かめ：甲のはじめを100に近づけると ΔS → 0", 2 * S5((99.9 + 150) / 2) - S5(99.9) - S5(150) < 1e-5)
check("基本5 誤り：E/S = 159 K、175 K の固体は 75 kJ ずつで合計 150", shown(150 / 0.943, "159") and 2 * (175 - 100) == 150)
cvx = lambda e: e + 0.1 * e * e          # 下へへこんだ（2階微分が正の）部分の例。傾きは正（T > 0）
check("基本5 もう一歩：へこんだ部分では、線分がグラフより上で、2つに分かれたほうが S の合計が大きい", all(cvx(e - d) + cvx(e + d) > 2 * cvx(e) for e in (1.0, 2.0) for d in (0.1, 0.5)))

# ── 基本6　角ばった球の体積 ─────────────────────────────
pts = rng.uniform(-1, 1, (2_000_000, 4))
check("基本6(1) n = 2 の面積 2R²（抜き取り）", abs(4 * np.mean(np.abs(pts[:, :2]).sum(1) <= 1) - 2) < 0.01)
X = sp.symbols("X", positive=True)
check("基本6(2) ∫e^(−|x|)dx = 2", 2 * sp.integrate(sp.exp(-X), (X, 0, sp.oo)) == 2)
for n in (1, 2, 3, 4, 6):
    Dn = sp.Rational(2**n, factorial(n))
    check(f"基本6(2) 殻の積分 = 2ⁿ、∫r^(n−1)e^(−r) = (n−1)!（n = {n}）", sp.integrate(sp.exp(-X) * n * Dn * X ** (n - 1), (X, 0, sp.oo)) == 2**n and sp.integrate(X ** (n - 1) * sp.exp(-X), (X, 0, sp.oo)) == factorial(n - 1))
check("基本6(2) 抜き取り：n = 3 は 4/3、n = 4 は 2/3", abs(8 * np.mean(np.abs(pts[:, :3]).sum(1) <= 1) - 4 / 3) < 0.01 and abs(16 * np.mean(np.abs(pts).sum(1) <= 1) - 16 / 24) < 0.01)
Ns, En, Ln, cc, hh, kk = sp.symbols("N E L c h k", positive=True)
S6 = kk * (Ns * sp.log(2 * Ln * En / (hh * cc)) - sp.loggamma(Ns + 1))
check("基本6(3) 1/T = Nk/E、f/T = Nk/L", sp.simplify(sp.diff(S6, En) - Ns * kk / En) == 0 and sp.simplify(sp.diff(S6, Ln) - Ns * kk / Ln) == 0)
check("基本6(3) N = 1：Ω = 2LE/(hc) は長方形 L × 2E/c を h で割ったもの", near(2 * 3.0 * 5.0 / (7.0 * 2.0), 3.0 * (2 * 5.0 / 2.0) / 7.0))
check("基本6(4) 10! = 3628800、1/10! = 2.8×10⁻⁷", factorial(10) == 3628800 and shown(1 / factorial(10), "2.8e-7"))
check("基本6(4) 球：π⁵ = 306、V₁₀ = π⁵/120、割合 2.5×10⁻³", shown(pi**5, "306") and near(pi**5 / math.gamma(6), pi**5 / 120) and shown(pi**5 / 120 / 1024, "2.5e-3") and shown(306 / (120 * 1024), "2.5e-3"))
q = np.abs(pts)
check("基本6(4) |x| の平均 1/2、x² の平均 1/3、10個で 5 と 3.3", abs(q.mean() - 0.5) < 1e-3 and abs((q**2).mean() - 1 / 3) < 1e-3 and shown(10 / 3, "3.3"))
z6 = np.abs(np.random.default_rng(6).uniform(-1, 1, (1_000_000, 10)))
dc, dv = np.sqrt((z6**2).sum(1)), np.sqrt(((1 - z6) ** 2).sum(1))     # 中心までと、いちばん近い頂点まで
check("基本6(4) n = 10：中心までも、いちばん近い頂点までも、距離は 1.8R くらい。R 以内の体積はどちらも 0.25%", shown(sqrt(3.3), "1.8") and shown(dc.mean(), "1.8") and shown(dv.mean(), "1.8") and shown(100 * pi**5 / 120 / 1024, "0.25") and all(abs(np.mean(d < 1) - 0.0025) < 3e-4 for d in (dc, dv)) and abs(np.mean(dv < dc) - 0.5) < 0.01)
check("基本6 確かめ：正八面体 2×(1/3)×2R²×R = 4/3 = 8/6", near(2 / 3 * 2, 4 / 3) and near(8 / 6, 4 / 3))
check("基本6 誤り：n を落とすと n = 2 で 4、片側だけだと 1/2、N = 2 の領域は 2 で 4 ではない", 2**2 / factorial(1) == 4 and 1 / factorial(2) == 0.5 and 2**2 / factorial(2) == 2)
gen = lambda n, a: (2 * math.gamma(1 + 1 / a)) ** n / math.gamma(1 + n / a)
check("基本6 もう一歩：a = 1 で 2ⁿ/n!、a = 2 で球、a = 4・n = 3 は抜き取りと一致", near(gen(5, 1), 32 / 120) and near(gen(3, 2), 4 * pi / 3) and near(2 * math.gamma(1.5), sqrt(pi)) and abs(8 * np.mean((q[:, :3] ** 4).sum(1) <= 1) - gen(3, 4)) < 0.02)

# ── 基本7　N! で割ってよいのは、どんなとき？ ────────────────────
lab = list(product(range(4), repeat=2))
same = {tuple(sorted(a)) for a in lab}
check("基本7(1) 16通り、組 6、対角線 4、直接は 10 と 6、16/2! = 8", len(lab) == 16 and len({a for a in same if a[0] != a[1]}) == 6 and sum(a[0] == a[1] for a in lab) == 4 and len(same) == 10 and 16 / 2 == 8)
check("基本7(1) W₊ = C(5, 2) = 10、W₋ = C(4, 2) = 6", comb(5, 2) == 10 and comb(4, 2) == 6)
base = lambda M, N: N * log(M) - lgamma(N + 1)
for M, N in ((10**6, 1000), (10**7, 2000)):
    dp = sum(math.log1p(j / M) for j in range(N))
    dm = sum(math.log1p(-j / M) for j in range(N))
    ap = N * (N - 1) / (2 * M)
    check(f"基本7(2) ずれは ±N(N−1)/(2M)（M = {M}、N = {N}）", abs(dp / ap - 1) < 2 * N / M and abs(dm / ap + 1) < 2 * N / M and abs(lnC(M + N - 1, N) - base(M, N) - dp) < 1e-5 and abs(lnC(M, N) - base(M, N) - dm) < 1e-5)
h0 = 6.626e-34
lam3 = lambda m, T: (2 * pi * m * kB * T / h0**2) ** 1.5
ar = lam3(6.634e-26, 298) * kB * 298 / 1.0e5
check("基本7(3) アルゴンの M/N = 1.0×10⁷、1/(2M/N) = 5.0×10⁻⁸、S/(Nk) = 18.6", shown(ar, "1.0e7") and shown(1 / (2 * 1.0e7), "5.0e-8") and shown(log(ar) + 2.5, "18.6"))
check("基本7(3) 3億分の1より小さい", 5.0e-8 / 18.6 < 1 / 3e8)
check("基本7(4) ヘリウム 4.2 K：1.30×10²⁸ /m³、M/N = 0.69", shown(lam3(6.646e-27, 4.2), "1.30e28") and shown(5.3e-29 * 1.30e28, "0.69") and shown(5.3e-29 * lam3(6.646e-27, 4.2), "0.69"))
check("基本7(4) N = 100、M = 69：ln(M^N/N!) = 60、ln W₊ = 111、W₋ = 0", shown(base(69, 100), "60") and shown(log(comb(168, 100)), "111") and comb(69, 100) == 0)
check("基本7 確かめ：M = 4、N = 2 で ±0.25、正確には 0.22 と −0.29", 2 / 8 == 0.25 and shown(log(10 / 8), "0.22") and shown(log(6 / 8), "-0.29"))
check("基本7 確かめ：N = 1 ではどれも M 通り", comb(4, 1) == comb(4 + 1 - 1, 1) == 4)
check("基本7 誤り：ずれの合計 3×10¹⁶、ln W は 10²⁵ の程度", shown(6e23 * 5e-8, "3e16") and 1e25 < 6e23 * 18.6 < 3e25)

# ── 基本8　正の温度と負の温度を触れ合わせる ─────────────────────
s = lambda x: -x * log(x) - (1 - x) * log(1 - x)
bt = lambda x: log((1 - x) / x)
check("基本8 与えた値 ln4、ln(7/3)、ln(11/9)、s の値", shown(log(4), "1.386") and shown(log(7 / 3), "0.847") and shown(log(11 / 9), "0.201") and shown(s(0.8), "0.500") and shown(s(0.55), "0.688") and shown(s(0.3), "0.611"))
check("基本8(1) T = −0.72、1.18", shown(1 / bt(0.8), "-0.72") and shown(1 / bt(0.3), "1.18") and shown(-1 / 1.386, "-0.72") and shown(1 / 0.847, "1.18"))
check("基本8(1) 系1から系2へ少し移すと S が増える", s(0.8 - 1e-4) + s(0.3 + 1e-4) > s(0.8) + s(0.3))
xm = optimize.minimize_scalar(lambda x: -(s(x) + s(1.1 - x)), bounds=(0.11, 0.99), method="bounded", options={"xatol": 1e-10}).x
check("基本8(2) S の合計が最大になるのは x = 0.55、T = −5.0、1/T = −0.201", abs(xm - 0.55) < 1e-5 and shown(1 / bt(0.55), "-5.0") and shown(-1 / 0.201, "-5.0") and shown(bt(0.55), "-0.201"))
check("基本8 図1：−1.39、+0.85、−0.20", shown(bt(0.8), "-1.39") and shown(bt(0.3), "0.85") and shown(bt(0.55), "-0.20"))
check("基本8(3) ΔS = 1.376 − 0.500 − 0.611 = 0.265", shown(2 * s(0.55) - s(0.8) - s(0.3), "0.265") and near(2 * 0.688 - 0.500 - 0.611, 0.265))
xf = lambda r: (0.80 + 0.30 * r) / (1 + r)
check("基本8(4) r = 1.5 で 1/2、大きいと 1/2 より小さい（T > 0）", near(xf(1.5), 0.5) and xf(1.6) < 0.5 < xf(1.4) and bt(xf(1.6)) > 0)
for nr in (1e-3, 1e-2, 1.0, 10.0):       # 気体の原子の数 / 要素の数。気体のエネルギー e（はじめ 0.1 nr）
    e0 = 0.1 * nr
    f = lambda x: bt(x) - 1.5 * nr / (e0 + 0.8 - x)
    xg = optimize.brentq(f, 1e-9, 0.8)
    check(f"基本8(5) 気体（原子の数の比 {nr}）と触れ合うと x < 1/2、T > 0", xg < 0.5 and bt(xg) > 0)
check("基本8 確かめ：r → 0 で 0.80、r → ∞ で 0.30、中点の高さ 0.556 < 0.688", near(xf(0), 0.8) and abs(xf(1e9) - 0.3) < 1e-6 and shown((s(0.8) + s(0.3)) / 2, "0.556"))
check("基本8 誤り：T の平均 0.23 → 1/0.23 = 4.3、x = 0.01", shown((1 / bt(0.8) + 1 / bt(0.3)) / 2, "0.23") and shown(1 / 0.23, "4.3") and shown(1 / (exp(1 / 0.23) + 1), "0.01"))
check("基本8 誤り：1/T の平均 −0.27 → x = 0.567、2倍して 1.13", shown((-1.386 + 0.847) / 2, "-0.27") and shown(1 / (exp((bt(0.8) + bt(0.3)) / 2) + 1), "0.567") and shown(2 / (exp((bt(0.8) + bt(0.3)) / 2) + 1), "1.13"))
check("基本8 もう一歩：r = 9 で 0.35", near(xf(9), 0.35))

# ── 基本9　動く仕切り ────────────────────────────────
V1, V, N1, N2, u = sp.symbols("V_1 V N_1 N_2 u", positive=True)
ph = N1 * sp.log(V1) + N2 * sp.log(V - V1)
top = sp.solve(sp.diff(ph, V1), V1)
check("基本9(2) 頂上 V₁ = N₁V/(N₁+N₂)", len(top) == 1 and sp.simplify(top[0] - N1 * V / (N1 + N2)) == 0)
check("基本9(2) そこで N₁/V₁ = N₂/(V−V₁)", sp.simplify((N1 / V1 - N2 / (V - V1)).subs(V1, top[0])) == 0)
check("基本9(3) 2階微分 = −N³/(N₁N₂V²)", sp.simplify(sp.diff(ph, V1, 2).subs(V1, top[0]) + (N1 + N2) ** 3 / (N1 * N2 * V**2)) == 0)
# (1) 運動量の領域の体積は V₁ によらない：質量の違う2粒子（1次元ずつ）の楕円の面積を抜き取りで
m1, m2, EE = 1.0, 10.0, 1.0
P = rng.uniform(-1, 1, (1_000_000, 2)) * np.array([sqrt(2 * m1 * EE), sqrt(2 * m2 * EE)])
area = 4 * sqrt(2 * m1 * EE) * sqrt(2 * m2 * EE) * np.mean(P[:, 0] ** 2 / (2 * m1) + P[:, 1] ** 2 / (2 * m2) <= EE)
check("基本9(1) 運動量の領域 = 2πE√(m₁m₂)（質量は定数にだけ入る）", abs(area / (2 * pi * EE * sqrt(m1 * m2)) - 1) < 0.01)
beta_sig = lambda a, b: sqrt((a + 1) * (b + 1) / ((a + b + 2) ** 2 * (a + b + 3)))
check("基本9(3) σ/V = √(N₁N₂/N³)（正確な積分と、N₁ = 3000、N₂ = 7000）", abs(beta_sig(3000, 7000) / sqrt(3000 * 7000 / 10000**3) - 1) < 1e-3)
check("基本9(3) N₁ = N₂ = N/2 で 1/(2√N)、N = 10²⁰ で 5.0×10⁻¹¹", near(sqrt(0.25 / 1e20) * 1e11, 5.0) and shown(1 / (2 * sqrt(1e20)), "5.0e-11") and 5.0e-11 < 1e-10)
sim = rng.binomial(1000, 0.5, 400000)
check("基本9(4) 左半分の数のずれ √N/2（抜き取り、N = 1000）と σ/V が同じ割合", abs(sim.std() / 1000 / (1 / (2 * sqrt(1000))) - 1) < 0.01)
check("基本9(4) 一般の N₁、N₂ でも σ_n/N = √(p(1−p)/N) と同じ", near(sqrt(0.3 * 0.7 / 1e4), sqrt(3000 * 7000 / 1e12)))
num = integrate.quad(lambda x: x**50 * (1 - x) ** 50, 0, 1, epsabs=0)[0]
var = integrate.quad(lambda x: (x - 0.5) ** 2 * x**50 * (1 - x) ** 50, 0, 1, epsabs=0)[0] / num
check("基本9 確かめ：N = 100 で正確には 0.049、式では 0.050", shown(sqrt(var), "0.049") and shown(1 / (2 * sqrt(100)), "0.050"))
check("基本9 確かめ：N₁ ≪ N₂ で σ/V₁ → 1/√N₁", abs(sqrt(1e4 * 1e10 / (1e4 + 1e10) ** 3) / (1e4 / (1e4 + 1e10)) * sqrt(1e4) - 1) < 1e-5)
# もう一歩：重い仕切り（断面積 A、下の気体の高さ z）。S = N₁k ln z + N₂k ln(H−z) + (3/2)Nk ln(E − Mgz) を最大にする
A, Hh, Mg, z, Et, Kb = sp.symbols("A H Mg z E_t k", positive=True)
Stot = N1 * Kb * sp.log(z) + N2 * Kb * sp.log(Hh - z) + sp.Rational(3, 2) * (N1 + N2) * Kb * sp.log(Et - Mg * z)
Tz = sp.Rational(2, 3) * (Et - Mg * z) / ((N1 + N2) * Kb)
Pd, Pu = N1 * Kb * Tz / (A * z), N2 * Kb * Tz / (A * (Hh - z))
check("基本9 もう一歩：最大の条件は（下の圧力）−（上の圧力）= Mg/A", sp.simplify(sp.diff(Stot, z) * Tz - ((Pd - Pu) * A - Mg)) == 0)

print("すべて OK" if ok_all else "NG あり")
raise SystemExit(0 if ok_all else 1)
