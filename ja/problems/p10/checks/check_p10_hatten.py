#!/usr/bin/env python3
"""問題集 第10巻「フーリエ解析」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤りの値を、解説の式をなぞらずに確かめる
（直接の和、数値積分、時間を刻んで運動を追う計算、差分でつり合いの式を解く計算、SymPy）。
≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p10/checks/check_p10_hatten.py   （各行が OK なら合格）"""
import sys
from decimal import ROUND_HALF_UP, Decimal

import mpmath as mp
import numpy as np
import sympy as sp

mp.mp.dps = 25
pi = np.pi
bad = 0


def check(name, cond):
    global bad
    good = bool(cond)
    bad += not good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=1e-6, ab=1e-9):
    return abs(complex(a) - complex(b)) <= rel * max(abs(complex(a)), abs(complex(b))) + ab


def r(v, s):
    """v を四捨五入すると、文字列 s（書いた桁）になるか。"""
    d = Decimal(s)
    return Decimal(repr(float(v))).quantize(Decimal(1).scaleb(d.as_tuple().exponent), rounding=ROUND_HALF_UP) == d


def trap(y, x):
    return np.sum((y[1:] + y[:-1]) * np.diff(x)) / 2


def rk4(f, y0, t0, t1, n):
    """y' = f(t, y) を4次のルンゲ-クッタで追い、(t の並び, y の並び) を返す。"""
    h = (t1 - t0) / n
    y = np.array(y0, float)
    out = [y.copy()]
    for i in range(n):
        t = t0 + i * h
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        out.append(y.copy())
    return np.linspace(t0, t1, n + 1), np.array(out)


# ══ 発展1　部分和の平均をとると、飛び出しは消えるか ══════════════════
u = np.linspace(.013, 3.12, 71)
Ds = lambda N, u: np.real(sum(np.exp(1j * n * u) for n in range(-N, N + 1)))
D = lambda N, u: np.sin((N + .5) * u) / np.sin(u / 2)
K = lambda N, u: (np.sin(N * u / 2) / np.sin(u / 2)) ** 2 / N
check("発展1 (1) 和 Σe^{inu} = sin((N+½)u)/sin(u/2)（N = 0, 1, 7, 20）", all(np.allclose(Ds(N, u), D(N, u)) for N in (0, 1, 7, 20)))
check("発展1 (1) D_0〜D_{N−1} の平均 = [sin(Nu/2)/sin(u/2)]²/N（N = 1, 2, 9, 20）", all(np.allclose(sum(Ds(j, u) for j in range(N)) / N, K(N, u)) for N in (1, 2, 9, 20)))
check("発展1 (1) u = 0 で D_N = 2N+1、K_N = N", near(Ds(6, 0.), 13) and near(D(6, 1e-6), 13) and near(sum(Ds(j, 0.) for j in range(6)) / 6, 6) and near(K(6, 1e-6), 6))
a_, u_ = sp.symbols("j u", real=True)
check("発展1 (1) 2 sin((j+½)u) sin(u/2) = cos ju − cos (j+1)u", sp.simplify(sp.expand_trig(2 * sp.sin((a_ + sp.Rational(1, 2)) * u_) * sp.sin(u_ / 2) - sp.cos(a_ * u_) + sp.cos((a_ + 1) * u_)).rewrite(sp.exp).expand()) == 0)
uu = np.linspace(-pi, pi, 400000)  # 0 を含まない分点
check("発展1 (2) ∫D_N = ∫K_N = 2π、K_N ≥ 0", near(trap(D(9, uu), uu), 2 * pi, 1e-5) and near(trap(K(9, uu), uu), 2 * pi, 1e-5) and K(9, uu).min() >= 0)
v = np.linspace(1.0001, 1.9999, 50) * pi / 9.5
check("発展1 (2) π/(N+½) < u < 2π/(N+½) で D_N < 0、∫|D_N| > 2π", D(9, v).max() < 0 and trap(abs(D(9, uu)), uu) > 2 * pi * 1.2)
xx = np.linspace(-pi, pi, 20001)[:-1]
wave = lambda x: np.where((x + pi) % (2 * pi) - pi > 0, 1., -1.)
odd = lambda x: np.where(((x + pi) % (2 * pi) - pi) > .7, .4 * x * 0 + .9, np.sin(3 * x))  # 値の飛びがある別の関数（|f| ≤ 1）


def coefs(f, N, m=200000):
    s = (np.arange(m) + .5) / m * 2 * pi - pi
    fs = f(s)
    return {n: np.mean(fs * np.exp(-1j * n * s)) for n in range(-N, N + 1)}


def SA(f, N, x):
    c = coefs(f, N)
    S = [np.real(sum(c[n] * np.exp(1j * n * x) for n in range(-q, q + 1))) for q in range(N)]
    return S, sum(S) / N


ok1 = True
for f in (wave, odd):
    S, A = SA(f, 20, xx[::20])
    ok1 &= abs(A).max() <= 1 + 1e-6
