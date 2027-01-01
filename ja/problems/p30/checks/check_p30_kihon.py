#!/usr/bin/env python3
"""問題集 第30巻「特殊相対論Ⅱ」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（乱数の4元ベクトル、行列でのローレンツ変換、運動方程式の時間刻み、4元運動量の成分どうしの保存）で確かめる。
書式は本編 volumes/v01/checks/check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p30/checks/check_p30_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

ok_all = True
C = 3.0e8
YR = 3.16e7
ETA = np.diag([-1.0, 1, 1, 1])


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return bool(np.all(np.abs(np.asarray(a, float) - np.asarray(b, float)) <= tol * np.maximum(1.0, np.abs(np.asarray(b, float)))))


def zero(x):
    return sp.simplify(x) == 0


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか（"1.7e-3" も可）"""
    v = Decimal(repr(float(exact)))
    t = Decimal(text)
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


def dot(a, b):
    return float(np.asarray(a) @ ETA @ np.asarray(b))


def boost(n, b):
    """単位ベクトル n の向きに速さ b（c 単位）で動く系への変換の行列"""
    n = np.asarray(n, float) / np.linalg.norm(n)
    g = 1 / math.sqrt(1 - b * b)
    L = np.eye(4)
    L[0, 0] = g
    L[0, 1:] = L[1:, 0] = -g * b * n
    L[1:, 1:] += (g - 1) * np.outer(n, n)
    return L


def gam(b):
    return 1 / math.sqrt(1 - b * b)


rng = np.random.default_rng(30)
deg = math.degrees
X3 = [1, 0, 0]

# ───────── 基本1：三角形の、いちばん長い辺
A, B = np.array([5, 4, 0, 0.0]), np.array([5, -3, 0, 0.0])
S = A + B
check("基本1(1) A + B = (10, 1, 0, 0)、内積は −9、−16、−99", close(S, [10, 1, 0, 0]) and dot(A, A) == -9 and dot(B, B) == -16 and dot(S, S) == -99)
eu = [float(np.linalg.norm(v)) for v in (A, B, S)]
check("基本1(1) 定規の長さ √41 ≈ 6.40、√34 ≈ 5.83、√101 ≈ 10.05、和 12.23", all(shown(x, t) for x, t in zip(eu, ("6.40", "5.83", "10.05"))) and shown(eu[0] + eu[1], "12.23") and shown(6.40 + 5.83, "12.23"))
check("基本1(1) 条件：√41 になるのは縦と横の目盛りが同じ大きさのときだけ（縦を2倍にすると √116）", close(math.hypot(4, 5), eu[0]) and close(math.hypot(4, 2 * 5), math.sqrt(116)))
check("基本1(1) 定規では和 12.23 > 10.05、不変な長さでは 7 < √99 ≈ 9.95", eu[0] + eu[1] > eu[2] and 3 + 4 < math.sqrt(99) and shown(math.sqrt(99), "9.95"))
check("基本1(1) 1次の近似でも 10.05 と 9.95", shown(10 * (1 + 0.01 / 2), "10.05") and shown(10 * (1 - 0.01 / 2), "9.95"))
ok = ok2 = ok3 = True
for _ in range(3000):
    a, b = rng.uniform(0.05, 5, 2)
    va, vb = rng.normal(size=3) * rng.uniform(0, 4), rng.normal(size=3) * rng.uniform(0, 4)
    PA, PB = np.r_[math.sqrt(a * a + va @ va), va], np.r_[math.sqrt(b * b + vb @ vb), vb]
    ok &= dot(PA, PB) <= -a * b + 1e-8
    ok2 &= math.sqrt(-dot(PA + PB, PA + PB)) >= a + b - 1e-8
    L = boost(va, float(np.linalg.norm(va)) / PA[0])
    ok3 &= close(L @ PA, [a, 0, 0, 0], 1e-7) and (L @ PB)[0] >= b - 1e-8 and (boost(rng.normal(size=3), rng.uniform(0, 0.95)) @ PA)[0] > 0
check("基本1(2) 乱数の未来向きの2本で A·B ≦ −ab、和の長さ ≧ a + b（3000組）", ok and ok2)
check("基本1(2) β = |空間成分|/時間成分 の系で A = (a,0,0,0)、B⁰ ≧ b。未来向きは系を変えても未来向き", ok3)
k = 1.7
check("基本1(2) 平行（B = kA、k > 0）なら等号", close(dot(A, k * A), -3 * 3 * k) and close(math.sqrt(-dot(A + k * A, A + k * A)), 3 + 3 * k))
check("基本1(3)(ア) c = 1光年/年 で 3年 + 4年 = 7年、まっすぐは 9.95年（世界線にそった積分）",
      close(quad(lambda t: math.sqrt(1 - 0.8**2), 0, 5)[0] + quad(lambda t: math.sqrt(1 - 0.6**2), 0, 5)[0], 7) and shown(quad(lambda t: math.sqrt(1 - 0.1**2), 0, 10)[0], "9.95"))
