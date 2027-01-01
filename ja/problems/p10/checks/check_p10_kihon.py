#!/usr/bin/env python3
"""問題集 第10巻「フーリエ解析」基本1〜11 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらない道筋
（数値積分、級数を実際に足す計算、離散フーリエ変換の直接計算、時間を刻む計算、SymPy）で確かめる。
書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p10/checks/check_p10_kihon.py"""
import math
from decimal import ROUND_HALF_UP, Decimal

import mpmath as mp
import numpy as np
import sympy as sp

mp.mp.dps = 20
ok_all = True
pi = math.pi
R_ = sp.Rational


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b))) == 0


def close(a, b, tol=1e-6):
    return abs(complex(a) - complex(b)) <= tol * max(1.0, abs(complex(b)))


def shown(exact, text):
    """本文に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def altsum(fn, s=None):
    """符号を変えながら続く級数の和（mpmath の加速つき）"""
    return float(mp.nsum(lambda j: fn(int(j)), [0, mp.inf]))


def integ(f, *pts):
    return complex(mp.quad(f, list(pts)))


# ── 基本1　半周期ずらして、足し引きする ────────────────────
f1 = lambda v: (np.asarray(v, float) + pi) % (2 * pi) - pi
g1 = lambda v: (f1(v) - f1(np.asarray(v) + pi)) / 2
h1 = lambda v: (f1(v) + f1(np.asarray(v) + pi)) / 2
xs = np.linspace(0.03, pi - 0.03, 41)
check("基本1(1) g(x+π) = −g(x)、h(x+π) = h(x)", np.allclose(g1(xs + pi), -g1(xs)) and np.allclose(h1(xs + pi), h1(xs)) and np.allclose(g1(-xs + pi), -g1(-xs)))
check("基本1(2) f(x+π) = x − π（0<x<π）、x + π（−π<x<0）", np.allclose(f1(xs + pi), xs - pi) and np.allclose(f1(-xs + pi), -xs + pi))
check("基本1(2) g = ±π/2、h = x ∓ π/2", np.allclose(g1(xs), pi / 2) and np.allclose(g1(-xs), -pi / 2) and np.allclose(h1(xs), xs - pi / 2) and np.allclose(h1(-xs), -xs + pi / 2))
X = np.linspace(-pi, pi, 400001)
Xm = (X[1:] + X[:-1]) / 2
bn = lambda F, n: float(np.mean(F(Xm) * np.sin(n * Xm)) * 2)
an = lambda F, n: float(np.mean(F(Xm) * np.cos(n * Xm)) * 2)
check("基本1 与えた級数の係数 b_n = 2(−1)^(n+1)/n", all(close(bn(f1, n), 2 * (-1) ** (n + 1) / n, 1e-6) for n in range(1, 8)))
check("基本1(3) g は奇数だけ 2/n、h は偶数だけ −2/n、cos の係数は0", all(close(bn(g1, n), 2 / n if n % 2 else 0, 1e-6) and close(bn(h1, n), 0 if n % 2 else -2 / n, 1e-6) and abs(an(g1, n)) < 1e-9 and abs(an(h1, n)) < 1e-9 for n in range(1, 9)))
s1 = altsum(lambda j: mp.mpf((-1) ** j) / (2 * j + 1))
check("基本1(3) s = 1 − 1/3 + 1/5 − … = π/4、g(π/2) = 2s = π/2", close(s1, pi / 4) and close(g1(pi / 2), 2 * s1))
check("基本1(3) h(π/4) = −π/4 = −s（sin 2mx の値は 1,0,−1,0,…）", close(h1(pi / 4), -s1) and [round(math.sin(2 * m * pi / 4)) for m in (1, 2, 3, 4)] == [1, 0, -1, 0])
check("基本1(3) sin x, sin 3x, sin 5x の x = π/2 での値は 1, −1, 1", [round(math.sin(n * pi / 2)) for n in (1, 3, 5)] == [1, -1, 1])
check("基本1 確かめ (π/2)(4/π) = 2、h(x) = f(2x − π)/2、級数の項の一致", close(pi / 2 * 4 / pi, 2) and np.allclose(h1(xs), f1(2 * xs - pi) / 2) and np.allclose(h1(-xs), f1(-2 * xs - pi) / 2)
      and all(close(0.5 * 2 * (-1) ** (n + 1) / n * math.sin(n * (2 * 0.7 - pi)), -math.sin(2 * n * 0.7) / n) for n in range(1, 6)))
check("基本1 誤り1 f(x+π) = x+π のままだと g = −π/2、h = x + π/2、和は x のまま", close((0.8 - (0.8 + pi)) / 2, -pi / 2) and close((0.8 + 0.8 + pi) / 2, 0.8 + pi / 2) and close(-pi / 2 + 0.8 + pi / 2, 0.8))
check("基本1 誤り2 先頭のマイナスを落とすと x = π/4 で +π/4", close(s1, pi / 4) and h1(pi / 4) < 0)


def squares(v, J):
    tot, z = 0, np.asarray(v, float)
    for j in range(J):
        tot = tot + g1(z) / 2**j
        z = 2 * z - pi
    return tot


check("基本1 もう一歩 四角い波を半分ずつ重ねると f（30回で一致）、高さの和は π", np.allclose(squares(np.array([0.7, 2.3, -1.1, -2.9]), 30), f1([0.7, 2.3, -1.1, -2.9]), atol=1e-6) and close(sum(pi / 2 / 2**j for j in range(60)), pi))

# ── 基本2　|sin x| ─────────────────────────────────────
F2 = lambda v: np.abs(np.sin(v))
check("基本2 与えた公式 sin x cos nx = ½[sin(n+1)x − sin(n−1)x]", all(close(math.sin(.9) * math.cos(n * .9), .5 * (math.sin((n + 1) * .9) - math.sin((n - 1) * .9))) for n in range(0, 6)))
check("基本2(1) b_n はすべて0、奇数の a_n は0", all(abs(bn(F2, n)) < 1e-9 for n in range(1, 9)) and all(abs(an(F2, n)) < 1e-8 for n in (1, 3, 5, 7)))
check("基本2(2) a_0/2 = 2/π、a_{2m} = −4/(π(4m²−1))", close(an(F2, 0) / 2, 2 / pi, 1e-6) and all(close(an(F2, 2 * m), -4 / (pi * (4 * m * m - 1)), 1e-5) for m in range(1, 6)))
check("基本2(2) ∫_0^π sin lx dx = 2/l（奇数の l、l = −1 でも）", all(close(integ(lambda v: mp.sin(l * v), 0, mp.pi), 2 / l) for l in (-1, 1, 3, 5)))
check("基本2(2) 分母 3, 15, 35", [4 * m * m - 1 for m in (1, 2, 3)] == [3, 15, 35])
m_ = sp.symbols("m", integer=True, positive=True)
M_ = sp.symbols("M", integer=True, positive=True)
check("基本2(3) Σ1/(4m²−1) = 1/2、部分和 ½(1 − 1/(2M+1))", close(mp.nsum(lambda q: 1 / (4 * q * q - 1), [1, mp.inf]), .5) and all(sum(R_(1, 4 * q * q - 1) for q in range(1, M + 1)) == R_(1, 2) * (1 - R_(1, 2 * M + 1)) for M in (1, 2, 7, 20)))
check("基本2(3) 部分分数", eq(1 / (4 * m_**2 - 1), R_(1, 2) * (1 / (2 * m_ - 1) - 1 / (2 * m_ + 1))))
check("基本2(4) n = 2 の振れ幅 4/(3π) は平均 2/π の 2/3 倍", close(abs(an(F2, 2)) / (an(F2, 0) / 2), 2 / 3, 1e-5) and eq(R_(4, 3) / sp.pi / (2 / sp.pi), R_(2, 3)))
check("基本2 確かめ 0.637 + 1.274 × 0.295 ≈ 1.01（π ≈ 3.14）", shown(2 / 3.14, "0.637") and shown(4 / 3.14, "1.274") and shown(R_(1, 3) - R_(1, 15) + R_(1, 35), "0.295") and shown(2 / 3.14 + 4 / 3.14 * (1 / 3 - 1 / 15 + 1 / 35), "1.01") and shown(2 / pi + 4 / pi * (1 / 3 - 1 / 15 + 1 / 35), "1.01"))
check("基本2 確かめ 山の面積は2、平均 2/π ≈ 0.64", close(integ(mp.sin, 0, mp.pi), 2) and shown(2 / sp.pi, "0.64"))
check("基本2 誤り1 4/π ≈ 1.27 > 1、x = 0 で和が1になる", shown(4 / sp.pi, "1.27") and close((4 / pi) / (4 / pi), 1))
check("基本2 誤り2 絶対値をはずすと a_n はすべて0", all(abs(an(np.sin, n)) < 1e-9 for n in range(0, 7)))
tt = np.arange(0, 1, 1 / 20000)
v50 = np.abs(np.sin(2 * pi * 50 * tt))
sp50 = np.abs(np.fft.rfft(v50)) / len(tt)
check("基本2 もう一歩 50 Hz を裏返すと平均 2/π 倍、成分は 100 Hz から（50 Hz は0）", close(sp50[0], 2 / pi, 1e-4) and sp50[50] < 1e-9 and sp50[100] > 0.1 and max(sp50[1:100]) < 1e-9)

# ── 基本3　輪の上でならす ───────────────────────────────
dft = lambda w: np.array([sum(w[n] * np.exp(-2j * pi * j * n / len(w)) for n in range(len(w))) for j in range(len(w))])
smooth = lambda w: (np.roll(w, 1) + 2 * np.asarray(w, float) + np.roll(w, -1)) / 4
rng = np.random.default_rng(10)
for N in (4, 7):
    w = rng.normal(size=N)
    th = 2 * pi * np.arange(N) / N
    check(f"基本3(1)(2) N = {N} の乱数の並びで、ずらすと e^(−iθ)、逆向きは e^(iθ)、ならすと cos²(θ/2) 倍", np.allclose(dft(np.roll(w, 1)), np.exp(-1j * th) * dft(w)) and np.allclose(dft(np.roll(w, -1)), np.exp(1j * th) * dft(w)) and np.allclose(dft(smooth(w)), np.cos(th / 2) ** 2 * dft(w)))
u0 = np.array([4., 0, 0, 0])
check("基本3(3) (4,0,0,0) → (2,1,0,1) → (3/2,1,1/2,1) → (5/4,1,3/4,1)（図1）", np.allclose(smooth(u0), [2, 1, 0, 1]) and np.allclose(smooth(smooth(u0)), [1.5, 1, .5, 1]) and np.allclose(smooth(smooth(smooth(u0))), [1.25, 1, .75, 1]))
check("基本3(3) U_j = 4、倍率 1, 1/2, 0, 1/2、2回後 (4,1,0,1)", np.allclose(dft(u0), 4) and np.allclose(np.cos(pi * np.arange(4) / 4) ** 2, [1, .5, 0, .5]) and np.allclose(dft(smooth(smooth(u0))), [4, 1, 0, 1]))
v = u0.copy()
hist = []
for _ in range(10):
    v = smooth(v)
    hist.append(v.copy())
check("基本3(4) u_n = 1 + 2^(1−M) cos(πn/2)（M = 1〜10）", all(np.allclose(hist[M - 1], 1 + 2.0 ** (1 - M) * np.cos(pi * np.arange(4) / 2)) for M in range(1, 11)))
check("基本3(4) M = 10 で 1 + 1/512 ≈ 1.002", close(hist[9][0], 1 + 1 / 512) and shown(1 + R_(1, 512), "1.002"))
check("基本3(4) (1,−1,1,−1) は1回で消え、(1,1,1,1) は変わらない", np.allclose(smooth(np.array([1., -1, 1, -1])), 0) and np.allclose(smooth(np.ones(4)), 1))
check("基本3(4) θ_j = π（倍率0）の成分は、N が偶数のときだけある", [any(2 * j == N for j in range(N)) for N in (3, 4, 5, 6)] == [False, True, False, True] and all(min(np.cos(pi * np.arange(N) / N) ** 2) > 1e-3 for N in (3, 5, 7)))
check("基本3 確かめ 和はいつも4", all(close(sum(w), 4) for w in hist))
check("基本3 誤り1 倍率 (1+e^(−iθ))/2 だと (2,2,0,0)", np.allclose(np.fft.ifft((1 + np.exp(-1j * pi * np.arange(4) / 2)) / 2 * dft(u0)), [2, 2, 0, 0]) and close((np.exp(-.7j) + 2 + np.exp(-.7j)) / 4, (1 + np.exp(-.7j)) / 2))
check("基本3 誤り2 1/N を忘れると (6,4,2,4)、和16", np.allclose(4 * hist[1], [6, 4, 2, 4]) and close(sum(4 * hist[1]), 16))
av3 = lambda w: (np.roll(w, 1) + w + np.roll(w, -1)) / 3
w = rng.normal(size=6)
check("基本3 もう一歩 1:1:1 の倍率 (1+2cosθ)/3、交互の形は −1/3 倍", np.allclose(dft(av3(w)), (1 + 2 * np.cos(2 * pi * np.arange(6) / 6)) / 3 * dft(w)) and np.allclose(av3(np.array([1., -1, 1, -1])), -np.array([1., -1, 1, -1]) / 3))

# ── 基本4　四角い波を2回積分 ─────────────────────────────
sg = lambda j: mp.mpf((-1) ** j)
q4 = lambda v: np.where(np.cos(v) > 0, pi / 4, -pi / 4)
check("基本4 q の係数：奇数の n で ±1/n、偶数は0、sin は0", all(close(an(q4, n), (0 if n % 2 == 0 else (-1) ** ((n - 1) // 2) / n), 1e-5) and abs(bn(q4, n)) < 1e-9 for n in range(0, 9)))
ns = np.arange(1, 40001, 2)
sgn = np.where((ns - 1) // 2 % 2 == 0, 1.0, -1.0)
Ts = lambda v: float(np.sum(sgn * np.sin(ns * v) / ns.astype(float) ** 2))
Ps = lambda v: float(np.sum(sgn * np.cos(ns * v) / ns.astype(float) ** 3))
Tf = lambda v: pi * v / 4 if v <= pi / 2 else pi * (pi - v) / 4
Pf = lambda v: pi / 8 * (pi**2 / 4 - v * v) if v <= pi / 2 else -pi / 8 * (pi**2 / 4 - (v - pi) ** 2)
grid4 = [-1.5, -.6, 0, .4, 1.3, 1.9, 2.7, 3.6, 4.5]
check("基本4(1) T の級数 = πx/4、π(π−x)/4", all(abs(Ts(v) - Tf(v)) < 5e-5 for v in grid4))
check("基本4(2)(3) P の級数 = (π/8)(π²/4 − x²)、右側は符号を変えてずらした形", all(abs(Ps(v) - Pf(v)) < 1e-7 for v in grid4))
x_ = sp.symbols("x", real=True)
check("基本4(1) つなぎ目 T(π/2) = π²/8、T(3π/2) = T(−π/2) = −π²/8、π²/8 − (π/4)(x − π/2) = π(π−x)/4", close(Tf(pi / 2), pi**2 / 8) and close(Tf(3 * pi / 2), -pi**2 / 8) and close(Tf(-pi / 2), -pi**2 / 8) and eq(sp.pi**2 / 8 - sp.pi / 4 * (x_ - sp.pi / 2), sp.pi * (sp.pi - x_) / 4))
check("基本4(2) K = π³/32、P(±π/2) = 0、P' = −T", eq(sp.pi / 8 * sp.pi**2 / 4, sp.pi**3 / 32) and close(Pf(pi / 2), 0) and all(close((Pf(v + 1e-5) - Pf(v - 1e-5)) / 2e-5, -Tf(v), 1e-5) for v in (-1., .3, 1.2, 2.2, 4.0)))
check("基本4(4) 1 − 1/3³ + 1/5³ − … = π³/32 ≈ 0.969（31.0/32 でも）、3項で 0.971、差 0.002", close(altsum(lambda j: sg(j) / (2 * j + 1) ** 3), pi**3 / 32) and shown(sp.pi**3 / 32, "0.969") and shown(R_(310, 320), "0.969") and shown(sp.pi**3, "31.0") and shown(1 - R_(1, 27) + R_(1, 125), "0.971") and shown(1 - R_(1, 27) + R_(1, 125) - sp.pi**3 / 32, "0.002"))
check("基本4 確かめ T(π/2) = Σ1/n²（奇数）= π²/8、P(π) = −P(0)", close(mp.nsum(lambda j: 1 / (2 * j + 1) ** 2, [0, mp.inf]), pi**2 / 8) and close(Ps(pi), -Ps(0)))
check("基本4 誤り1 K を忘れると P(0) = 0。正しくは1に近い", Ps(0) > 0.96)
check("基本4 誤り2 πx/4 を x = π で使うと π²/4、級数は0", close(pi * pi / 4, pi**2 / 4) and abs(Ts(pi)) < 1e-9)
check("基本4 もう一歩 1 − 1/3 + 1/5 ≈ 0.867、π/4 ≈ 0.785、差は1割（10.3%）、P では 0.2%", shown(R_(13, 15), "0.867") and shown(sp.pi / 4, "0.785") and shown((R_(13, 15) / (sp.pi / 4) - 1) * 100, "10.3") and shown(((1 - R_(1, 27) + R_(1, 125)) / (sp.pi**3 / 32) - 1) * 100, "0.2"))

# ── 基本5　逆変換で積分の値を知る ──────────────────────────
Si = lambda z: float(mp.si(z))
sinc_int = lambda l, K=1e6: 0.0 if l == 0 else 2 * math.copysign(1, l) * Si(K * abs(l))   # ∫_{−K}^{K} sin(lk)/k dk
check("基本5(1) ∫ sin u/u du = π", close(sinc_int(1), pi, 1e-5))
a5 = 1.3


def I5(xx, K=400.0):
    kk = np.linspace(0, K, 4000001)[1:]
    dk = kk[1] - kk[0]
    y = np.sin(a5 * kk) * np.cos(xx * kk) / kk
    return 2 * dk * (a5 / 2 + y.sum() - y[-1] / 2)


check("基本5(2) I(x) を台形の和で直接：π（x = 0.5）、π/2（x = a）、0（x = 2.4）", abs(I5(.5) - pi) < .01 and abs(I5(a5) - pi / 2) < .01 and abs(I5(2.4)) < .01)
check("基本5 確かめ（積を和に直す）(π+π)/2, (π+0)/2, (π−π)/2", all(close((sinc_int(a5 + v) + sinc_int(a5 - v)) / 2, r, 1e-5) for v, r in ((.5, pi), (a5, pi / 2), (2.4, 0))))
J5 = lambda aa, xx: float(mp.quadosc(lambda q: mp.cos(xx * q) / (aa**2 + q * q), [0, mp.inf], omega=xx))
check("基本5(3) J(x) = π e^(−a|x|)/(2a)", all(close(J5(aa, xx), pi * math.exp(-aa * xx) / 2 / aa) for aa, xx in ((1, 1), (2, 1.5), (.7, 3))))
check("基本5 確かめ J(0) = π/(2a)", close(mp.quad(lambda q: 1 / (a5**2 + q * q), [0, 1, mp.inf]), pi / 2 / a5))
hump = lambda xx, lo, hi: float(mp.quad(lambda q: mp.cos(xx * q) / (1 + q * q), [lo / xx, hi / xx]))
check("基本5 図2 x = 1/a では、はじめの山の面積が次の谷の3倍以上。x = 8/a では、全体が x = 0 の値の 0.1% 以下", hump(1, 0, pi / 2) > 3 * abs(hump(1, pi / 2, 3 * pi / 2)) and math.exp(-8) < 1e-3)
check("基本5 もう一歩 高さ1、底辺 2π の三角形の面積は π", close(.5 * 2 * pi * 1, pi) and abs(math.sin(pi) / pi) < 1e-15)

# ── 基本6　2つ並んだ山 ─────────────────────────────────
ft_pair = lambda q, w0, d0, sgL=1: integ(lambda v: mp.e ** (-1j * q * v), (d0 - w0) / 2, (d0 + w0) / 2) + sgL * integ(lambda v: mp.e ** (-1j * q * v), -(d0 + w0) / 2, -(d0 - w0) / 2)
form6 = lambda q, w0, d0: 4 * math.sin(q * w0 / 2) / q * math.cos(q * d0 / 2)
check("基本6(1) 定義の積分と一致（3組の w, d, k）", all(close(ft_pair(q, w0, d0), form6(q, w0, d0)) for q, w0, d0 in ((.7, 1, 3), (2.9, .5, 3), (4.1, 1.2, 2))))
check("基本6(1) k → 0 で 2w", close(form6(1e-6, 1.7, 4), 3.4))
kws = np.linspace(1e-3, 2 * pi - 1e-9, 2000001)
y6 = 4 * np.sin(kws / 2) / kws * np.cos(1.5 * kws)
zz = kws[1:][y6[1:] * y6[:-1] < 0]
check("基本6(2) d = 3w の0は kw = π/3, π, 5π/3, 2π だけ", len(zz) == 3 and np.allclose(zz, [pi / 3, pi, 5 * pi / 3], atol=1e-5) and abs(form6(2 * pi, 1, 3)) < 1e-12)
check("基本6(2) kw = 2π/3 で −3√3/π ≈ −1.65、4π/3 で ≈ 0.83", close(form6(2 * pi / 3, 1, 3), -3 * math.sqrt(3) / pi) and shown(3 * sp.sqrt(3) / sp.pi, "1.65") and shown(3 * sp.sqrt(3) / (2 * sp.pi), "0.83") and close(form6(4 * pi / 3, 1, 3), 3 * math.sqrt(3) / 2 / pi))
check("基本6(3) d を2倍：0の間隔 2π/d が半分、ふくらみは同じ。w を半分：最初の0が 4π/w に、高さが w に、縞の0は同じ", close(form6(1e-6, .5, 3), 1) and all(abs(form6(z, .5, 3)) < 1e-12 and abs(form6(z, 1, 3)) < 1e-12 for z in (pi / 3, pi, 5 * pi / 3)) and all(abs(form6(z, 1, 6)) < 1e-12 for z in (pi / 6, pi / 2, 5 * pi / 6)) and abs(math.sin(4 * pi * .5 / 2)) < 1e-12)
check("基本6(4) 左を裏返すと −4i sin(kw/2) sin(kd/2)/k、k → 0 で0", all(close(ft_pair(q, 1, 3, -1), -4j * math.sin(q / 2) * math.sin(1.5 * q) / q) for q in (.4, 1.9, 5.)) and abs(ft_pair(1e-7, 1, 3, -1)) < 1e-6)
check("基本6 確かめ d = w で 2 sin(kw)/k", all(close(form6(q, 1, 1), 2 * math.sin(q) / q) for q in (.3, 1.3, 4.)))
check("基本6 誤り1 kw = π で山1つの2倍は 4w/π、正しくは0", close(4 * math.sin(pi / 2) / pi, 4 / pi) and abs(form6(pi, 1, 3)) < 1e-12)
check("基本6 誤り2 最初の0は k = π/d", abs(form6(pi / 5, 1, 5)) < 1e-12 and form6(pi / 5 * .99, 1, 5) > 0)

# ── 基本7　幅の積 ──────────────────────────────────────
def width(F, hi):
    """高さがまん中の半分以上である区間（偶関数）の長さを二分法で"""
    lo, up = 1e-12, hi
    for _ in range(200):
        md = (lo + up) / 2
        lo, up = (md, up) if F(md) >= F(1e-9) / 2 else (lo, md)
    return 2 * lo


for sgm in (.6, 2.2):
    wa = width(lambda v: math.exp(-v * v / 2 / sgm**2), 20) * width(lambda q: sgm * math.sqrt(2 * pi) * math.exp(-(sgm * q) ** 2 / 2), 20)
    wb = width(lambda v: math.exp(-sgm * v), 20) * width(lambda q: 2 * sgm / (sgm**2 + q * q), 40)
    wc = 2 * sgm * width(lambda q: 2 * math.sin(q * sgm) / q, 3 / sgm)
    check(f"基本7(1)(2) σ = a = {sgm} で 8 ln2 ≈ 5.5、4 ln2 ≈ 2.8、約 7.6", close(wa, 8 * math.log(2)) and close(wb, 4 * math.log(2)) and shown(wa, "5.5") and shown(wb, "2.8") and shown(wc, "7.6"))
check("基本7 変換の表（積分で）", close(2 * mp.quad(lambda v: mp.e ** (-v * v / 2 / .49) * mp.cos(1.1 * v), [0, 3, 9]), .7 * math.sqrt(2 * pi) * math.exp(-.49 * 1.21 / 2)) and close(2 * mp.quad(lambda v: mp.e ** (-.7 * v) * mp.cos(1.1 * v), [0, 10, 60]), 1.4 / (.49 + 1.21)) and close(2 * mp.quad(lambda v: mp.cos(1.1 * v), [0, .7]), 2 * math.sin(.77) / 1.1))
a_7 = sp.symbols("a", positive=True)
u7 = mp.findroot(lambda q: mp.sin(q) - q / 2, 1.9)
ug = np.linspace(1.9, 60, 200001)
check("基本7 ln 2 ≈ 0.693、sin u = u/2 の解 ≈ 1.90、その先では sin u < u/2、4 × 1.90 ≈ 7.6", shown(sp.log(2), "0.693") and shown(float(u7), "1.90") and np.all(np.sin(ug) < ug / 2) and shown(R_(76, 10), "7.6"))
check("基本7(3) B は 1/26 ≈ 0.038（約4%）、A は 2^(−25) ≈ 3×10^(−8)", close((2 / 26) / 2, 1 / 26) and shown(R_(1, 26), "0.038") and shown(R_(100, 26), "4") and shown(2.0**-25 * 1e8, "3") and shown(1 / 3.2e7 * 1e8, "3") and 32 * 1000**2 == 3.2e7)
check("基本7(2) W_x = 1.0 mm で W_k = 5.5, 2.8, 7.6 /mm。W_k を B にそろえる W_x は A 2.0 mm、C 2.7 mm（7.6/2.8 でも）", shown(8 * sp.log(2), "5.5") and shown(4 * sp.log(2), "2.8") and shown(4 * float(u7), "7.6") and eq(8 * sp.log(2) / (4 * sp.log(2)), 2) and shown(float(u7) / math.log(2), "2.7") and shown(R_(76, 28), "2.7"))
check("基本7 確かめ 1 × (2√(2 ln 2))² = 8 ln 2", eq((2 * sp.sqrt(2 * sp.log(2))) ** 2, 8 * sp.log(2)))
check("基本7 誤り1 7.6 は 2.8 の3倍近い（2.7倍）。誤り2 片側だけだと B は 2 ln2 ≈ 1.4", shown(4 * float(u7) / (4 * math.log(2)), "2.7") and shown(2 * sp.log(2), "1.4") and close(math.log(2) / 1.3 * 2.6, 2 * math.log(2)))
check("基本7 もう一歩 |k| > 5a の面積は 1 − (2/π)arctan 5 ≈ 0.13", close(2 * mp.quad(lambda q: 2 / (1 + q * q), [5, 50, mp.inf]) / (2 * mp.quad(lambda q: 2 / (1 + q * q), [0, 1, mp.inf])), 1 - 2 / pi * math.atan(5)) and shown(1 - 2 / pi * math.atan(5), "0.13"))
check("基本7(3) W_x をそろえると、A の半分になる k は B の2倍。A の5倍は B の10倍で、B の比は 1/101 ≈ 1%", eq(8 * sp.log(2) / (4 * sp.log(2)), 2) and eq((2 * a_7 / (a_7**2 + (10 * a_7) ** 2)) / (2 / a_7), R_(1, 101)) and shown(R_(100, 101), "1"))
check("基本7(3) k が大きいとき B は 2a/k² に近づく", close((2 * 1.3 / (1.69 + 1e8)) / (2 * 1.3 / 1e8), 1))

# ── 基本8　折れ線を2回微分 ────────────────────────────────
a8 = 1.3
phi = lambda v: mp.e ** (-(v - mp.mpf(".3")) ** 2)
phi2 = lambda v: ((2 * (v - mp.mpf(".3"))) ** 2 - 2) * phi(v)
f8 = lambda v: mp.e ** (-a8 * abs(v))
check("基本8(1) f'' = a²f − 2aδ（なめらかな関数をかけて積分）", close(integ(lambda v: f8(v) * phi2(v), -12, 0, 12), a8**2 * integ(lambda v: f8(v) * phi(v), -12, 0, 12) - 2 * a8 * phi(0)))
check("基本8(2) f̃ = 2a/(a²+k²)", all(close(2 * mp.quad(lambda v: mp.e ** (-a8 * v) * mp.cos(q * v), [0, 5, 40]), 2 * a8 / (a8**2 + q * q)) for q in (0, .8, 2.5)))
b8, c8 = .8, 2.0
trap8 = lambda v: 1 if abs(v) <= b8 else (0 if abs(v) >= c8 else (c8 - abs(v)) / (c8 - b8))
P8 = lambda q, b, c: 2 * (math.cos(q * b) - math.cos(q * c)) / ((c - b) * q * q)
check("基本8(3) p̃ = 2(cos kb − cos kc)/((c−b)k²)（積分と一致）", all(close(2 * mp.quad(lambda v: trap8(v) * mp.cos(q * v), [0, b8, c8]), P8(q, b8, c8)) for q in (.5, 1.7, 3.1)))
check("基本8(3) p'' = 4つのデルタ関数（なめらかな関数をかけて積分）", close(integ(lambda v: trap8(v) * phi2(v), -c8, -b8, b8, c8), (phi(-c8) - phi(-b8) - phi(b8) + phi(c8)) / (c8 - b8)))
kk, bb, cc = sp.symbols("k b c", positive=True)
T8 = 2 * (sp.cos(kk * bb) - sp.cos(kk * cc)) / ((cc - bb) * kk**2)
check("基本8 確かめ k → 0 で b + c、b → 0 で三角形、c → b で四角い山", eq(sp.limit(T8, kk, 0), bb + cc) and eq(T8.subs(bb, 0), 2 * (1 - sp.cos(kk * cc)) / (cc * kk**2)) and eq(sp.limit(T8, cc, bb), 2 * sp.sin(kk * bb) / kk))
check("基本8 確かめ 三角形の山・四角い山の変換（積分で）、面積 b + c と 2/a", close(2 * mp.quad(lambda v: (1 - v / 2) * mp.cos(1.7 * v), [0, 2]), 2 * (1 - math.cos(3.4)) / (2 * 1.7**2)) and close(2 * mp.quad(lambda v: trap8(v), [0, b8, c8]), b8 + c8) and close(2 * mp.quad(lambda v: mp.e ** (-a8 * v), [0, 40]), 2 / a8))
check("基本8 誤り 飛びの符号が逆なら −2a/(a²+k²)、k = 0 で負。4つの面積の和は0、1つ違えば0でない", -2 * a8 / a8**2 < 0 and 1 - 1 - 1 + 1 == 0 and all(sum(s * (-1 if i == j else 1) for i, s in enumerate((1, -1, -1, 1))) != 0 for j in range(4)))
xj = [-1.5, -.2, .9, 2.0]
hj = [0, 1.4, .5, 0]
pl = lambda v: np.interp(v, xj, hj)
sl = [0] + [(hj[i + 1] - hj[i]) / (xj[i + 1] - xj[i]) for i in range(3)] + [0]
check("基本8 もう一歩 でたらめな折れ線でも −(1/k²)Σ(傾きの変化)e^(−ikx_j)", close(integ(lambda v: float(pl(float(v))) * mp.e ** (-1j * 1.6 * v), *xj), -sum((sl[i + 1] - sl[i]) * np.exp(-1.6j * xj[i]) for i in range(4)) / 1.6**2))

# ── 基本9　段差の像 ────────────────────────────────────
w9 = 1.4
h9 = lambda v: max(0.0, (w9 - abs(float(v))) / w9**2)
S9 = lambda v: 0 if v <= -w9 else ((v + w9) ** 2 / (2 * w9**2) if v <= 0 else (1 - (w9 - v) ** 2 / (2 * w9**2) if v < w9 else 1))
vv = np.linspace(-6, 6, 240001)
dv = vv[1] - vv[0]
conv = lambda F, x0: float(np.sum(F(vv) * np.maximum(0, (w9 - np.abs(x0 - vv)) / w9**2)) * dv)
step = lambda v: (v > 0) * 1.0 + (v == 0) * .5
check("基本9(1)(2) θ * h を直接計算すると、測った S になる", all(abs(conv(step, x0) - S9(x0)) < 1e-4 for x0 in (-2, -1.1, -.4, 0, .3, .9, 1.7)))
check("基本9(2) S の傾きは (w − |x|)/w²、面積1、S(0) = 1/2", all(close((S9(v + 1e-6) - S9(v - 1e-6)) / 2e-6, h9(v), 1e-5) for v in (-1.1, -.4, .3, .9)) and close(.5 * 2 * w9 / w9, 1) and close(sum(h9(v) for v in vv) * dv, 1, 1e-6) and close(S9(0), .5))
band = lambda L: (lambda v: (np.abs(v) < L / 2) * 1.0)
check("基本9(3) 幅 w の帯の像は S(x+w/2) − S(x−w/2)、まん中 3/4（7/8 − 1/8）", all(abs(conv(band(w9), x0) - (S9(x0 + w9 / 2) - S9(x0 - w9 / 2))) < 1e-3 for x0 in (-1.3, -.5, 0, .8)) and close(S9(w9 / 2), 7 / 8) and close(S9(-w9 / 2), 1 / 8) and abs(conv(band(w9), 0) - .75) < 1e-3)
check("基本9(4) まん中が1に届くのは幅 2w 以上", conv(band(1.9 * w9), 0) < .999 and abs(conv(band(2.0 * w9), 0) - 1) < 1e-3 and abs(conv(band(2.6 * w9), 0) - 1) < 1e-3)
check("基本9 確かめ 細い帯では ℓ/w、三角形を2つ除くと 1 − 2/8", close((S9(.005) - S9(-.005)) / (.01 / w9), 1, 5e-3) and eq(1 - 2 * R_(1, 2) * R_(1, 2) * R_(1, 2), R_(3, 4)))
t_, m9, b9, F9 = sp.symbols("t m b F", positive=True)
check("基本9 もう一歩 (F₀/b)(1 − e^(−t/τ)) を F₀ で割って微分すると (1/m)e^(−t/τ)", eq(sp.diff((1 - sp.exp(-t_ * b9 / m9)) / b9, t_), sp.exp(-t_ * b9 / m9) / m9))

# ── 基本10　遅れて重なる音 ───────────────────────────────
T10 = 1.7 / 340
ts = np.arange(-.02, .06, 1e-6)
clap = lambda s: np.where((s > 0) & (s < .004), np.sin(2 * pi * 700 * s) * np.exp(-s / .001), 0.0)   # 4 ms で終わる音
r10 = .5
P10 = lambda fq, y: np.sum(y * np.exp(2j * pi * fq * ts)) * 1e-6
yp, yq = clap(ts), clap(ts) + r10 * clap(ts - T10)
check("基本10(1) 作った音で、スペクトルの比が 1 + r² + 2r cos ωT", all(close(abs(P10(fq, yq) / P10(fq, yp)) ** 2, 1 + r10**2 + 2 * r10 * math.cos(2 * pi * fq * T10), 1e-4) for fq in (0, 50, 100, 130, 200, 430)))
check("基本10(2) T = 5.0 ms、1/T = 200 Hz", close(T10, 5e-3) and close(1 / T10, 200))
fr = np.arange(0, 501)
mul = 1 + r10**2 + 2 * r10 * np.cos(2 * pi * fr * T10)
check("基本10(2) 最大 0, 200, 400 Hz（9/4）、最小 100, 300, 500 Hz（1/4）、比は9", list(fr[mul > 2.25 - 1e-9]) == [0, 200, 400] and list(fr[mul < .25 + 1e-9]) == [100, 300, 500] and close(mul.max() / mul.min(), 9))
check("基本10(3) ∫q² = (1 + r²)∫p²（4 ms で終わる音、5 ms の遅れ）", close(np.sum(yq**2) / np.sum(yp**2), 1.25, 1e-6) and np.max(np.abs(clap(ts) * clap(ts - T10))) == 0)
ylong = np.where((ts > 0) & (ts < .02), np.sin(2 * pi * 200 * ts), 0) + r10 * np.where((ts - T10 > 0) & (ts - T10 < .02), np.sin(2 * pi * 200 * (ts - T10)), 0)
check("基本10(3) T より長い音では (1 + r²) 倍にならない（条件が要ること）", abs(np.sum(ylong**2) / np.sum(np.where((ts > 0) & (ts < .02), np.sin(2 * pi * 200 * ts), 0) ** 2) - 1.25) > .3)
check("基本10 確かめ r → 1 で最大4・最小0、100 Hz の周期 10 ms、振れ幅 1/2、2乗 1/4", 2 + 2 == 4 and 2 - 2 == 0 and close(1 / 100, .010) and close(T10 / .010, .5) and close((1 - r10) ** 2, .25))
check("基本10 誤り2 π/T ≈ 628 rad/s = 100 Hz、628 Hz では周期の約3.1倍", shown(pi / T10, "628") and close(pi / T10 / 2 / pi, 100) and shown(628 * T10, "3.1"))
check("基本10 誤り3 e^(−iωT) でも大きさの2乗は同じ", close(abs(1 + r10 * np.exp(-1.1j)) ** 2, abs(1 + r10 * np.exp(1.1j)) ** 2))
check("基本10 もう一歩 17 m で 50 ms、20 Hz ごと", close(17 / 340, .050) and close(340 / 17, 20))

# ── 基本11　2回たたいて止める ─────────────────────────────
m11, k11, J11 = .20, 80., .040
w11 = math.sqrt(k11 / m11)


def kicked(kicks, t1, dt=1e-5):
    """力積のたびに速度を変え、あいだは速度ベルレ法で追う。最後のあとの振れ幅と、最後の力積の直前の x・p を返す"""
    xq, vq, tq = 0.0, 0.0, 0.0
    before = None
    kicks = sorted(kicks)
    for i, (tk, Jk) in enumerate(kicks):
        n = int(round((tk - tq) / dt))
        h = (tk - tq) / n if n else 0
        for _ in range(n):
            vq -= k11 / m11 * xq * h / 2
            xq += vq * h
            vq -= k11 / m11 * xq * h / 2
        tq = tk
        before = (xq, m11 * vq)
        vq += Jk / m11
    best = 0
    for _ in range(int((t1 - tq) / dt)):
        vq -= k11 / m11 * xq * dt / 2
        xq += vq * dt
        vq -= k11 / m11 * xq * dt / 2
        best = max(best, abs(xq))
    return best, before


check("基本11(1) ω₀ = 20 rad/s、振れ幅 1.0 cm（運動を刻んで）", close(w11, 20) and close(J11 / m11 / w11, .010) and close(kicked([(0, J11)], .5)[0], .010, 1e-6))
A11 = lambda T: 2 * J11 / (m11 * w11) * abs(math.cos(w11 * T / 2))
check("基本11(2) 振れ幅 (2J/mω₀)|cos(ω₀T/2)|（T = 0.05、0.11、0.23 s）", all(abs(kicked([(0, J11), (T, J11)], T + .5)[0] - A11(T)) < 1e-6 for T in (.05, .11, .23)))
check("基本11(2) 与えた公式 sin α + sin β", close(math.sin(.7) + math.sin(2.1), 2 * math.sin(1.4) * math.cos(.7)))
amp, bef = kicked([(0, J11), (pi / w11, J11)], 1.0)
check("基本11(3)(4) 半周期後にたたくと止まる。直前は x = 0、運動量 −J", amp < 1e-6 and abs(bef[0]) < 1e-6 and close(bef[1], -J11, 1e-6))
check("基本11(3) T = 0.157 → 0.16 s、0.314 → 0.31 s、2.0 cm", shown(R_(314, 2000), "0.157") and shown(pi / 20, "0.16") and shown(R_(628, 2000), "0.314") and shown(pi / 10, "0.31") and close(kicked([(0, J11), (pi / 10, J11)], 1.0)[0], .020, 1e-6))
Tg = np.linspace(1e-3, .32, 6000)
check("基本11(3) それより短い T では止まらず、2倍にもならない", min(A11(T) for T in Tg if T < pi / 20 - 1e-3) > 1e-5 and max(A11(T) for T in Tg if T < pi / 10 - 1e-3) < .020 - 1e-7)
ampL, befL = kicked([(0, J11), (pi / 10, -J11)], 1.0)
AL = lambda T: 2 * J11 / (m11 * w11) * abs(math.sin(w11 * T / 2))
check("基本11(4) 左向きなら1周期後（0.31 s）に止まる。直前の運動量 +J。それより早くは止まらない", ampL < 1e-6 and close(befL[1], J11, 1e-6) and min(AL(T) for T in Tg if T < pi / 10 - 1e-3) > 1e-5)
check("基本11 確かめ T → 0 で 2J/(mω₀)、エネルギー 0.0040 J どうし", close(A11(1e-9), 2 * J11 / m11 / w11) and close(J11**2 / 2 / m11, .0040) and close(.5 * k11 * .010**2, .0040))
check("基本11 誤り1 いちばん右でたたくと √2 倍の約 1.4 cm", close(kicked([(0, J11), (pi / 40, J11)], 1.0)[0], .010 * math.sqrt(2), 1e-5) and shown(math.sqrt(2), "1.4"))
check("基本11 誤り2 ω₀T が 2π/3〜4π/3 のあいだだけ1回のときより小さい", all((2 * abs(math.cos(p / 2)) < 1) == (2 * pi / 3 < p < 4 * pi / 3) for p in np.linspace(.01, 2 * pi - .01, 997)))
check("基本11 もう一歩 n 等分の間隔で n 回たたくと止まる（n = 2〜6）、1/3 周期 ≈ 0.10 s", all(kicked([(i * pi / 10 / n, J11) for i in range(n)], 1.0)[0] < 2e-6 for n in range(2, 7)) and shown(pi / 30, "0.10"))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