check("発展1 (2) |f| ≤ 1 の2つの関数で |A_20| ≤ 1", ok1)
S, A = SA(wave, 20, xx)
check("発展1 (2)・図1 四角い波の部分和 S_19 の最大は約1.18", r(S[19].max(), "1.18"))
x0 = np.array([.3])
c = 1 / (2 * pi)
dd = .3
check("発展1 (2) 遠くの重み K_N(u) ≤ 1/(N sin²(d/2))（d ≤ |u| ≤ π）", all(K(N, uu[abs(uu) >= dd]).max() <= 1 / (N * np.sin(dd / 2) ** 2) + 1e-12 for N in (5, 20, 100)))
sqS = lambda q, x: 4 / pi * sum(np.sin(p * x) / p for p in range(1, q + 1, 2))
sqA = lambda N, x: 4 / pi * sum((1 - p / N) * np.sin(p * x) / p for p in range(1, N, 2))
check("発展1 (2) 連続な点 x = 0.3 で A_N → 1", abs(sqA(4000, .3) - 1) < 1e-3)
check("発展1 (3) 部分和を直接平均すると、係数は (N−n)/N 倍", np.allclose(A, sqA(20, xx), atol=1e-6))
z = (np.arange(400000) + .5) / 400000 * pi
E = lambda g: 2 * np.mean((1 - g(z)) ** 2) * pi
for N in (2, 10, 20):
    ES, EA = E(lambda x: sqS(N - 1, x)), E(lambda x: sqA(N, x))
    check(f"発展1 (3) N = {N}：A_N の誤差 − S_(N−1) の誤差 = 8/(πN)、倍率は 2∓1/N のあいだ", near(EA - ES, 8 / (pi * N), 1e-5) and 2 - 1 / N < EA / ES < 2 + 1 / N)
    check(f"発展1 (3) N = {N}：8/(π(N+1)) < S_(N−1) の誤差 < 8/(π(N−1))", 8 / (pi * (N + 1)) < ES < 8 / (pi * (N - 1)))
check("発展1 (3) N = 20：8/(20π) ≈ 0.127、2π ≈ 6.28、誤差は約2%と約4%", r(8 / (20 * pi), "0.127") and r(2 * pi, "6.28") and r(ES / 2 / pi * 100, "2") and r(EA / 2 / pi * 100, "4"))
al = sp.symbols("alpha")
xs = sp.symbols("x", real=True)
e2 = sp.integrate(sp.expand((1 - al * sp.sin(xs)) ** 2), (xs, 0, sp.pi)) * 2
check("発展1 確かめ 2乗の誤差 2π − 8α + πα²、α = 4/π で 2π − 16/π、2/π で 2π − 12/π", sp.simplify(e2 - (2 * sp.pi - 8 * al + sp.pi * al**2)) == 0 and sp.simplify(e2.subs(al, 4 / sp.pi) - 2 * sp.pi + 16 / sp.pi) == 0 and sp.simplify(e2.subs(al, 2 / sp.pi) - 2 * sp.pi + 12 / sp.pi) == 0)
check("発展1 確かめ 差 4/π = 8/(πN)（N = 2）、K_1 = 1", near(4 / pi, 8 / (pi * 2)) and np.allclose(K(1, u), 1))
check("発展1 誤り 個数を N−n+1 と数えると N = 2 で A_2 = S_1（本当は S_1/2）", (2 - 1 + 1) / 2 == 1 and np.allclose(sqA(2, u), sqS(1, u) / 2))
check("発展1 もう一歩 x = 0 の傾き：S_(N−1) は 2N/π、A_N は N/π", all(near(sqS(N - 1, 1e-7) / 1e-7, 2 * N / pi, 1e-5) and near(sqA(N, 1e-7) / 1e-7, N / pi, 1e-5) for N in (4, 20)))
check("発展1 図1 A_20 は 0 < x < 1.64 で1をこえない", sqA(20, np.linspace(0, 1.64, 2000)).max() < 1)

# ══ 発展2　同じ長さの輪で、いちばん広い面積を囲む ══════════════════
M = 2**17


def ring(P):
    """閉じた折れ線 P（複素数の並び）を、一定の速さで t = 0〜2π に1周する点。係数・長さ・面積（座標の公式）を返す。"""
    Q = np.append(P, P[0])
    seg = np.abs(np.diff(Q))
    s = np.concatenate([[0], np.cumsum(seg)])
    L = s[-1]
    t = (np.arange(M) + .5) / M * L
    w = np.interp(t, s, Q.real) + 1j * np.interp(t, s, Q.imag)
    cn = np.fft.fft(w) / M * np.exp(-1j * np.fft.fftfreq(M, 1 / M) * pi / M)
    A = .5 * np.sum(P.real * np.roll(P.imag, -1) - np.roll(P.real, -1) * P.imag)
    return cn, np.fft.fftfreq(M, 1 / M), L, A


th = np.linspace(0, 2 * pi, 4001)[:-1]
shapes = {
    "だ円": 2 * np.cos(th) + 1j * np.sin(th),
    "へこみのある形": (1 + .3 * np.cos(3 * th)) * np.exp(1j * th) + .7,
    "三角形": np.array([0, 3, 1 + 2j]),
    "正方形": np.array([0, .25, .25 + .25j, .25j]),
}
for nm, P in shapes.items():
    cn, n, L, A = ring(P)
    L2 = 4 * pi**2 * np.sum(n**2 * abs(cn) ** 2)
    A2 = pi * np.sum(n * abs(cn) ** 2)
    check(f"発展2 (1)(2) {nm}：ℓ² = 4π²Σn²|c_n|²、A = πΣn|c_n|²、ℓ² > 4πA", near(L2, L**2, 2e-3) and near(A2, A, 1e-4) and L**2 > 4 * pi * A)