check("基本1(3)(イ) 質量 3・4、速度 +0.80c・−0.60c から E = 5・5、p = 4・−3 に戻る", close([gam(0.8) * 3, gam(0.8) * 3 * 0.8, gam(0.6) * 4, gam(0.6) * 4 * 0.6], [5, 4, 5, 3]))
Lc = boost(X3, S[1] / S[0])
pa, pb = Lc @ A, Lc @ B
check("基本1(3)(イ) 運動量の和が0の系で、運動エネルギーの和が 2.95（全エネルギー 9.95、静止エネルギー 7）",
      abs(pa[1] + pb[1]) < 1e-12 and shown((pa[0] - 3) + (pb[0] - 4), "2.95") and shown(pa[0] + pb[0], "9.95"))
check("基本1 確かめ：B = A なら 3 + 3 = √(100 − 64) = 6", math.sqrt(100 - 64) == 6 and close(math.sqrt(-dot(2 * A, 2 * A)), 6))
check("基本1 確かめ・誤り：A·B = −37 ≦ −12、−9 + 2(−37) − 16 = −99", dot(A, B) == -37 and -9 - 74 - 16 == -99 and -37 < -12)
L8 = boost(X3, 0.8)
check("基本1 確かめ：β = 0.80 で A = (3,0)、B = (37/3, −35/3)、和 (46/3, −35/3)、891/9 = 99",
      close(L8 @ A, [3, 0, 0, 0]) and close(L8 @ B, [37 / 3, -35 / 3, 0, 0]) and close(L8 @ S, [46 / 3, -35 / 3, 0, 0]) and 46**2 - 35**2 == 891 and 891 / 9 == 99)
k1, k2 = np.array([1, 1, 0, 0.0]), np.array([1, 0, 1, 0.0])
check("基本1 もう一歩：長さ0の2本（向きの違う光子）の和は長さをもつ。何本でも和の長さ ≧ 長さの和",
      dot(k1, k1) == 0 and dot(k2, k2) == 0 and dot(k1 + k2, k1 + k2) < 0)
ms = rng.uniform(0.1, 3, 12)
Ps = [np.r_[math.sqrt(m * m + v @ v), v] for m, v in zip(ms, rng.normal(size=(12, 3)))]
check("基本1 もう一歩：12個の粒子でも、組の不変質量 ≧ 質量の和", math.sqrt(-dot(sum(Ps), sum(Ps))) >= ms.sum())

# ───────── 基本2：エネルギーの保存だけから
check("基本2(1) 反例 (0,1,0,0) → β = 0.60 で (−0.75, 1.25, 0, 0)", close(boost(X3, 0.6) @ [0, 1, 0, 0], [-0.75, 1.25, 0, 0]) and close(gam(0.6), 1.25))
ok = True
for _ in range(200):
    Lr = boost(rng.normal(size=3), rng.uniform(0, 0.95))
    T = rng.normal(size=(4, 4))
    T = T + T.T
    b4 = rng.normal(size=4)
    ok &= close(Lr @ T @ Lr.T, (Lr @ T @ Lr.T).T, 1e-7) and close(Lr @ (3 * b4), 3 * (Lr @ b4))
    a4 = rng.normal(size=4)
    a4[0] = (a4[1:] @ b4[1:]) / b4[0]  # A·B = 0 にする
    ok &= abs(dot(Lr @ a4, Lr @ b4)) < 1e-7 * (1 + np.abs(Lr @ a4) @ np.abs(Lr @ b4))
check("基本2(1) (a)(c)(d) は、乱数の慣性系200個のどれでも成り立つ", ok)
D = sp.symbols("D0:4", real=True)
bt = sp.Rational(3, 5)
gs = 1 / sp.sqrt(1 - bt**2)
check("基本2(2) Δ⁰ = 0 が S と、x・y・z の向きに動く3つの系で成り立てば、Δ = 0", sp.solve([D[0]] + [gs * (D[0] - bt * D[i]) for i in (1, 2, 3)], D, dict=True) == [{d: 0 for d in D}])
check("基本2(2) 逆：空間成分が S と S′ で0なら Δ⁰ = 0", sp.solve([D[1], D[2], D[3], gs * (D[1] - bt * D[0])], D, dict=True) == [{d: 0 for d in D}])
ok = True
for _ in range(200):
    m, u = rng.uniform(0.1, 5, 6), rng.normal(size=(6, 3))
    V = rng.normal(size=3)
    ok &= close((m[:, None] * (u - V)).sum(0), (m[:, None] * u).sum(0) - V * m.sum())
check("基本2(3) ガリレイ変換で Σmu′ = Σmu − VΣm", ok)
u = sp.symbols("u", positive=True)
check("基本2 確かめ：γm ≈ m + mu²/(2c²)、1 kg・30 m/s で 5e-15 kg", sp.series(1 / sp.sqrt(1 - u**2), u, 0, 4).removeO() == 1 + u**2 / 2 and shown(30**2 / (2 * C**2), "5e-15"))
p1, p2 = gam(0.6) * np.array([1, 0.6, 0, 0]), gam(0.6) * np.array([1, -0.6, 0, 0])
bad, good = np.array([2.0, 0, 0, 0]) - p1 - p2, np.array([2.5, 0, 0, 0]) - p1 - p2
Lm = boost(X3, -0.6)
check("基本2 確かめ：2m とすると Δ⁰ = −0.50 mc、β = −0.60 の系で Δ¹ = −0.375 mc", close(bad, [-0.5, 0, 0, 0]) and close((Lm @ bad)[1], -0.375) and close(1.25 * 0.6 * -0.5, -0.375))
check("基本2 確かめ：β = −0.60 の系では球の1つ（速度 −0.60c）が止まる。2.5m なら差はどちらも0", close((Lm @ p2)[1:], 0) and close(Lm @ good, 0))
check("基本2 誤り：Δ = (0,1,0,0) なら、β = 0.60 で Δ⁰ = −0.75", close((boost(X3, 0.6) @ [0, 1, 0, 0])[0], -0.75))

# ───────── 基本3：光との競走
x = sp.symbols("x", positive=True)
check("基本3(1) √(1 − x²) = 1 − x²/2 + …、c/u − 1 の1次も x²/2", sp.series(sp.sqrt(1 - x**2), x, 0, 4).removeO() == 1 - x**2 / 2 and sp.series(1 / sp.sqrt(1 - x**2) - 1, x, 0, 4).removeO() == x**2 / 2)
r = 0.511 / 5110


def slow(q):
    """1 − √(1 − q²)、けた落ちしない形"""
    return q * q / (1 + math.sqrt(1 - q * q))


delay = 3000 / C * slow(r) / (1 - slow(r))
check("基本3(2) mc²/E = 1.0e-4、光は 1.0e-5 s、遅れ 5.0e-14 s、15 μm（近似なしの値を丸めて）", shown(r, "1.0e-4") and shown(3000 / C, "1.0e-5") and shown(delay, "5.0e-14") and shown(delay * C * (1 - slow(r)), "1.5e-5"))
LoC = 1.6e5 * YR
check("基本3(3) L/c = 5.06e12 s", shown(LoC, "5.06e12"))
coef = LoC / 2 * (1 / 100 - 1 / 900)
check("基本3(3) 差 = 2.2e10 s × (mc²/MeV)²、1/100 − 1/900 = 8/900", shown(coef, "2.2e10") and Fr(1, 100) - Fr(1, 900) == Fr(8, 900))
lim = math.sqrt(10 / coef)
check("基本3(3) 10/2.2e10 ≈ 4.5e-10、上限 2.1e-5 MeV = 21 eV", shown(10 / 2.2e10, "4.5e-10") and shown(lim, "2.1e-5") and shown(lim * 1e6, "21") and shown(math.sqrt(4.5e-10), "2.1e-5"))
xx = [lim / 10, lim / 30]
check("基本3(3) 近似なしで 21.1 eV の粒子の到着の差を計算すると 10 s、10 MeV があとに着く", close(LoC * (slow(xx[0]) - slow(xx[1])), 10, 1e-6) and slow(xx[0]) > slow(xx[1]))
check("基本3(3) 電子の約2万4000分の1", shown(0.511e6 / (lim * 1e6), "2.4e4") and shown(5.11e5 / 21, "2.4e4"))
check("基本3(4) 3.0 km で 2.2e-17 s、16万光年 = 1.5e21 m は 3.0 km の 5e17 倍", shown(3000 / C * slow(21e-6 / 10), "2.2e-17") and shown(LoC * C, "1.5e21") and shown(LoC * C / 3000, "5e17"))
check("基本3 確かめ：γ = 1.0e4、1/(2γ²) = 5.0e-9", shown(5110 / 0.511, "1.0e4") and shown(1 / (2 * (5110 / 0.511) ** 2), "5.0e-9") and shown(slow(r), "5.0e-9"))
check("基本3 誤り1：√0.64 = 0.80、0.82、0.64。1/2 を落とすと 1.0e-13 s、15 eV", math.sqrt(1 - 0.36) == 0.8 and close([1 - 0.18, 1 - 0.36], [0.82, 0.64]) and shown(3000 / C * r**2, "1.0e-13") and shown(math.sqrt(10 / (2 * coef)) * 1e6, "15"))
check("基本3 誤り2：(1/10 − 1/30)² = 4/900 で上限 30 eV。別々の遅れ 2.5e10 と 2.8e9 の差は 2.2e10", (Fr(1, 10) - Fr(1, 30)) ** 2 == Fr(4, 900) and shown(math.sqrt(10 / (LoC / 2 * 4 / 900)) * 1e6, "30") and shown(LoC / 200, "2.5e10") and shown(LoC / 1800, "2.8e9") and shown(LoC / 200 - LoC / 1800, "2.2e10"))