cn, n, L, A = ring(1.3 * np.exp(1j * th) + 2 - 1j)
check("発展2 (2) 円では ℓ² = 4πA で、0と1以外の c_n は0（中心はどこでもよい）", near(L**2, 4 * pi * A, 1e-5) and np.max(np.abs(cn[(n != 0) & (n != 1)])) < 1e-5 and near(abs(cn[n == 1][0]), L / 2 / pi, 1e-5))
check("発展2 (2) n² − n は、整数で0以上、0になるのは n = 0, 1 だけ", all(q * q - q >= 0 for q in range(-50, 51)) and [q for q in range(-50, 51) if q * q == q] == [0, 1])
cn, n, L, A = ring(shapes["正方形"])
sel = (abs(n) <= 41) & (n != 0)
pred = np.where(np.mod(n[sel], 4) == 1, -(1 + 1j) * L / (pi**2 * n[sel] ** 2), 0)
check("発展2 (3) 正方形（最初の辺を x 軸の向き）：c_n = −(1+i)ℓ/(π²n²)（n を4で割った余りが1）、ほかは0", np.allclose(cn[sel], pred, atol=1e-7))
check("発展2 (3) |c_n| = √2 ℓ/(π²n²)", near(abs(cn[n == 5][0]), np.sqrt(2) / (pi**2 * 25), 1e-4))
b1 = float(mp.nsum(lambda q: (-1) ** int(q) / (2 * q + 1) ** 3, [0, mp.inf]))
check("発展2 与えた値：Σ奇数 1/n² = π²/8、1 − 1/3³ + 1/5³ − … = π³/32", near(mp.nsum(lambda q: 1 / (2 * q + 1) ** 2, [0, mp.inf]), pi**2 / 8) and near(b1, pi**3 / 32))
check("発展2 (3) 2つの級数は ℓ²、ℓ²/16、最大値の π/4 ≈ 0.79 倍", near(4 * 2 / pi**2 * pi**2 / 8, 1) and near(2 / pi**3 * pi**3 / 32, 1 / 16) and r((1 / 16) / (1 / (4 * pi)), "0.79") and near((1 / 16) * 4 * pi, pi / 4))
Mg = lambda q: 1 / (4 * q * np.tan(pi / q))
P7 = np.exp(2j * pi * np.arange(7) / 7)
check("発展2 確かめ 正M角形の面積 ℓ²/(4M tan(π/M))（M = 7 で直接）、比 (M/π)tan(π/M) は M = 4 で 4/π、M → ∞ で 1", near(ring(P7)[3] / ring(P7)[2] ** 2, Mg(7)) and near(1 / (4 * pi * Mg(4)), 4 / pi) and near(1 / (4 * pi * Mg(1e5)), 1, 1e-8))
check("発展2 確かめ π³ ≈ 31.0、2/π³ ≈ 0.0645、1 − 1/27 + 1/125 ≈ 0.971、積 0.0626", r(pi**3, "31.0") and r(2 / pi**3, "0.0645") and r(1 - 1 / 27 + 1 / 125, "0.971") and r(2 / pi**3 * (1 - 1 / 27 + 1 / 125), "0.0626"))
check("発展2 誤り |n| を使うと面積 0.0678ℓ²", r(2 / pi**3 * float(mp.nsum(lambda q: 1 / (2 * q + 1) ** 3, [0, mp.inf])), "0.0678"))
check("発展2 誤り |c_n| ∝ 1/|n| なら n²|c_n|² は一定で、和は発散", len({round((q * (1 / q)) ** 2, 9) for q in range(1, 40, 2)}) == 1)

# ══ 発展3　とびとびの値から、全体を取り戻す ══════════════════════
f3 = lambda x: np.sinc(np.asarray(x) / pi) ** 2
g3 = lambda x: f3(x - .3) + .5 * f3(x + 1.1)  # 左右で形のちがう例（変換は |k| ≥ 2 で0）
KK = 2.
nn = np.arange(-200000, 200001)
xn = nn * pi / KK
rec = lambda f, x, sgn=1: float(np.sum(f(xn) * np.sinc(KK * (x - sgn * xn) / pi)))
check("発展3 (1) とびとびの値から f(x) が戻る（偶関数でない例でも）", all(near(rec(f3, x), f3(x), ab=1e-6) and near(rec(g3, x), g3(x), ab=1e-6) for x in (.4, 1.9, -2.7)))
check("発展3 (1) ほかの点では0、自分の点では1になる山", all(abs(np.sinc(KK * (xn[200000 + m] - xn[200000]) / pi)) < 1e-12 for m in (1, 2, -5)) and np.sinc(0.) == 1)
tri = lambda k: pi * (1 - abs(k) / 2)
check("発展3 (2) (sin x/x)² の変換 = π(1 − |k|/2)（逆変換で確かめる）", all(near(mp.quad(lambda k: mp.pi * (1 - k / 2) * mp.cos(k * y), [0, 1, 2]) / mp.pi, f3(y)) for y in (.3, 1.7, 4.)))
kk = np.linspace(-4, 4, 80001)
rk = (abs(kk) < 1) * 1.
check("発展3 (2) 幅2の四角い山どうしの畳み込み = 2 − |k|（|k| < 2）", all(near(trap(rk * (abs(q - kk) < 1), kk), max(0, 2 - abs(q)), ab=1e-3) for q in (0, .7, -1.5, 2.3)))
I1 = 2 * (mp.quad(lambda x: (mp.sin(x) / x) ** 2, mp.linspace(0, 40 * mp.pi, 81)) + 1 / (2 * 40 * mp.pi))
check("発展3 (2) ∫(sin x/x)² dx = π（直接の数値積分）、長方形の和 (π/K)Σf(x_n) = π", near(I1, pi, 1e-5) and near(pi / KK * np.sum(f3(xn)), pi, 2e-6))
I2 = 2 * mp.quad(lambda x: (mp.sin(x) / x) ** 4, mp.linspace(0, 40 * mp.pi, 81))
check("発展3 (2)・確かめ ∫f² dx = 2π/3 = 長方形の和 = k の側の積分", near(I2, 2 * pi / 3, 1e-6) and near(pi / KK * np.sum(f3(xn) ** 2), 2 * pi / 3) and near(1 / (2 * pi) * 2 * mp.quad(lambda k: tri(k) ** 2, [0, 2]), 2 * pi / 3))
G1 = pi / KK * np.sum(g3(xn))
check("発展3 (2) 偶関数でない例でも、和は積分 1.5π に一致", near(G1, 1.5 * pi, 1e-5))
check("発展3 確かめ 奇数の 1/n⁴ の和 = π⁴/96、(π/2)(1 + 2·16/π⁴·π⁴/96) = 2π/3", near(mp.nsum(lambda q: 1 / (2 * q + 1) ** 4, [0, mp.inf]), pi**4 / 96) and near(pi / 2 * (1 + 2 * 16 / 96), 2 * pi / 3))
check("発展3 (3) 点 x_n の上で cos(K+q)x = cos(K−q)x", all(near(np.cos((KK + .37) * m * pi / KK), np.cos((KK - .37) * m * pi / KK)) for m in range(-9, 10)))
check("発展3 (3) 20 kHz：間隔 25 μs、1秒に4万回", near(pi / (2 * pi * 20e3), 25e-6) and near(1 / 25e-6, 4e4))
check("発展3 (3)・図2 25 μs ごとの点で 30 kHz と 10 kHz が同じ値", all(near(np.cos(2 * pi * 30e3 * m * 25e-6), np.cos(2 * pi * 10e3 * m * 25e-6)) for m in range(40)))
xw = nn * pi
check("発展3 誤り 間隔 2π/K（= π）では、和は π（たまたま合う）、2乗の和も π（正しくは 2π/3）", near(pi * np.sum(f3(xw)), pi) and near(pi * np.sum(f3(xw) ** 2), pi))
check("発展3 誤り 番号の符号を忘れると f(−x) が出る（偶関数では気づけない）", near(rec(g3, 1.3, -1), g3(-1.3), ab=1e-6) and not near(g3(1.3), g3(-1.3), 1e-2) and near(rec(f3, 1.3, -1), f3(1.3), ab=1e-6))
check("発展3 誤り x = x_1 で、正しい値とちがう", not near(rec(g3, pi / 2, -1), g3(pi / 2), 1e-2))