# ───────── 基本4：E と p のグラフの傾き
Xs = (Fr(3, 4), Fr(4, 3), Fr(12, 5))
Ys = (Fr(5, 4), Fr(5, 3), Fr(13, 5))
check("基本4(1) Y² = X² + 1 の3点", all(y * y == x_ * x_ + 1 for x_, y in zip(Xs, Ys)))
check("基本4(1) (ウ) 1 + 9/32 ≈ 1.28、1 + 8/9 ≈ 1.89、3.88", [1 + x_**2 / 2 for x_ in Xs] == [1 + Fr(9, 32), 1 + Fr(8, 9), Fr(388, 100)] and all(shown(float(1 + x_**2 / 2), t) for x_, t in zip(Xs, ("1.28", "1.89", "3.88"))))
p, m, c, F = sp.symbols("p m c F", positive=True)
E_ = sp.sqrt((p * c) ** 2 + (m * c**2) ** 2)
check("基本4(1) 図1 の説明：(ウ) は X = 3 で Y = 5.5。図の上の端 4.2 をこえるのは X ≈ 2.53 から", 1 + Fr(3) ** 2 / 2 == Fr(11, 2) and shown(math.sqrt(2 * (4.2 - 1)), "2.53"))
check("基本4(1) E/(mc²) に p = X mc を入れると √(1+X²)、ニュートン力学は 1 + X²/2", zero((E_ / (m * c**2)).subs(p, x * m * c) - sp.sqrt(1 + x**2)) and zero(((m * c**2 + p**2 / (2 * m)) / (m * c**2)).subs(p, x * m * c) - 1 - x**2 / 2))
check("基本4(2) dE/dp = pc²/E", zero(sp.diff(E_, p) - p * c**2 / E_))
sol = solve_ivp(lambda t, y: [y[1] / math.sqrt(1 + y[1] ** 2), 1.0], (0, 3), [0, 0.2], rtol=1e-11, atol=1e-12, dense_output=True)  # dx/dt = u、dp/dt = F = 1
ok = True
for t in (0.5, 1.1, 2.2):
    h = 1e-3
    (xa, qa), (xb, qb) = sol.sol(t - h), sol.sol(t + h)
    slope = (math.sqrt(1 + qb**2) - math.sqrt(1 + qa**2)) / (qb - qa)
    ok &= close(slope, (xb - xa) / (2 * h), 1e-6) and close(xb - xa, math.sqrt(1 + qb**2) - math.sqrt(1 + qa**2), 1e-7)
check("基本4(2) 一定の力の運動を時間で追い、ΔE = FΔx、ΔE/Δp = Δx/Δt（数値）", ok)
check("基本4(2) 傾き X/Y = 3/5、4/5、12/13 で、いつも1より小さい。(ウ) の傾き X は X > 1 で1をこえる", [a / b for a, b in zip(Xs, Ys)] == [Fr(3, 5), Fr(4, 5), Fr(12, 13)] and all(q / math.sqrt(1 + q * q) < 1 for q in np.linspace(0, 1e3, 500)) and sp.diff(1 + x**2 / 2, x) == x)
check("基本4(3) sinθ = u/c、cosθ = 1/γ（X = 3/4 で 0.60 と 0.80 = 1/1.25）、K の長さの比 1", close([3 / 5, 4 / 5], [0.6, 1 / gam(0.6)]) and 5 - 4 == 1)
check("基本4 確かめ：となりの点を結ぶ傾き 5/7 ≈ 0.71、7/8 ≈ 0.88", (Ys[1] - Ys[0]) / (Xs[1] - Xs[0]) == Fr(5, 7) and (Ys[2] - Ys[1]) / (Xs[2] - Xs[1]) == Fr(7, 8) and shown(5 / 7, "0.71") and shown(0.875, "0.88") and 0.6 < 5 / 7 < 0.8 < 7 / 8 < 12 / 13 and shown(12 / 13, "0.92"))
check("基本4 誤り：Y/X = 5/3 > 1、原点を通すと 0.28（(ア) は 1.25）", Ys[0] / Xs[0] == Fr(5, 3) and shown(9 / 32, "0.28") and float(Ys[0]) == 1.25)
Y2 = math.sqrt(1 + 4.8**2)
check("基本4 誤り：X を2倍（24/5）にすると Y は 2.6 → 4.9、u/c は 0.92 → 0.98", shown(Y2, "4.9") and shown(4.8 / Y2, "0.98"))

# ───────── 基本5：走ると重くなるのは、何の質量か
N, EeV, mp, e = 3.0e14, 7.0e12, 1.67e-27, 1.60e-19
g5 = 7.0e6 / 938
check("基本5(1) γ = 7.0e6/938 ≈ 7.5e3", shown(g5 / 1e3, "7.5"))
check("基本5(2) Nm ≈ 5.0e-13 kg", shown(N * mp, "5.0e-13"))
Etot = N * EeV * e
check("基本5(3) NE = 3.36e8 J ≈ 3.4e8 J、M ≈ 3.7e-9 kg、比は 7.5e3", shown(Etot, "3.36e8") and shown(Etot, "3.4e8") and shown(Etot / C**2, "3.7e-9") and shown(Etot / C**2 / (N * mp) / 1e3, "7.5"))
n, b0 = 360, 0.8
row = [gam(b0) * np.array([1, b0, 0, 0])] * n
ring = [gam(b0) * np.array([1, -b0 * math.sin(a), b0 * math.cos(a), 0]) for a in np.arange(n) * 2 * math.pi / n]
Mrow, Mring = (math.sqrt(-dot(sum(q), sum(q))) for q in (row, ring))
check("基本5(2)(3) 360個の粒子で成分を足すと、そろって走れば Nm、輪なら γNm（0.80c で確かめ）", close(Mrow, n, 1e-7) and close(Mring, n * gam(b0), 1e-9) and close(sum(ring)[1:], 0, 1e-9))
ok = all(sum((boost([math.cos(a), math.sin(a), 0], b) @ q)[0] for q in ring) >= n * gam(b0) - 1e-6 for a in (0, 1, 2) for b in (0, 0.3, 0.8))
check("基本5(4) 輪の集まりは、どの系で見ても全エネルギーが γNmc² 以上（止められない）", ok)
check("基本5 確かめ：7.46e3 × 5.01e-13 ≈ 3.7e-9", shown(g5 / 1e3, "7.46") and shown(N * mp, "5.01e-13") and shown(7.46e3 * 5.01e-13, "3.7e-9"))
check("基本5 誤り2：Nmc² = 4.5e4 J", shown(N * mp * C**2, "4.5e4"))
dU = 1.5 * 8.31 * 100
check("基本5 もう一歩：1 mol の単原子分子を 100 K で 1.2e3 J、1.4e-14 kg", shown(dU, "1.2e3") and shown(dU / C**2, "1.4e-14"))

# ───────── 基本6：3つの光のうち、兄弟はどれか
E = {1: 250.0, 2: 153.0, 3: 380.0}
one = {(1, 2): 0.238, (1, 3): 1.965, (2, 3): 1.904}
M2 = {k: 2 * E[k[0]] * E[k[1]] * v for k, v in one.items()}
check("基本6(1) M²c⁴ = 1.821e4、3.734e5、2.214e5 MeV²", all(shown(M2[k], t) for k, t in (((1, 2), "1.821e4"), ((1, 3), "3.734e5"), ((2, 3), "2.214e5"))))
M = {k: math.sqrt(v) for k, v in M2.items()}
check("基本6(1) 不変質量 135、611、471。135² = 18225、611² = 373321", shown(M[1, 2], "135") and shown(M[1, 3], "611") and shown(M[2, 3], "471") and 135**2 == 18225 and 611**2 == 373321)
ang = {k: math.acos(1 - v) for k, v in one.items()}
a1, a2 = math.pi - ang[1, 3], -(math.pi - ang[2, 3])
ph = [E[1] * np.array([1, math.cos(a1), math.sin(a1), 0]), E[2] * np.array([1, math.cos(a2), math.sin(a2), 0]), E[3] * np.array([1, -1, 0, 0])]
check("基本6 図1：3つの角の和は 360°、運動量の和はほぼ0（測った値の丸めの範囲）、1と2の角は図でも同じ", abs(deg(sum(ang.values())) - 360) < 0.3 and np.linalg.norm(sum(ph)[1:]) < 1.5 and abs(deg(a1 - a2 - ang[1, 2])) < 0.3)
tot = sum(M2.values())
check("基本6(2) 和 6.13e5（丸めた値の和からも）", shown(tot, "6.13e5") and shown((0.1821 + 3.734 + 2.214) * 1e5, "6.13e5"))
check("基本6(2) 平方根 783 = エネルギーの和 250 + 153 + 380", shown(math.sqrt(tot), "783") and shown(math.sqrt(6.13e5), "783") and sum(E.values()) == 783)
ok = True
for _ in range(200):
    ks = [w * np.r_[1, v / np.linalg.norm(v)] for w, v in zip(rng.uniform(0.1, 5, 3), rng.normal(size=(3, 3)))]
    mm = lambda *q: -dot(sum(q), sum(q))
    ok &= close(mm(*ks), mm(ks[0], ks[1]) + mm(ks[0], ks[2]) + mm(ks[1], ks[2]), 1e-8)
    Lr = boost(rng.normal(size=3), rng.uniform(0, 0.95))
    ok &= close(mm(Lr @ ks[0], Lr @ ks[1]), mm(ks[0], ks[1]), 1e-7)