# ══ 発展4　等間隔に押された弦 ══════════════════════════════════
Sg, Kb, Pf, Lh = 3., 5., 2., .9
kap = np.sqrt(Kb / Sg)
# つり合いの式を差分で直接解く（周期 2L、原点の1点に力 P）
m = 4000
h = 2 * Lh / m
from scipy.sparse import csc_matrix, diags  # noqa: E402
from scipy.sparse.linalg import spsolve  # noqa: E402

A4 = diags([Sg / h**2, -2 * Sg / h**2 - Kb, Sg / h**2], [-1, 0, 1], shape=(m, m)).tolil()
A4[0, m - 1] = A4[m - 1, 0] = Sg / h**2
rhs = np.zeros(m)
rhs[0] = -Pf / h
yy = spsolve(csc_matrix(A4), rhs)
Y0, YL = Pf / (2 * Sg * kap * np.tanh(kap * Lh)), Pf / (2 * Sg * kap * np.sinh(kap * Lh))
check("発展4 (1) 差分で解いた y(0)、y(L) と、P/(2Sκ tanh κL)、P/(2Sκ sinh κL) が一致", near(yy[0], Y0, 1e-5) and near(yy[m // 2], YL, 1e-5))
y1 = lambda x: Pf / (2 * Sg * kap) * np.exp(-kap * abs(x))
check("発展4 (1) y₁：x ≠ 0 で S y″ = K y、x = 0 で傾きが P/S だけ減る", near((y1(.5 + 1e-4) - 2 * y1(.5) + y1(.5 - 1e-4)) / 1e-8 * Sg, Kb * y1(.5), 1e-5) and near((y1(1e-7) - y1(0)) / 1e-7 - (y1(0) - y1(-1e-7)) / 1e-7, -Pf / Sg, 1e-5))
xq = .37
cop = lambda x: sum(y1(x - 2 * Lh * q) for q in range(-60, 61))
qn = np.arange(-200000, 200001)
ser = lambda x: Pf / (2 * Lh) * np.sum(np.cos(qn * pi / Lh * x) / (Sg * (qn * pi / Lh) ** 2 + Kb))
check("発展4 (1) 写しの和 = フーリエ級数 = 差分の解（x = 0, 0.37, L）", all(near(cop(x), ser(x), 1e-4) for x in (0, xq, Lh)) and near(np.interp(xq, np.arange(m) * h, yy), cop(xq), 1e-5))
check("発展4 (2) Σ1/(n²+s²) = π/(s tanh πs)（s = 0.4, 1.3）", all(near(mp.nsum(lambda q: 1 / (q * q + s * s), [-mp.inf, mp.inf]), pi / (s * np.tanh(pi * s))) for s in (.4, 1.3)))
zz = sp.symbols("z", positive=True)
check("発展4 (2) z/tanh z = 1 + z²/3 + …、(1+z²/2)/(1+z²/6) も同じ2次の項", sp.series(zz / sp.tanh(zz), zz, 0, 4).removeO() == 1 + zz**2 / 3 and sp.series((1 + zz**2 / 2) / (1 + zz**2 / 6), zz, 0, 4).removeO() == 1 + zz**2 / 3)
check("発展4 (2) P/(2LK) は n = 0 の項、P/(2SκtanhκL) = (P/2LK)·z/tanh z", near(Pf / (2 * Lh) / Kb, Pf / (2 * Lh * Kb)) and near(Y0, Pf / (2 * Lh * Kb) * kap * Lh / np.tanh(kap * Lh)))
zc = float(mp.acosh(1 / mp.mpf("0.99")))
check("発展4 (2) 1/0.99 ≈ 1.0101、z² ≤ 0.0202、z ≤ 0.142、およそ 0.14、間隔は 0.28/κ", r(1 / .99, "1.0101") and r(2 * (1 / .99 - 1), "0.0202") and r(np.sqrt(.0202), "0.142") and r(zc, "0.142") and r(zc, "0.14") and r(2 * .14, "0.28") and 1 / np.cosh(.14) >= .99)
hsum = lambda f, hh, q=4000: hh * float(np.sum(f(np.arange(-q, q + 1) * hh)))
fa = lambda x: np.exp(-(x - .2) ** 2) * (1 + .5 * x)
fta = lambda k: np.sum(fa(np.linspace(-12, 12, 48001)) * np.exp(-1j * k * np.linspace(-12, 12, 48001))) * 24 / 48000
check("発展4 (3) Σf(2Lm) = (1/2L)Σf̃(nπ/L)（左右で形のちがう例）", near(np.sum(fa(np.arange(-40, 41) * 2 * Lh)), sum(fta(q * pi / Lh) for q in range(-12, 13)) / (2 * Lh)))
mp.mp.dps = 40
gs = lambda hh: hh * mp.nsum(lambda q: mp.e ** (-(q * hh) ** 2 / mp.mpf(2)), [-mp.inf, mp.inf]) / mp.sqrt(2 * mp.pi) - 1
e1, e2_ = gs(mp.mpf(1)), gs(mp.mpf(2))
check("発展4 (3) ガウス関数の誤差：h = σ で約 5×10⁻⁹、h = 2σ で約 1.4%（0.014）", r(e1 * mp.mpf(10) ** 9, "5") and r(e2_ * 100, "1.4") and r(e2_, "0.014") and near(e1, 2 * mp.e ** (-2 * mp.pi**2), 1e-6, 1e-18) and near(e2_, 2 * mp.e ** (-mp.pi**2 / 2), 1e-6, 1e-12))
mp.mp.dps = 25
check("発展4 与えた値：e^{−2π²} ≈ 2.7×10⁻⁹、e^{−π²/2} ≈ 0.0072", r(np.exp(-2 * pi**2) * 1e9, "2.7") and r(np.exp(-pi**2 / 2), "0.0072"))
exp_err = lambda ah: hsum(lambda x: np.exp(-abs(x)), ah) / 2 - 1
check("発展4 (3) e^{−a|x|}：ah = 1 の誤差は約8%（(ah)²/12 も約8%）、半分にすると約 1/4", r(exp_err(1.) * 100, "8") and r(100 / 12, "8") and near(exp_err(.02), .02**2 / 12, 1e-3) and .24 < exp_err(.5) / exp_err(1.) < .27)
check("発展4 確かめ e^{−2} ≈ 0.1353、e^{−8} ≈ 0.0003、和 ≈ 2.542、√(2π) ≈ 2.507、比 1.014", r(np.exp(-2), "0.1353") and r(np.exp(-8), "0.0003") and r(2 * (1 + 2 * .1353 + 2 * .0003), "2.542") and r(hsum(lambda x: np.exp(-x * x / 2), 2.), "2.543") and r(np.sqrt(2 * pi), "2.507") and r(2.542 / 2.507, "1.014"))
check("発展4 確かめ s → 0 で π/(s tanh πs) − 1/s² → π²/3 = 2Σ1/n²", near(mp.pi / (mp.mpf("1e-4") * mp.tanh(mp.pi * mp.mpf("1e-4"))) - mp.mpf(10) ** 8, pi**2 / 3, 1e-5))
check("発展4 誤り 片側だけ数えると y(L)/y(0) → 1/2", near(.5 / np.cosh(1e-4), .5))
wr = np.sum(Pf / (Sg * (qn * pi / Lh) ** 2 + Kb))  # c_n に 1/(2L) をつけ忘れた y(0)
check("発展4 誤り 係数の 1/(2L) を忘れると、和の式の右辺が 2L で割られて残る", near(cop(0) / (Pf * Lh**2 / (Sg * pi**2)), pi / (kap * Lh / pi * np.tanh(kap * Lh)) / (2 * Lh)) and near(wr, 2 * Lh * cop(0), 1e-4))
check("発展4 誤り 1.4% の 1/4 は 0.36%", r(float(e2_) * 100 / 4, "0.36"))
ysh = lambda x, z: z * np.cosh(z * (1 - x)) / np.sinh(z)
check("発展4 図2 平均のへこみを1とした形：平均が1で、y(0) は z/tanh z", all(near(trap(ysh(np.linspace(0, 1, 20001), z), np.linspace(0, 1, 20001)), 1, 1e-6) and near(ysh(0, z), z / np.tanh(z)) for z in (.5, 3.)))

check("発展4 図2 y(L)/y(0)：κL = 0.5 で約89%、κL = 3 で約10%", r(ysh(1, .5) / ysh(0, .5) * 100, "89") and r(ysh(1, 3.) / ysh(0, 3.) * 100, "10"))

# ══ 発展5　力がした仕事を、角振動数ごとに分ける ════════════════════
m5, g5, w5 = 1.4, .5, 3.0
rho = lambda w, g=g5, w0=w5, mm=m5: g * w * w / (mm * ((w * w - w0 * w0) ** 2 + (g * w) ** 2))
check("発展5 (1) ρ = Re χ_v、いつも0以上", all(near((-1j * w / (m5 * (w5**2 - w * w - 1j * g5 * w))).real, rho(w)) for w in (-7., -.4, 2.9, 7.)) and rho(np.linspace(-50, 50, 9999)).min() >= 0)


def work(F, t0, t1, g, w0, mm, n):
    """運動方程式を刻んで、力がした仕事 ∫Fv dt と、終わりの状態を求める。"""
    T, Y = rk4(lambda t, y: np.array([y[1], F(t) / mm - g * y[1] - w0 * w0 * y[0], F(t) * y[1]]), [0, 0, 0], t0, t1, n)
    return Y[-1][2], Y[-1]


Fp = lambda t: np.exp(-t * t / .5) * (1 + .8 * t)
tt = np.linspace(-5, 5, 20001)
Ft = lambda w: trap(Fp(tt) * np.exp(1j * w * tt), tt)
ww = np.linspace(-30, 30, 6001)
Wsp = trap(np.array([abs(Ft(w)) ** 2 * rho(w) for w in ww]), ww) / 2 / pi
Wdir = work(Fp, -5, 5, g5, w5, m5, 8000)[0]
check("発展5 (1) W = ∫|F̃|²ρ dω/2π（刻んだ計算と一致）", near(Wdir, Wsp, 1e-5))
for g, w0 in ((.5, 3.), (4., 1.), (.05, 8.)):
    eps = 1e-4
    Wb, st = work(lambda t: .8 / eps * (0 <= t < eps), 0, eps, g, w0, m5, 400)
    check(f"発展5 (2) 短い力（力積 0.8、γ = {g}、ω₀ = {w0}）：W = J²/(2m)", near(Wb, .8**2 / 2 / m5, 3e-3))
Irho = lambda g, w0: 2 * (mp.quad(lambda w: g * w * w / ((w * w - w0 * w0) ** 2 + (g * w) ** 2), sorted({0, w0 / 2, max(w0 - g, w0 / 3), w0, w0 + g, 3 * w0 + g, 30 + 3 * w0, 1000, mp.mpf(10) ** 5})) + g / mp.mpf(10) ** 5)
check("発展5 (2) ∫ρ dω = π/m（γ、ω₀ によらない）", all(near(Irho(g, w0), pi, 1e-6) for g, w0 in ((.5, 3.), (4., 1.), (.05, 8.))))
check("発展5 (2) ω₀ = 0：∫γ/(ω²+γ²) dω = π", near(mp.quad(lambda w: .7 / (w * w + .49), [-mp.inf, 0, mp.inf]), pi))
check("発展5 (3) ρ の山：高さ 1/(mγ)、u = ±γ/2 で半分、1つの山の面積 π/(2m)", near(rho(w5, .01), 1 / (m5 * .01)) and near(rho(w5 + .005, .01) / rho(w5, .01), .5, 5e-3) and near(2 * mp.quad(lambda v: mp.mpf(1) / (4 * v * v + 1), [0, 1, mp.inf]), pi / 2))
check("発展5 (3) e^{iω₀t} の分の大きさは、ω₀ の近くで F₀/(2ω₀) をこえない", all(abs(.5 * (np.exp(2j * w5 * q) - 1) / (2 * w5)) <= 1 / (2 * w5) + 1e-12 for q in np.linspace(10, 30, 200)))
Tm = 5.
check("発展5 与えた積分 ∫sin²(uT/2)/u² du = πT/2", near(2 * (mp.quad(lambda y: (mp.sin(y * Tm / 2) / y) ** 2, mp.linspace(0, 80 * mp.pi / Tm, 161)) + 1 / (2 * 80 * mp.pi / Tm)), pi * Tm / 2, 1e-4))
gs5, wb = .02, 20.
Wsim = lambda T: work(lambda t: np.cos(wb * t), 0, T, gs5, wb, 1., int(T * 200))[0]
Wan = lambda T, g=gs5: (T - 2 / g * (1 - np.exp(-g * T / 2))) / (2 * g)
T1, T2, T3 = 60 * 2 * pi / wb, 640 * 2 * pi / wb, 2000 * 2 * pi / wb
check("発展5 (3) 運動を直接追った W が、振れ幅の育ち方から求めた式と一致（γT ≈ 0.4, 4, 13）", all(near(Wsim(T), Wan(T), 1e-2) for T in (T1, T2, T3)))
check("発展5 (3) T ≪ 1/γ で F₀²T²/(8m)、T ≫ 1/γ で F₀²T/(2mγ)", near(Wan(.001 / gs5), (.001 / gs5) ** 2 / 8, 1e-3) and near(Wan(1e4 / gs5), (1e4 / gs5) / (2 * gs5), 1e-3))
check("発展5 (3) 入れかわり T = 4/γ、そのとき W = 2F₀²/(mγ²)", near((4 / gs5) ** 2 / 8, (4 / gs5) / (2 * gs5)) and near((4 / gs5) ** 2 / 8, 2 / gs5**2))
check("発展5 (3) 仕事率の平均 F₀²/(2mγ)（共鳴しているときの速度の振幅 F₀/(mγ)）", near(.5 * abs(-1j * wb / (wb**2 - wb**2 - 1j * gs5 * wb)), 1 / (2 * gs5)))
check("発展5 確かめ T = 0.1/γ で 0.98 倍、T = 100/γ で 0.98 倍", r(Wan(.1, 1.) / (.01 / 8), "0.98") and r(Wan(100., 1.) / 50, "0.98"))
check("発展5 誤り T = 40/γ で F₀²T²/(8m) は、長いときの見積もりの10倍", near((40.**2 / 8) / (40 / 2), 10))
check("発展5 誤り v(0) に J/m を使うと J²/m で2倍", near((1 / m5) / (1 / 2 / m5), 2))
check("発展5 図1 T = 1/γ では |F̃|² の半分の幅が ρ より広く、T = 40/γ では狭い", np.sinc(.5 / 2 / pi) ** 2 > .5 and np.sinc(.5 * 40 / 2 / pi) ** 2 < .5)

# ══ 総合1　箱のゆれを、中のおもりで測る ══════════════════════════
w0 = 2.0e3
gam = np.sqrt(2) * w0
alp = w0 / np.sqrt(2)


def record(a, t0, t1, n, y0=(0, 0)):
    """x″ + γx′ + ω₀²x = −a(t) を刻んで、時刻と記録 y = −ω₀²x を返す。"""
    T, Y = rk4(lambda t, y: np.array([y[1], -a(t) - gam * y[1] - w0 * w0 * y[0]]), list(y0), t0, t1, n)
    return T, -w0 * w0 * Y[:, 0]


# (1) 床から見た運動を直接追う：箱の位置 X(t) = B sin Ωt の中のおもり（床から見た位置 q）。ばねと抵抗は箱に対するずれで決まる
B, Om = 1e-4, 900.
X = lambda t: B * np.sin(Om * t)
Xv = lambda t: B * Om * np.cos(Om * t)
T, Q = rk4(lambda t, q: np.array([q[1], -w0**2 * (q[0] - X(t)) - gam * (q[1] - Xv(t))]), [0, B * Om], 0, .02, 20000)
T, Yr = record(lambda t: -B * Om**2 * np.sin(Om * t), 0, .02, 20000)
check("総合1 (1) 床から見て追った q − X と、x″ + γx′ + ω₀²x = −a の解が一致", np.allclose(-(w0**2) * (Q[:, 0] - X(T)), Yr, atol=1e-5 * abs(Yr).max()))
Rw = lambda w: w0**2 / (w0**2 - w * w - 1j * gam * w)
check("総合1 (2) |R|² = 1/(1 + (ω/ω₀)⁴)", all(near(abs(Rw(q * w0)) ** 2, 1 / (1 + q**4)) for q in (.1, .7, 1., 3., 10.)))
T, Yr = record(lambda t: np.sin(300 * t), 0, .06, 30000)
i = T > .03
amp = np.max(abs(Yr[i]))
check("総合1 (2) ω = 0.15ω₀ のゆれ：記録の振れ幅は1倍、遅れは √2/ω₀ ≈ 0.71 ms", near(amp, 1, 5e-3) and near(np.max(abs(Yr[i] - np.sin(300 * (T[i] - np.sqrt(2) / w0)))), 0, ab=5e-3) and r(np.sqrt(2) / w0 * 1e3, "0.71") and r(1.41 / 2.0e3 * 1e4, "7.1"))
s_ = sp.symbols("s")
check("総合1 (2) R と e^{i√2 s} は、s の2次の項まで同じ（1 + i√2 s − s²）", sp.simplify(sp.series(1 / (1 - s_**2 - sp.I * sp.sqrt(2) * s_), s_, 0, 3).removeO() - sp.series(sp.exp(sp.I * sp.sqrt(2) * s_), s_, 0, 3).removeO()) == 0 and sp.simplify(sp.series(sp.exp(sp.I * sp.sqrt(2) * s_), s_, 0, 3).removeO() - (1 + sp.I * sp.sqrt(2) * s_ - s_**2)) == 0)
o15 = sum(1 / q**2 for q in range(1, 16, 2))
check("総合1 (3) 問題文で与えた約97%（n ≤ 15 の割合 (8/π²)Σ1/n²）、1/√2 ≈ 0.71", r(800 / pi**2 * o15, "97") and r(abs(Rw(w0)), "0.71"))
Tq = (np.arange(200000) + .5) / 200000 * 2 * pi
low = sum(4 / (pi * q) * np.sin(q * Tq) for q in range(1, 16, 2))
check("総合1 (3) 四角い波の n ≤ 15 の成分だけで作った波の2乗の平均も同じ割合", near(np.mean(low**2), 8 / pi**2 * o15, 1e-6))
Th = 15 * pi / w0  # 四角い波の半周期
st3, seg3 = (0., 0.), []
for q in range(8):  # 半周期ずつ、段差をまたがずに追ってつなぐ
    a3 = (-1.) ** q
    T, Y = rk4(lambda t, y: np.array([y[1], -a3 - gam * y[1] - w0 * w0 * y[0]]), list(st3), 0, Th, 4096)
    st3 = tuple(Y[-1])
    seg3.append(-w0 * w0 * Y[:-1])
F3 = 2 * np.abs(np.fft.rfft(np.concatenate([seg3[6][:, 0], seg3[7][:, 0]]))) / 8192
check("総合1 (3) 刻んで追った記録の成分：n = 15 は 4a₀/(15π) の0.71倍、n = 45, 75, 105 は 900a₀/(πn³)（1%以内）", r(F3[15] / (4 / (15 * pi)), "0.71") and all(near(F3[q], 900 / (pi * q**3), 1e-2) for q in (45, 75, 105)))
D3 = np.concatenate([seg3[6][:, 1], seg3[7][:, 1]])
check("総合1 (3) 記録の傾きは、段差の瞬間にも飛ばない（刻みを2倍にすると、となりの値との差も約2倍。飛ぶなら変わらない）", near(np.abs(np.diff(D3[::2])).max() / np.abs(np.diff(D3)).max(), 2, .05))
stp = lambda q: 1 - np.exp(-q) * (np.cos(q) + np.sin(q))
T, Yr = record(lambda t: 1., 0, .006, 30000)
check("総合1 (4) 段差の加速度：刻んだ記録 = 1 − e^{−u}(cos u + sin u)", np.allclose(Yr, stp(alp * T), atol=1e-6))
j = np.argmax(Yr)
check("総合1 (4) 最大は u = π、1.043 倍（約4.3%）、時刻 2.2 ms", near(alp * T[j], pi, 1e-3) and r(Yr[j], "1.043") and r((Yr[j] - 1) * 100, "4.3") and r(T[j] * 1e3, "2.2") and r(np.exp(-pi), "0.043"))
check("総合1 (4) ω₁ = γ/2 = ω₀/√2", near(np.sqrt(w0**2 - gam**2 / 4), alp) and near(gam / 2, alp))
check("総合1 (4) ギブス現象なら段差の両側に飛び出しがある（四角い波の S_19 は x < 0 でも −1.18）", r(sqS(19, np.linspace(-1, 0, 5000)).min(), "-1.18"))
eps = 1e-6  # とても短い衝突（1 μs）
T1, Y1 = record(lambda t: 2.0 / eps if t < eps else 0., 0, eps, 200)
x1 = -Y1[-1] / w0**2
T, Yr = record(lambda t: 0., 0, .01, 40000, y0=(-2.0 * eps / 2, -2.0))
pk = np.max(Yr) / w0**2
check("総合1 (5) 短い衝突 ΔV = 2.0 m/s：ずれの最大 e^{−π/4}ΔV/ω₀ ≈ 0.456ΔV/ω₀ ≈ 0.46 mm（4.6×10⁻⁴ m）", near(pk, np.exp(-pi / 4) * 2.0 / w0, 3e-3) and r(np.exp(-pi / 4), "0.456") and r(np.exp(-pi / 4) * 2.0 / w0 * 1e3, "0.46") and r(np.exp(-pi / 4) * 2.0 / w0 * 1e4, "4.6"))
check("総合1 (5) 最大の時刻は αt = π/4、記録の面積は ΔV", near(alp * T[np.argmax(Yr)], pi / 4, 5e-3) and near(trap(Yr, T), 2.0, 2e-3))
check("総合1 (5) 記録の最大は約 1.8×10³ m/s²、0.02 ms の衝突の平均の加速度は 1.0×10⁵ m/s²", r(np.exp(-pi / 4) * w0 * 2.0 / 1e3, "1.8") and near(2.0 / 2e-5, 1.0e5))
smax = (1 / .99**2 - 1) ** .25
check("総合1 (6) 1/0.9801 ≈ 1.0203、√0.0203 ≈ 0.1425、√0.1425 ≈ 0.377、s ≤ 0.377", near(.99**2, .9801) and r(1 / .9801, "1.0203") and r(np.sqrt(.0203), "0.1425") and int(np.sqrt(.1425) * 1000) == 377 and int(smax * 1000) == 377)
sig = 2 / (smax * w0) * 1e3
check(f"総合1 (6) σ ≥ {sig:.3f} ms：約 2.65 ms、切り上げて 2.7 ms。e^{{−2}} ≈ 14%", r(sig, "2.65") and r(2 / (.377 * w0) * 1e3, "2.65") and sig <= 2.7 < sig + .1 and r(np.exp(-2) * 100, "14") and abs(Rw(2 / 2.7e-3)) >= .99)
s100 = (1e4 - 1) ** .25
dt = pi / (10 * w0)
check("総合1 (7) |R| = 1/100 は s ≈ 10、ω = 2.0×10⁴ rad/s、Δt ≤ 1.57×10⁻⁴ s（0.157 ms）", r(s100, "10.00") and near(10 * w0, 2.0e4) and r(dt * 1e4, "1.57") and r(dt * 1e3, "0.157"))
N7 = 640
t7 = np.arange(N7) * .10 / N7
check("総合1 (7) 0.10/(1.57×10⁻⁴) ≈ 637、およそ640個、成分の間隔 10 Hz", r(.10 / 1.57e-4, "637") and r(.10 / dt / 10, "64") and near(1 / .10, 10))
F7 = np.abs(np.fft.fft(np.cos(2 * pi * 730 * t7)))
check("総合1 (7) 640個の値では、730 Hz のゆれが j = 73 と N − 73 の組に現れ、区別できるのは N/2 まで（3200 Hz ≥ 10ω₀/2π）", sorted(np.argsort(F7)[-2:]) == [73, N7 - 73] and N7 / 2 * 10 >= 10 * w0 / 2 / pi)
check("総合1 (8) 9.8 m/s² で 2.5 μm、ω₀ を2倍で約 0.6 μm、1/|R(10ω₀)| ≈ 100", r(Decimal("9.8") / Decimal(4), "2.5") and r(9.8 / (2 * w0) ** 2 * 1e6, "0.6") and r(1 / abs(Rw(10 * w0)), "100"))
check("総合1 確かめ ω → ∞ で R ≈ −ω₀²/ω²（おもりは床に対して動かない）", near(Rw(1e4 * w0) * 1e8, -1, 1e-3))
check("総合1 確かめ ∫2e^{−w} sin w dw = 1、∫w e^{−w} sin w dw = 1/2（遅れの平均 √2/ω₀）", near(mp.quad(lambda q: 2 * mp.e ** (-q) * mp.sin(q), [0, 5, 40]), 1) and near(mp.quad(lambda q: q * mp.e ** (-q) * mp.sin(q), [0, 5, 40]), .5) and near(1 / alp, np.sqrt(2) / w0))
wrong = float(mp.quad(lambda t: w0**2 / w0 * mp.e ** (-alp * t) * mp.sin(w0 * t), mp.linspace(0, .03, 31)))
check("総合1 誤り ω₁ の代わりに ω₀ を使うと、約 0.67a₀ に落ち着く", r(wrong, "0.67"))
check("総合1 誤り 間隔 2π/(10ω₀) ≈ 0.31 ms：約320個、j は約160まで、5ω₀ まで", r(2 * pi / (10 * w0) * 1e3, "0.31") and r(.10 / (2 * dt) / 10, "32") and near(pi / (2 * dt), 5 * w0))
Rg = lambda q, g: 1 / np.sqrt((1 - q * q) ** 2 + (g * q) ** 2)
qq = np.linspace(0, 3, 300001)
check("総合1 もう一歩 γ = ω₀ では ω₀/√2 で約1.15倍の山、γ = √2ω₀ では山がなく、少し小さいと山ができる", r(Rg(qq, 1.).max(), "1.15") and near(qq[np.argmax(Rg(qq, 1.))], 1 / np.sqrt(2), 1e-4) and Rg(qq, np.sqrt(2)).max() <= 1 + 1e-12 and Rg(qq, 1.35).max() > 1)

print()
print("合わないもの:", bad)
sys.exit(1 if bad else 0)