check("基本6(2)(3) M₁₂₃² = M₁₂² + M₁₃² + M₂₃²、走る系でも組の不変質量は同じ（乱数200組）", ok)
check("基本6(3) √1.01 ≈ 1.005、135 → 135.7", shown(math.sqrt(1.01), "1.005") and shown(135 * 1.005, "135.7"))
check("基本6 確かめ：403² − 380² = 23 × 783、√ ≈ 134", 403**2 - 380**2 == 23 * 783 and shown(math.sqrt(23 * 783), "134"))
check("基本6 誤り2：135 + 611 + 471 = 1217 > 783", 135 + 611 + 471 == 1217)
check("基本6 誤り3：E₁ を4倍で M₁₂ は2倍", close(math.sqrt(2 * 1000 * 153 * 0.238), 2 * M[1, 2]))

# ───────── 基本7：止まるまでの距離と時間
b = sp.symbols("b", positive=True)
g = 1 / sp.sqrt(1 - b**2)
check("基本7(1) K/p = γu/(γ+1)、遅いとき u/2、速いとき u", zero((g - 1) / (g * b) - g * b / (g + 1)) and sp.limit(g / (g + 1), b, 0) == sp.Rational(1, 2) and sp.limit(g / (g + 1), b, 1, "-") == 1)


def brake(b0, m0=1.0, F0=1.0):
    """dp/dt = −F、dx/dt = u を時間で追い、止まるまでの時間と距離を返す"""
    p0 = gam(b0) * m0 * b0
    s = solve_ivp(lambda t, y: [y[1] / math.sqrt(m0**2 + y[1] ** 2), -F0], (0, p0 / F0), [0, p0], rtol=1e-11, atol=1e-12)
    return s.t[-1], s.y[0, -1], s.y[1, -1]


T, Dd, pe = brake(12 / 13)
check("基本7(1)(2) 運動を追うと T = 12/5、D = 8/5、平均 2/3", abs(pe) < 1e-9 and close([T, Dd, Dd / T], [2.4, 1.6, 2 / 3], 1e-7) and close(gam(12 / 13), 2.6))
qs = [2.4 * (1 - s) for s in (0, 0.25, 0.5, 0.75, 1)]
us = [q / math.sqrt(1 + q * q) for q in qs]
check("基本7(2) 運動量 12/5, 9/5, 6/5, 3/5, 0、速さ 0.92, 0.87, 0.77, 0.51, 0", close(qs, [2.4, 1.8, 1.2, 0.6, 0]) and all(shown(v, t) for v, t in zip(us, ("0.92", "0.87", "0.77", "0.51", "0.00"))))
check("基本7(2) 与えた平方根 2.06、1.56、1.17 と、それで割っても同じ2けた", all(shown(math.sqrt(v), t) for v, t in ((4.24, "2.06"), (2.44, "1.56"), (1.36, "1.17"))) and shown(1.8 / 2.06, "0.87") and shown(1.2 / 1.56, "0.77") and shown(0.6 / 1.17, "0.51"))
trap = (us[0] / 2 + us[1] + us[2] + us[3]) / 4
check("基本7(2) 台形の和 0.65（丸めた値からも）< 2/3 ≈ 0.67、直線なら 6/13 ≈ 0.46", shown(trap, "0.65") and shown((0.92 / 2 + 0.87 + 0.77 + 0.51) / 4, "0.65") and trap < 2 / 3 and shown(2 / 3, "0.67") and shown(6 / 13, "0.46"))
ub = [math.sqrt(1 - (0.938 / E0) ** 2) for E0 in (10, 20)]
check("基本7(3) mc²/E = 0.0938、0.0469、速さ 0.9956、0.9989、違い約0.3%", shown(ub[0], "0.9956") and shown(ub[1], "0.9989") and shown((ub[1] / ub[0] - 1) * 100, "0.3") and shown(0.0938**2 / 2, "0.0044") and shown(0.0469**2 / 2, "0.0011"))
d1, d2 = brake(ub[0], 0.938)[1], brake(ub[1], 0.938)[1]
check("基本7(3) 距離は 19.062/9.062 ≈ 2.1 倍（運動を追っても）", close([d1, d2], [9.062, 19.062], 1e-5) and shown(d2 / d1, "2.1"))
check("基本7 確かめ：遅いとき D → mu²/(2F)", close(brake(0.01)[1] / (0.01**2 / 2), 1, 1e-3))
check("基本7 誤り1：0.46/0.67 は約7割。誤り2：速さの2乗の違いは0.7%。誤り3：止まった粒子で D = mc²/F", 0.65 < (6 / 13) / (2 / 3) < 0.75 and shown(((ub[1] / ub[0]) ** 2 - 1) * 100, "0.7") and gam(0) == 1)
ts = np.linspace(0.1, 2.3, 7)
check("基本7 もう一歩：図1の曲線は、双曲線運動 u = gt/√(1+(gt/c)²) の時間を逆にたどったもの", close([q / math.sqrt(1 + q * q) for q in 2.4 - ts], [np.tanh(np.arcsinh(q)) for q in 2.4 - ts]))

# ───────── 基本8：押した向きには、加速しない


def accel(b0, al, h=1e-6):
    """dp/dt = F（大きさ1）を直接差分にして、加速度（F/m 単位、c = 1）を出す"""
    p0 = np.array([gam(b0) * b0, 0.0])
    f = np.array([math.cos(al), math.sin(al)])
    v = lambda q: q / math.sqrt(1 + q @ q)
    return (v(p0 + f * h) - v(p0 - f * h)) / (2 * h)


ok = True
for b0 in (0.3, 0.6, 0.8, 0.95):
    for al in np.radians([10, 45, 80, 120, 170]):
        a = accel(b0, al)
        ok &= close(a, [math.cos(al) / gam(b0) ** 3, math.sin(al) / gam(b0)], 1e-6) and close(a[1] / a[0], gam(b0) ** 2 * math.tan(al), 1e-4)
check("基本8(1) dp/dt = F の差分で a_x = F cosα/(γ³m)、a_y = F sinα/(γm)、tanθ = γ² tanα", ok)
a6, a8 = accel(0.6, math.pi / 4), accel(0.8, math.pi / 4)
th = lambda a: deg(math.atan2(a[1], a[0]))
check("基本8(2) θ = 57°、70°、成分 (0.36, 0.57)、(0.15, 0.42)", shown(th(a6), "57") and shown(th(a8), "70") and all(shown(v, t) for v, t in zip((*a6, *a8), ("0.36", "0.57", "0.15", "0.42"))))
check("基本8(2) 25/16 ≈ 1.56、25/9 ≈ 2.78、1/√2 ≈ 0.707（与えた値からも同じ）", shown(25 / 16, "1.56") and shown(25 / 9, "2.78") and shown(math.sqrt(0.5), "0.707") and shown(0.707 * 0.8**3, "0.36") and shown(0.707 * 0.8, "0.57") and shown(0.707 * 0.6**3, "0.15") and shown(0.707 * 0.6, "0.42"))
check("基本8(2) 図の角 57.4°、70.2°", shown(th(a6), "57.4") and shown(th(a8), "70.2"))
check("基本8(2) 問題文に与えた値 tan57.4° ≈ 1.56、tan70.2° ≈ 2.78", shown(math.tan(math.radians(57.4)), "1.56") and shown(math.tan(math.radians(70.2)), "2.78"))
same = [d for d in range(0, 181) if abs(np.cross(np.r_[accel(0.8, math.radians(d)), 0], [math.cos(math.radians(d)), math.sin(math.radians(d)), 0])[2]) < 1e-7]
check("基本8(2) 力と加速度が同じ向きになるのは 0°、90°、180° だけ（1°きざみ）", same == [0, 90, 180])
h = 1e-6
u1 = accel(0.8, math.pi / 4, h)[0] * h
check("基本8(3) 0.80c では、x の運動量のうち速度を増やす分は 0.36、γ を増やす分は 0.64", close(gam(0.8) * u1 / (math.cos(math.pi / 4) * h), 0.36, 1e-4) and close(1 - 0.8**2, 0.36) and close(1 - 0.36, 0.64))
px = gam(0.8) * 0.8
dg = math.sqrt(1 + (px + math.cos(math.pi / 4) * h) ** 2 + (math.sin(math.pi / 4) * h) ** 2) - gam(0.8)
check("基本8(3) γ の増え方からも 0.64", close(0.8 * dg / (math.cos(math.pi / 4) * h), 0.64, 1e-4))
check("基本8 確かめ：α = 135°、0.80c で θ = 110°。u → c で 90° に近づく", shown(th(accel(0.8, math.radians(135))), "110") and th([math.cos(1) / gam(0.99999) ** 3, math.sin(1) / gam(0.99999)]) > 89.99)
check("基本8 誤り1：0.80c で γ² ≈ 2.8 倍。誤り2：33° と 20°", shown(gam(0.8) ** 2, "2.8") and shown(deg(math.atan(16 / 25)), "33") and shown(deg(math.atan(9 / 25)), "20"))
als = np.linspace(0.001, math.pi / 2 - 0.001, 200001)
sh = np.arctan(25 / 9 * np.tan(als)) - als
i = int(np.argmax(sh))
check("基本8 もう一歩：ずれが最大なのは tanα = 1/γ、α ≈ 31°、θ ≈ 59°、ずれ約 28°、tanθ = γ", close(math.tan(als[i]), 0.6, 1e-3) and shown(deg(als[i]), "31") and shown(deg(als[i] + sh[i]), "59") and shown(deg(sh[i]), "28") and close(math.tan(als[i] + sh[i]), 5 / 3, 1e-3) and close(deg(2 * als[i] + sh[i]), 90, 1e-3))

# ───────── 基本9：真後ろに返る光の上限
MC = 511.0


def eprime(E0, th0):
    """エネルギーと運動量の保存を、電子の質量殻の条件で直接解く（二分法）"""
    def f(Ep):
        pe2 = E0**2 + Ep**2 - 2 * E0 * Ep * math.cos(th0)
        return E0 + MC - Ep - math.sqrt(pe2 + MC**2)
    lo, hi = 0.0, E0
    for _ in range(200):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if f(mid) > 0 else (lo, mid)
    return lo


check("基本9 与えた式は、保存則を直接解いた値と一致（角とエネルギーを変えて）", all(close(1 / eprime(E0, t), 1 / E0 + (1 - math.cos(t)) / MC, 1e-6) for E0 in (50, 511, 2610) for t in (0.5, 1.5, math.pi)))
check("基本9(1) 上限：真後ろ 256、90° で 511 keV", shown(MC / 2, "256") and shown(eprime(1e7, math.pi), "255") and eprime(1e7, math.pi) < MC / 2 and eprime(1e7, math.pi / 2) < MC and close(eprime(1e7, math.pi / 2), MC, 1e-3))
ns = (Fr(1, 2), Fr(1), Fr(2), Fr(10))
back, side = [n_ / (1 + 2 * n_) for n_ in ns], [n_ / (1 + n_) for n_ in ns]
check("基本9(2) 真後ろ 1/4、1/3、2/5、10/21。90° 1/3、1/2、2/3、10/11", back == [Fr(1, 4), Fr(1, 3), Fr(2, 5), Fr(10, 21)] and side == [Fr(1, 3), Fr(1, 2), Fr(2, 3), Fr(10, 11)])
check("基本9(2) 128、170、204、243 と 170、256、341、465 keV（保存則から直接）", all(shown(round(eprime(float(n_) * MC, math.pi), 6), t) for n_, t in zip(ns, ("128", "170", "204", "243"))) and all(shown(round(eprime(float(n_) * MC, math.pi / 2), 6), t) for n_, t in zip(ns, ("170", "256", "341", "465"))))
check("基本9(2) 表の E：256、511 keV、1.02、5.11 MeV", shown(MC / 2, "256") and shown(2 * MC / 1e3, "1.02") and shown(10 * MC / 1e3, "5.11"))
check("基本9(3) 真後ろの伸び 2 × 2.43 = 4.86 pm。エネルギーに直すと上限 mc²/2", close(2 * 2.43, 4.86) and close(2.43 * MC / 4.86, MC / 2) and shown(1240 / MC, "2.43"))
g3 = [eprime(E0, math.pi) for E0 in (1170, 1330, 2610)]
check("基本9(4) 210、214、233 keV（解説の途中の数からも）", all(shown(v, t) for v, t in zip(g3, ("210", "214", "233"))) and shown(1170 / 5.58, "210") and shown(1330 / 6.21, "214") and shown(2610 / 11.2, "233") and shown(2 * 1170 / MC, "4.58") and shown(2 * 1330 / MC, "5.21") and shown(2 * 2610 / MC, "10.2"))
check("基本9(4) 当てたエネルギーは2.2倍、返る光は11%の違い", shown(2610 / 1170, "2.2") and shown((g3[2] / g3[0] - 1) * 100, "11"))
check("基本9(4) 波長 1.06 pm から 0.48 pm", shown(2.43 * MC / 1170, "1.06") and shown(2.43 * MC / 2610, "0.48"))
check("基本9 確かめ：2.5 eV の光が真後ろで失う割合は約1e-5", shown(1 - 1 / (1 + 2 * 2.5e-3 / MC), "1e-5"))
check("基本9 確かめ：E = mc² で電子は 5/3 mc²、4/3 mc。(5/3)² = (4/3)² + 1", 1 + 1 - Fr(1, 3) == Fr(5, 3) and 1 + Fr(1, 3) == Fr(4, 3) and Fr(5, 3) ** 2 == Fr(4, 3) ** 2 + 1)
check("基本9 誤り：減る分は 511 keV で 341 keV、5.11 MeV で 4.87 MeV", shown(MC - eprime(MC, math.pi), "341") and shown((5110 - eprime(5110, math.pi)) / 1e3, "4.87"))
check("基本9 もう一歩：60° の上限は 2mc² ≈ 1.02 MeV、60°より大きい角ではどのエネルギーでもそれ以下", close(MC / (1 - math.cos(math.pi / 3)), 2 * MC) and all(eprime(E0, t) < 1022 for E0 in (2e3, 2e4, 1e6) for t in np.linspace(math.pi / 3 + 1e-3, math.pi, 9)))

sys.exit(0 if ok_all else 1)
