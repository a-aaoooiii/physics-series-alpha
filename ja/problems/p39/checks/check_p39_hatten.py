#!/usr/bin/env python3
"""問題集 第39巻「量子力学Ⅱ」発展1〜5・総合1 の検算（丙）。
答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」「ヒント」の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（シュレディンガー方程式を左から追う計算、つなぎの条件の連立方程式、差分の固有値問題、数値積分、乱数の抜き取り）で。
使い方: python3 -B ja/problems/p39/checks/check_p39_hatten.py   （各行が OK なら合格）"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import brentq, minimize_scalar

ok_all = True
rng = np.random.default_rng(20261226)
pi, sqrt, exp, log = math.pi, math.sqrt, math.exp, math.log
C = 0.0381  # ℏ²/(2m)（電子、eV·nm²）
hb, eV = 1.055e-34, 1.60e-19


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(u, v, rel=1e-6, abs_=0.0):
    return abs(u - v) <= max(abs_, rel * abs(v))


def rd(value, shown):
    """丸める前の値 value を、原稿に書いた shown（"4.2e-13" のような文字列）と同じけたで四捨五入して一致するか。"""
    s = Decimal(shown)
    q = Decimal(1).scaleb(s.as_tuple().exponent)
    return Decimal(repr(float(value))).quantize(q, rounding=ROUND_HALF_UP) == s


def zero(e):
    return sp.simplify(e) == 0


# ══ 発展1　どんなに浅い井戸にも、束縛状態が1つ（ℏ²/2m = 1 の単位では φ'' = (V − E)φ、2m/ℏ² = 1、m/ℏ² = 1/2） ══
def left_solution(V, E, lo, hi):
    """左の遠くで0に近づく解（E = 0 なら左で一定）を、井戸の左の端 lo から hi まで追う。"""
    q = sqrt(max(-E, 0.0))
    return solve_ivp(lambda s, y: [y[1], (V(s) - E) * y[0]], (lo, hi), [1.0, q], rtol=1e-10, atol=1e-13, max_step=0.05, dense_output=True)


def nodes_left(V, E, b, V_R=0.0):
    """E < V_R の、左から追った解の節の数（井戸の中の符号の変わり目と、右の遠くまでの1つ）。"""
    s = left_solution(V, E, -b, b)
    f = s.sol(np.linspace(-b, b, 4001))[0]
    n = int(np.sum(f[1:] * f[:-1] < 0))
    fb, db = s.y[0][-1], s.y[1][-1]
    q = sqrt(V_R - E)
    # 右：A e^{qx} + B e^{-qx}。A と φ(b) の符号が違えば、右でもう1回0を横切る
    return n + (1 if (db + q * fb) * fb < 0 else 0)


def lowest_kappa(V, b, V_R=0.0):
    """いちばん低い束縛状態の左の減り方の定数（なければ None）。"""
    def g(q):
        s = left_solution(V, -q * q, -b, b)
        return s.y[1][-1] + sqrt(q * q + V_R) * s.y[0][-1]
    grid = np.concatenate([[1e-7], np.linspace(1e-3, 3, 120)])
    vals = [g(q) for q in grid]
    r = None
    for i in range(len(grid) - 1):
        if vals[i] * vals[i + 1] < 0:
            r = brentq(g, grid[i], grid[i + 1], xtol=1e-13)
    return r


good, counts = True, []
for _ in range(12):  # でたらめな形の浅い井戸（左右対称でない段々）
    h = rng.uniform(0, 1, 5) * rng.choice([0.02, 0.2, 1.0])
    h[rng.integers(0, 5)] = 0.0
    V = lambda s, h=h: -float(h[min(4, max(0, int((s + 1) / 0.4)))])
    s = left_solution(V, 0.0, -1.0, 1.0)
    fb, db = s.y[0][-1], s.y[1][-1]
    good &= fb > 0 and db < 0 and np.all(np.diff(s.sol(np.linspace(-1, 1, 200))[1]) <= 1e-9)
    counts.append(nodes_left(V, -1e-12, 1.0))
check("発展1(1) 形のでたらめな浅い井戸12個：E = 0 の解の傾きは減り続け、井戸の右で負（右の直線がかならず0を横切る）", good)
check("発展1(1) E を0よりわずかに下げても節が残り、束縛状態が見つかる（12個とも節が1つ以上）", min(counts) >= 1)
deep = lambda s: -30.0 * (1 - s * s) * (1 + 0.8 * s) if abs(s) < 1 else 0.0
xg = np.linspace(-9, 9, 9001)
ev = eigh_tridiagonal(2 / (xg[1] - xg[0])**2 + np.array([deep(t) for t in xg]), -np.ones(9000) / (xg[1] - xg[0])**2, select="v", select_range=(-60, 0))[0]
check(f"発展1 与えた事実：節の数は、E より低い束縛状態の数と同じ（深い非対称の井戸。準位 {len(ev)} 個）",
      len(ev) >= 2 and all(nodes_left(deep, E, 1.0) == int(np.sum(ev < E)) for E in [ev[0] - 3] + [(a + b) / 2 for a, b in zip(ev, list(ev[1:]) + [0.0])]))
asym = lambda s: (1 - s * s) * (1 + 0.8 * s) if abs(s) < 1 else 0.0
S = quad(asym, -1, 1)[0]
ratio = [lowest_kappa(lambda s, e=e: -e * asym(s), 1.0) / (e * S / 2) for e in (0.1, 0.02, 0.004)]
check("発展1(2) κ ÷ (m/ℏ²)∫|V|dx は、井戸を浅くすると1に近づく（非対称の井戸で " + "、".join(f"{r:.4f}" for r in ratio) + "）", abs(ratio[2] - 1) < 0.005 and abs(ratio[0] - 1) > abs(ratio[1] - 1) > abs(ratio[2] - 1))


def square(V0, L):
    """深さ V0、幅 L の四角い井戸のいちばん低い準位（外を0として、負の値。eV）。"""
    a = L / 2
    R = sqrt(V0 / C) * a
    x = brentq(lambda z: z * math.tan(z) - sqrt(R * R - z * z), 1e-9, min(R, pi / 2 - 1e-9), xtol=1e-14)
    return -C * (x * math.tan(x) / a)**2


k_ = 0.050 * 0.40 / (2 * C)
check("発展1 確かめ：深さ 0.050 eV、幅 0.40 nm で ∫|V|dx = 0.020、κ ≈ 0.26 /nm、κb ≈ 0.05、E ≈ −2.6×10⁻³、数値で解くと −2.5×10⁻³ eV",
      near(0.050 * 0.40, 0.020) and rd(k_, "0.26") and rd(k_ * 0.20, "0.05") and rd(-C * k_**2, "-2.6e-3") and rd(square(0.050, 0.40), "-2.5e-3"))
check("発展1 誤り：0.10 eV では −9.2×10⁻³ eV。0.050 eV にすると約4分の1", rd(square(0.10, 0.40), "-9.2e-3") and rd(square(0.10, 0.40) / square(0.050, 0.40), "4"))
al, m, h_, V1, ka = sp.symbols("alpha m hbar V1 kappa", positive=True)
k0 = m * al / h_**2
check("発展1(2) デルタ関数の井戸（∫V dx = −α）で E = −mα²/2ℏ²、四角い井戸で κ = 2maV₀/ℏ²（tan ka ≈ ka の展開と一致）",
      zero(-m / (2 * h_**2) * (-al)**2 + m * al**2 / (2 * h_**2)) and near(brentq(lambda y: sqrt(1e-6 - y * y) * math.tan(sqrt(1e-6 - y * y)) - y, 1e-9, 9e-4), 1e-6, 1e-5))
k1 = k0 * (1 - h_**2 * V1 / (2 * m * al**2))
k2 = 2 * k0 - k1
check("発展1(3) κ₁ + κ₂ = 2κ₀、κ₂² − κ₁² = 2mV₁/ℏ² を満たす", zero(k2**2 - k1**2 - 2 * m * V1 / h_**2))
check("発展1(3) E = −(mα²/2ℏ²)(1 − ℏ²V₁/2mα²)² = −E_α(1 − V₁/4E_α)²、V₁ = 2mα²/ℏ² で κ₁ = 0",
      zero(-h_**2 * k1**2 / (2 * m) + m * al**2 / (2 * h_**2) * (1 - V1 / (4 * m * al**2 / (2 * h_**2)))**2) and zero(k1.subs(V1, 2 * m * al**2 / h_**2)))


def step_delta(V1_, w=0.002):
    """段のふもとの、細い四角い井戸（面積2、κ₀ = 1、E_α = 1）の束縛状態のエネルギー。なければ None。"""
    def g(q):
        kin = sqrt(2 / w - q * q)
        y0, y1 = math.cos(kin * w) + q / kin * math.sin(kin * w), -kin * math.sin(kin * w) + q * math.cos(kin * w)
        return y1 + sqrt(q * q + V1_) * y0
    return None if g(1e-9) >= 0 else -brentq(g, 1e-9, 3)**2


check("発展1(3) 細い井戸で数値的に：V₁ = 1、2、3（E_α 単位）で −0.5625、−0.25、−0.0625。V₁ = 4.2、6 では束縛状態なし",
      all(abs(step_delta(v) + (1 - v / 4)**2) < 0.01 for v in (1, 2, 3)) and step_delta(4.2) is None and step_delta(6) is None)
check("発展1 誤り：V₁ = 6E_α を E の式に入れると −E_α/4 という、もっともらしい負の値が出る", near(-(1 - 6 / 4)**2, -0.25))
check("発展1 誤り：片側だけの傾きの変化なら κ が2倍、E が4倍（デルタ関数で −2mα²/ℏ²）", zero(-h_**2 * (2 * k0)**2 / (2 * m) + 2 * m * al**2 / h_**2))
check("発展1 別の確かめ：cosh qx − (2κ₀/q) sinh qx が0を横切るのは 2κ₀ > q のときだけ（q < 2 と q > 2）",
      math.cosh(1.9 * 9) - 2 / 1.9 * math.sinh(1.9 * 9) < 0 and min(math.cosh(2.1 * t) - 2 / 2.1 * math.sinh(2.1 * t) for t in np.linspace(0, 9, 500)) > 0)
f1 = left_solution(lambda s: -0.3 * asym(s), 0.0, -1.0, 1.0)
fb, sb = f1.y[0][-1], -f1.y[1][-1]
check(f"発展1 図1：青の直線は x = {1 + fb / sb:.2f}b で0を横切り、右が √(2mV₁)/ℏ = 0.8 のときは横切らない", 2 < 1 + fb / sb < 3.4 and sb / fb < 0.8)

# ══ 発展2　1個の電子が、2つの引力の中心を結びつける（κ₀ = 1、E_α = 1、α = 2 の単位） ══


def bound2(s):
    """2つのデルタ関数の束縛状態の κ/κ₀ を、つなぎの条件の関数の零点としてすべて探す（方程式を使わない）。"""
    def g(y):  # 左で e^{yx}、中を通って右へ。右で減る解なら 0
        f, d = 1.0, y - 2.0
        f, d = f * math.cosh(y * s) + d * math.sinh(y * s) / y, f * y * math.sinh(y * s) + d * math.cosh(y * s)
        return (d - 2 * f) + y * f
    ys = np.linspace(1e-3, 2.2, 4401)
    v = [g(y) for y in ys]
    return [brentq(g, ys[i], ys[i + 1], xtol=1e-14) for i in range(len(ys) - 1) if v[i] * v[i + 1] < 0]


check("発展2(1) κ = κ₀(1 ± e^{−κd}) が、つなぎの条件から探した束縛状態と一致（κ₀d = 0.5、2、3、6）",
      all(min(abs(y - 1 - math.exp(-y * s)), abs(y - 1 + math.exp(-y * s))) < 1e-9 for s in (0.5, 2, 3, 6) for y in bound2(s)))
check("発展2(1) 束縛状態の数：κ₀d = 0.3、0.9、0.99 で1つ、1.01、1.5、5 で2つ", all(len(bound2(s)) == 1 for s in (0.3, 0.9, 0.99)) and all(len(bound2(s)) == 2 for s in (1.01, 1.5, 5)))
check("発展2(1) d → 0 で E → −4E_α、d → ∞ で両方 −E_α、κ₀d = 1 の近くで奇の E → 0", near(bound2(1e-6)[-1]**2, 4, 1e-5) and all(near(y**2, 1, 1e-5) for y in bound2(14)) and bound2(1.005)[0] ** 2 < 2e-4)
odd, even = bound2(2.0)
check("発展2(2) κ₀d = 2：κ/κ₀ = 1.109（偶）、0.797（奇）、e^{−2×1.109} = 0.109、e^{−2×0.797} = 0.203", rd(even, "1.109") and rd(odd, "0.797") and rd(exp(-2 * 1.109), "0.109") and rd(exp(-2 * 0.797), "0.203"))
kk0 = 1 / sqrt(C)
check("発展2 κ₀ = 5.12 /nm、2E_ακ₀ = 10.24 eV/nm、κ₀d = 6 は d = 1.17 nm、e⁶ = 403", rd(kk0, "5.12") and near(2 * 5.12, 10.24) and rd(6 / kk0, "1.17") and rd(exp(6), "403") and rd(5.12 * 1.17, "6.0"))
d_ = 1e-4
dE = lambda i: -(bound2(2 + d_)[i]**2 - bound2(2 - d_)[i]**2) / (2 * d_) * kk0  # dE/dd（eV/nm）
check("発展2(2) 数値で微分した力：偶は引力 1.13 eV/nm = 1.8×10⁻¹⁰ N、奇は反発 2.2 eV/nm = 3.6×10⁻¹⁰ N",
      rd(dE(1), "1.13") and rd(dE(1) * eV / 1e-9, "1.8e-10") and rd(-dE(0), "2.2") and rd(-dE(0) * eV / 1e-9, "3.6e-10"))
Ff = lambda y, s: -2 * kk0 * y * y * (y - 1) / (1 + s * (y - 1))
check("発展2(2) F = −2E_ακ₀ y²(y−1)/(1+s(y−1)) が数値微分と一致（κ₀d = 1.2、2、5 の両方の状態）",
      all(near(Ff(bound2(s)[i], s), (bound2(s + d_)[i]**2 - bound2(s - d_)[i]**2) / (2 * d_) * kk0, 1e-4) for s in (1.2, 2, 5) for i in (0, 1)))
check("発展2(2) 与えた値 1.109、0.797 を手で入れても 1.13、2.2 eV/nm", rd(10.24 * 1.109**2 * 0.109 / (1 + 2 * 0.109), "1.13") and rd(10.24 * 0.797**2 * 0.203 / (1 - 2 * 0.203), "2.2"))


def dens(y, s, ev_):
    f = (lambda x: math.cosh(y * x) / math.cosh(y * s / 2)) if ev_ else (lambda x: math.sinh(y * x) / math.sinh(y * s / 2))
    g = lambda x: (f(abs(x)) if abs(x) <= s / 2 else exp(-y * (abs(x) - s / 2)))**2
    n = 2 * (quad(g, 0, s / 2)[0] + quad(g, s / 2, s / 2 + 40)[0])
    return lambda x: g(x) / n


res = []
for y, e_ in ((even, True), (odd, False)):
    r, e = dens(y, 2.0, e_), 1e-5
    res.append(2 * ((r(1 + e) - r(1)) / e + (r(1) - r(1 - e)) / e) / 2 * kk0)
check("発展2 別の確かめ：α ×（|φ|² の傾きの左右の平均）= −1.13（内側へ）、+2.2（外側へ）eV/nm", rd(res[0], "-1.13") and rd(res[1], "2.2"))
check("発展2(2) 偶では中心のすぐ内側、奇ではすぐ外側の密度が大きい", dens(even, 2, True)(0.9) > dens(even, 2, True)(1.1) and dens(odd, 2, False)(0.9) < dens(odd, 2, False)(1.1))
y21 = bound2(2.1)[1]
check("発展2 確かめ：y = 1.1089 から κ₀d = 2.1 の 1.0994 へ、差 0.0095、E の差 0.021 eV（丸めた値でも）、距離 0.0195 nm、傾き 1.1 eV/nm",
      rd(even, "1.1089") and rd(y21, "1.0994") and rd(even - y21, "0.0095") and rd(even**2 - y21**2, "0.021") and rd(1.1089**2 - 1.0994**2, "0.021") and rd(0.1 / 5.12, "0.0195") and rd((even**2 - y21**2) / (0.1 / kk0), "1.1"))
o6, e6 = bound2(6.0)
check("発展2(3) κ₀d = 6 の準位の差は 4E_αe^{−6} とほぼ同じ（0.1% 以内）", near(e6**2 - o6**2, 4 * exp(-6), 1e-3))
tau = 2 * pi * 6.6e-16 / (e6**2 - o6**2)
check("発展2(3) 戻るまでの時間 4.2×10⁻¹³ s（正確な準位の差から）、手計算 3.14×6.6e−16/2×403 も同じ", rd(tau, "4.2e-13") and rd(3.14 * 6.6e-16 / 2 * 403, "4.2e-13"))
check("発展2(3) d を 0.20 nm 広げると 2.8 倍", rd(exp(0.20 * kk0), "2.8"))
# 差分で、右だけにいる状態の時間変化を見る（κ₀d = 4）
xs = np.linspace(-16, 16, 3201)
hx = xs[1] - xs[0]
pot = np.zeros_like(xs)
for xc in (-2.0, 2.0):
    pot[np.argmin(abs(xs - xc))] -= 2 / hx
w4, v4 = eigh_tridiagonal(2 / hx**2 + pot, -np.ones(len(xs) - 1) / hx**2, select="i", select_range=(0, 1))
v4 = v4 * np.sign(v4[np.argmin(abs(xs - 2.0))])
start = (v4[:, 0] + v4[:, 1]) / sqrt(2)
half = (v4[:, 0] - v4[:, 1]) / sqrt(2)
check("発展2(3) φ偶 + φ奇 は右に、φ偶 − φ奇 は左に 97% 以上（κ₀d = 4）。半周期で入れかわる", np.sum(start[xs > 0]**2) > 0.97 and np.sum(half[xs < 0]**2) > 0.97)
check("発展2 誤り：κ を止めて微分すると、偶 1.4、奇 1.3 eV/nm", rd(2 * kk0 * even**2 * (even - 1), "1.4") and rd(2 * kk0 * odd**2 * (1 - odd), "1.3"))
check("発展2 誤り：e^{−2κ₀d} なら時間は 1.7×10⁻¹⁰ s（約 400 倍）", rd(tau * exp(6), "1.7e-10") and near(exp(6), 400, 0.01))

# ══ 発展3　壁をN枚並べると ══


def direct_T(k, g, N, a=1.0):
    """つなぎの条件の連立1次方程式を、行列 M を使わずに直接解いて、透過率を出す。"""
    n = 2 * N
    A, b = np.zeros((n, n), complex), np.zeros(n, complex)
    # 未知数：r、区間1〜N−1 の (A, B)、t。波は e^{±ikx}
    idx = lambda j, s: 0 if j == 0 else (n - 1 if j == N else 2 * j - 1 + s)
    for j in range(N):
        x = j * a
        p, q = cmath.exp(1j * k * x), cmath.exp(-1j * k * x)
        r1, r2 = 2 * j, 2 * j + 1
        # φ がつながる：左 − 右 = 0
        # φ' のとび：φ'右 − φ'左 = 2gk φ
        def add(row, reg, cp, cq):
            if reg == 0:
                b[row] -= cp
                A[row, 0] += cq
            elif reg == N:
                A[row, n - 1] += cp
            else:
                A[row, idx(reg, 0)] += cp
                A[row, idx(reg, 1)] += cq
        add(r1, j, p, q)
        add(r1, j + 1, -p, -q)
        add(r2, j + 1, 1j * k * p, -1j * k * q)
        add(r2, j, -1j * k * p - 2 * g * k * p, 1j * k * q - 2 * g * k * q)
    s = np.linalg.solve(A, b)
    return abs(s[-1])**2, abs(s[0])**2


def formula_T(ka_, g, N):
    Ka = cmath.acos(math.cos(ka_) + g * math.sin(ka_))
    return 1 / (1 + g * g * abs(cmath.sin(N * Ka) / cmath.sin(Ka))**2)


tests = [(x, 3 / x, N) for x in (2.1, 2.46, 2.9, 4.0, 5.0, 6.7, 8.3) for N in (1, 2, 3, 5, 8)] + [(1.3, 0.4, 4), (4.4, 1.7, 6)]
check("発展3(1) 1/T_N = 1 + g²(sin NKa/sin Ka)² が、連立方程式を直接解いた透過率と一致（37通り、許容帯と禁制帯）", all(near(direct_T(x, g, N)[0], formula_T(x, g, N), 1e-8) for x, g, N in tests))
check("発展3 T_N + R_N = 1（直接解いた値）", all(near(sum(direct_T(x, g, N)), 1, 1e-9) for x, g, N in tests))
Mm = lambda x, g: np.array([[(1 - 1j * g) * cmath.exp(1j * x), -1j * g * cmath.exp(-1j * x)], [1j * g * cmath.exp(1j * x), (1 + 1j * g) * cmath.exp(-1j * x)]])
P5 = np.linalg.matrix_power(Mm(5.0, 0.6), 5)
Ka5 = math.acos(math.cos(5) + 0.6 * math.sin(5))
S_ = lambda n, t: math.sin(n * t) / math.sin(t)
check("発展3(1) 与えた M：行列式1、M⁵ = S₅M − S₄I、|P₂₂|² − |P₂₁|² = 1、T₅ = 1/|P₂₂|²",
      near(abs(np.linalg.det(Mm(5.0, 0.6)) - 1), 0, abs_=1e-12) and np.allclose(P5, S_(5, Ka5) * Mm(5.0, 0.6) - S_(4, Ka5) * np.eye(2)) and near(abs(P5[1, 1])**2 - abs(P5[1, 0])**2, 1) and near(1 / abs(P5[1, 1])**2, direct_T(5.0, 0.6, 5)[0], 1e-9))
edges = [(brentq(lambda x: math.cos(x) + 3 / x * math.sin(x) - 1, 1.5, 2.5), pi), (brentq(lambda x: math.cos(x) + 3 / x * math.sin(x) + 1, 4, 4.8), 2 * pi)]
cnt = []
for lo, hi in edges:
    for N in (2, 3, 5, 7):
        x = np.linspace(lo + 1e-6, hi - 1e-6, 40001)
        Ka = np.arccos(np.clip(np.cos(x) + 3 / x * np.sin(x), -1, 1))
        v = np.sin(N * Ka) / np.sin(Ka)
        cnt.append(int(np.sum(v[1:] * v[:-1] < 0)) == N - 1)
        cnt.append(bool(np.all(np.diff(Ka) > 0) or np.all(np.diff(Ka) < 0)))
check("発展3(2) 1番目と2番目の許容帯に、T_N = 1 のエネルギーは N − 1 個（N = 2、3、5、7）。Ka は一方向に変わる", all(cnt))
q4 = math.acosh(-(math.cos(4) + 0.75 * math.sin(4)))
check("発展3(2) 禁制帯：1枚ふやすごとに e^{−2qa} 倍（ka = 4.0、N = 8 から 9）", near(direct_T(4.0, 0.75, 9)[0] / direct_T(4.0, 0.75, 8)[0], exp(-2 * q4), 1e-3))
check("発展3(2) 右辺が 1 より大きい禁制帯でも同じ（ka = 1.2、g = 2.5）", near(direct_T(1.2, 2.5, 7)[0] / direct_T(1.2, 2.5, 6)[0], exp(-2 * math.acosh(math.cos(1.2) + 2.5 * math.sin(1.2))), 1e-3))
th = sp.symbols("theta")
check("発展3(3) sin5θ/sinθ = 16cos⁴θ − 12cos²θ + 1（複素数の θ でも）", zero(sp.expand_trig(sp.sin(5 * th)) - sp.sin(th) * (16 * sp.cos(th)**4 - 12 * sp.cos(th)**2 + 1)) and near(math.sinh(5 * q4) / math.sinh(q4), 16 * math.cosh(q4)**4 - 12 * math.cosh(q4)**2 + 1, 1e-10))
check("発展3(3) cos ka + g sin ka = −1.221（ka = 4.0）、−0.292（ka = 5.0）", rd(math.cos(4) + 0.75 * math.sin(4), "-1.221") and rd(math.cos(5) + 0.6 * math.sin(5), "-0.292"))
S4, S5 = 16 * 1.221**4 - 12 * 1.221**2 + 1, 16 * 0.292**4 - 12 * 0.292**2 + 1
check("発展3(3) ka = 4.0：1.4908、2.2226、S₅ = 18.67、1/T₅ = 197、T₅ = 0.0051（直接解いても 0.0051）", rd(1.221**2, "1.4908") and rd(1.221**4, "2.2226") and rd(S4, "18.67") and rd(1 + 0.75**2 * S4**2, "197") and rd(1 / (1 + 0.75**2 * S4**2), "0.0051") and rd(direct_T(4.0, 0.75, 5)[0], "0.0051"))
check("発展3(3) ka = 5.0：0.0853、0.0073、S₅ = 0.093、1/T₅ = 1.003、T₅ = 0.997（直接解いても 0.997）", rd(0.292**2, "0.0853") and rd(0.292**4, "0.0073") and rd(S5, "0.093") and rd(1 + 0.36 * S5**2, "1.003") and rd(1 / (1 + 0.36 * S5**2), "0.997") and rd(direct_T(5.0, 0.6, 5)[0], "0.997"))
t4, t5 = direct_T(4.0, 0.75, 1)[0], direct_T(5.0, 0.6, 1)[0]
check("発展3(3) 1枚は 0.64 と 0.735、5回かけると 0.11 と 0.21。本当の値はその約 1/20 と 5倍近く", rd(t4, "0.64") and rd(t5, "0.735") and rd(t4**5, "0.11") and rd(t5**5, "0.21") and 19 < t4**5 / direct_T(4.0, 0.75, 5)[0] < 22 and 4.5 < direct_T(5.0, 0.6, 5)[0] / t5**5 < 5)
check("発展3(3) S_N は、向きが 2Ka ずつ回った N 本の矢印の和", all(near(abs(sum(cmath.exp(1j * (N - 1 - 2 * j) * t) for j in range(N)) - S_(N, t)), 0, abs_=1e-10) for N in (2, 5, 8) for t in (0.4, 1.3, 2.7)))
g246 = 3 / 2.46
check("発展3 確かめ：ka = 2.46 で cos ka + g sin ka = −0.01、1枚 0.40、S₂ = −0.02、2枚 1.00", rd(math.cos(2.46) + g246 * math.sin(2.46), "-0.01") and rd(direct_T(2.46, g246, 1)[0], "0.40") and rd(2 * (math.cos(2.46) + g246 * math.sin(2.46)), "-0.02") and rd(direct_T(2.46, g246, 2)[0], "1.00"))
check("発展3 確かめ：qa = 0.653、近似式で T₅ = 0.0051（丸めた値でも）、10枚で 7.4×10⁻⁶", rd(math.acosh(1.221), "0.653") and rd(4 * math.sinh(0.653)**2 / 0.5625 * exp(-10 * 0.653), "0.0051") and rd(4 * math.sinh(q4)**2 / 0.5625 * exp(-10 * q4), "0.0051") and rd(direct_T(4.0, 0.75, 10)[0], "7.4e-6"))
check("発展3 誤り：|P₁₁|² は1枚で 1 + g² = 1.56（ka = 4.0）、帯の端 ka = π で T₅ = 0.042", rd(abs(Mm(4.0, 0.75)[0, 0])**2, "1.56") and rd(direct_T(pi, 3 / pi, 5)[0], "0.042"))
jit = [np.array([0, 1, 2, 3, 4, 5, 6, 7]) + rng.uniform(-0.25, 0.25, 8) for _ in range(300)]


def pos_T(k, g, xs_):
    """位置のばらばらな壁の列の透過率（右の外側の波から左へつなぐ）。"""
    f, d = 1.0 + 0j, 1j * k
    for i in range(len(xs_) - 1, -1, -1):
        d -= 2 * g * k * f
        if i:
            L = xs_[i] - xs_[i - 1]
            f, d = f * cmath.cos(k * L) - d * cmath.sin(k * L) / k, f * k * cmath.sin(k * L) + d * cmath.cos(k * L)
    return 4 / abs(f + d / (1j * k))**2


check("発展3 もう一歩：間隔がばらばらだと、許容帯の ka = 5.0 でも8枚の平均の透過率は、そろった8枚より小さい",
      near(pos_T(5.0, 0.6, np.arange(5.0)), direct_T(5.0, 0.6, 5)[0], 1e-9) and np.mean([pos_T(5.0, 0.6, x) for x in jit]) < 0.6 * direct_T(5.0, 0.6, 8)[0])

# ══ 発展4　節が1つあると、不確定性の下限はどこまで上がるか ══
xx = sp.symbols("x", real=True)
cs = sp.symbols("c", positive=True)
Ig = lambda f: sp.integrate(sp.expand(f), (xx, -sp.oo, sp.oo))
ps = xx * sp.exp(-cs * xx**2 / 2)
nn = Ig(ps**2)
sx2, sp2 = sp.simplify(Ig(xx**2 * ps**2) / nn), sp.simplify(Ig(sp.diff(ps, xx)**2) / nn)
check("発展4(1) x e^{−cx²/2} で σx² = 3/2c、σp² = 3cℏ²/2、積は 3ℏ/2", zero(sx2 - sp.Rational(3, 2) / cs) and zero(sp2 - 3 * cs / 2))
check("発展4(1) x e^{−cx²/2} は ψ' + cxψ − ψ/x = 0 を満たす", zero(sp.diff(ps, xx) + cs * xx * ps - ps / xx))
low, jok = 9.0, True
xq = np.linspace(-14, 14, 28001)
dx = xq[1] - xq[0]
for _ in range(300):  # 複素数の係数の、でたらめな奇関数
    co = rng.normal(size=4) + 1j * rng.normal(size=4)
    w = rng.uniform(0.3, 2.0)
    pol = sum(co[j] * xq**(2 * j + 1) / math.factorial(j + 1) * 0.5**j for j in range(4))
    dpol = sum(co[j] * (2 * j + 1) * xq**(2 * j) / math.factorial(j + 1) * 0.5**j for j in range(4))
    ga = np.exp(-w * xq**2 / 2)
    psi, dpsi = pol * ga, (dpol - w * xq * pol) * ga
    n2 = np.sum(abs(psi)**2) * dx
    X2, P2 = np.sum(xq**2 * abs(psi)**2) * dx / n2, np.sum(abs(dpsi)**2) * dx / n2
    low = min(low, sqrt(X2 * P2))
    c0 = rng.uniform(-2, 3)
    over = np.where(abs(xq) > 1e-9, psi / np.where(abs(xq) > 1e-9, xq, 1), dpsi)
    J = np.sum(abs(dpsi + c0 * xq * psi - over)**2) * dx / n2
    jok &= near(J, P2 - 3 * c0 + c0**2 * X2, 1e-6, 1e-7)
check("発展4(1) J(c) = ⟨p²⟩/ℏ² − 3c + c²⟨x²⟩（複素数の奇関数300個）", jok)
check(f"発展4(1) σxσp は、でたらめな奇関数300個のどれでも 3ℏ/2 以上（最小 {low:.3f}ℏ）", low >= 1.5)
for n, sh in ((1, "0.57"), (2, "1.67")):
    f = (lambda t: math.cos(pi * t)) if n == 1 else (lambda t: math.sin(2 * pi * t))
    fp = (lambda t: -pi * math.sin(pi * t)) if n == 1 else (lambda t: 2 * pi * math.cos(2 * pi * t))
    x2 = 2 * quad(lambda t: t * t * f(t)**2, -0.5, 0.5)[0]
    p2 = 2 * quad(lambda t: fp(t)**2, -0.5, 0.5)[0]
    check(f"発展4(2) 無限井戸の n = {n}：⟨x²⟩ = L²(1/12 − 1/2n²π²)、σxσp = {sh}ℏ", near(x2, 1 / 12 - 1 / (2 * n * n * pi**2), 1e-9) and rd(sqrt(x2 * p2), sh) and rd(sqrt(n * n * 9.87 / 12 - 0.5), sh))
check("発展4(2) π²/12 = 0.8225、4π²/12 = 3.29、下限より1割あまり大きい（1.14 倍と 1.11 倍）", near(9.87 / 12, 0.8225) and near(4 * 9.87 / 12, 3.29) and 1.1 < 0.5679 / 0.5 < 1.15 and 1.1 < 1.6703 / 1.5 < 1.15)
low_E = lambda A: minimize_scalar(lambda u: A / u + u * u, bounds=(1e-3, 9), method="bounded", options={"xatol": 1e-12}).fun
check("発展4(3) A/w + w² の最小は 3(A/2)^{2/3}：0.75 と 3.245（切り捨てて 3.24）", near(low_E(0.25), 0.75, 1e-9) and near(low_E(2.25), 3 * (9 / 8)**(2 / 3), 1e-9) and rd(3 * 1.0816, "3.245") and math.floor(low_E(2.25) * 100) / 100 == 3.24)
check("発展4(3) (1 + h)^{2/3} ≈ 1 + 2h/3 − h²/9 は h = 1/8 で 1.0816（本当の値より小さい側）", rd(1 + 2 / 24 - 1 / 576, "1.0816") and 1 + 2 / 24 - 1 / 576 < (9 / 8)**(2 / 3))
g4 = np.linspace(-6, 6, 12001)
h4 = g4[1] - g4[0]
e4 = eigh_tridiagonal(2 / h4**2 + g4**4, -np.ones(12000) / h4**2, select="i", select_range=(0, 1))[0]
check("発展4(3) 数値で解いた準位は 1.06 と 3.80（下限の約 1.4 倍と約 1.2 倍）", rd(e4[0], "1.06") and rd(e4[1], "3.80") and rd(e4[0] / 0.75, "1.4") and rd(e4[1] / low_E(2.25), "1.2"))
pr = lambda q, D: ((1 - q) * 1 + q * D * D, (1 - q) * 1 + q * D)
check("発展4(3) V = λ|x|：⟨|x|⟩ は ⟨x²⟩ で下から押さえられない（確率 10⁻³ で遠くにいると ⟨x²⟩ = 1001、⟨|x|⟩ = 2.0）", near(pr(1e-3, 1000)[0], 1001, 1e-3) and near(pr(1e-3, 1000)[1], 2.0, 1e-3))
check("発展4 誤り：符号をまちがえると、等号の関数（c = 1）で J = 2⟨1/x²⟩ = 4", near(float(2 * Ig(sp.exp(-xx**2)) / Ig(xx**2 * sp.exp(-xx**2))), 4))
check("発展4 誤り：⟨x⁴⟩ = 3⟨x²⟩² を使うと最小値 1.08（数値の 1.06 をこえる）", rd(minimize_scalar(lambda u: 0.25 / u + 3 * u * u, bounds=(1e-3, 9), method="bounded").fun, "1.08"))
check("発展4 確かめ：∫x²e^{−x²} = √π/2、∫x⁴e^{−x²} = 3√π/4", zero(Ig(xx**2 * sp.exp(-xx**2)) - sp.sqrt(sp.pi) / 2) and zero(Ig(xx**4 * sp.exp(-xx**2)) - 3 * sp.sqrt(sp.pi) / 4))
gh = np.linspace(0, 10, 8001)[1:]
hh = gh[1] - gh[0]
eh = eigh_tridiagonal(2 / hh**2 + gh**2, -np.ones(len(gh) - 1) / hh**2, select="i", select_range=(0, 0))[0][0]
check("発展4 もう一歩：x < 0 が壁の半分のばねの、いちばん低いエネルギーは 3ℏω/2", near(eh / 2, 1.5, 1e-4))

# ══ 発展5　とても遅い粒子は、井戸の前で引き返す ══


def T_well(E, L, V0=3.81):
    """右の外側の波 e^{ik(x−L)} から左へ数値で追って、透過率を出す（式を使わない）。"""
    k, kp = sqrt(E / C), sqrt((E + V0) / C)
    s = solve_ivp(lambda x, y: [y[1], -kp * kp * y[0]], (L, 0), [1 + 0j, 1j * k], rtol=1e-11, atol=1e-13)
    return 4 / abs(s.y[0][-1] + s.y[1][-1] / (1j * k))**2


Tf = lambda E, L, V0=3.81: 1 / (1 + V0**2 * math.sin(sqrt((E + V0) / C) * L)**2 / (4 * E * (E + V0)))
check("発展5(1) 1/T = 1 + V₀²sin²k'L/4E(E+V₀) が、数値で追った透過率と一致", all(near(T_well(E, L), Tf(E, L), 1e-7) for E in (0.0038, 0.1, 1.0, 9.0) for L in (0.1, 0.25, 0.314, 0.7)))
check("発展5(1) sinθ₀ ≠ 0：T ÷ (4E/V₀sin²θ₀) → 1（θ₀ = 1.0、2.5、4.0、E = 10⁻⁵V₀）", all(near(Tf(3.81e-5, z / 10) / (4e-5 / math.sin(z)**2), 1, 2e-3) for z in (1.0, 2.5, 4.0)))
ep, nN = sp.symbols("epsilon n", positive=True)
for n in (1, 2, 3):
    X = sp.sin(n * sp.pi * sp.sqrt(1 + ep))**2 / (4 * ep * (1 + ep))
    check(f"発展5(1) θ₀ = {n}π：1 − T の1次の係数は n²π²/16", zero(sp.limit(X / ep, ep, 0) - sp.Rational(n * n, 16) * sp.pi**2))


def count_bound(z):
    """θ₀ = z の井戸（幅1、2m/ℏ² = 1）の束縛状態の数。E = −κ²、ごく小さい κ まで探す。"""
    def g(q):
        kp = sqrt(z * z - q * q)
        return -kp * math.sin(kp) + q * math.cos(kp) + q * (math.cos(kp) + q / kp * math.sin(kp))
    qs = np.concatenate([np.geomspace(1e-6, 1e-2, 200), np.linspace(1e-2, z * (1 - 1e-6), 4000)])
    v = np.array([g(q) for q in qs])
    return int(np.sum(v[1:] * v[:-1] < 0))


check("発展5(2) 束縛状態の数は θ₀ が nπ をこえるときに n から n + 1 になる（n = 1、2、3）", all(count_bound(n * pi - 0.01) == n and count_bound(n * pi + 0.01) == n + 1 for n in (1, 2, 3)) and count_bound(0.3) == 1)
check("発展5(2) できたばかりの束縛状態では κ ≈ (k'/2)tan k'L（θ₀ = π + 0.01）", near(brentq(lambda q: (lambda kp: -kp * math.sin(kp) + 2 * q * math.cos(kp) + q * q / kp * math.sin(kp))(sqrt((pi + 0.01)**2 - q * q)), 1e-4, 0.1), pi / 2 * math.tan(0.01), 0.02))
check("発展5(2) 傾きのくらべ：|t|k'|sin θ₀| ≤ 2k から T ≤ 4k²/(k'²sin²θ₀) で、E → 0 では等しくなる", near(4 * 3.81e-6 / ((3.81 + 3.81e-6) * math.sin(2.5)**2) / T_well(3.81e-6, 0.25), 1, 1e-3))
check("発展5(3) θ₀ = 2.5、sin²2.5 = 0.358、T = 0.011（数値 0.0111）", near(sqrt(3.81 / C), 10) and rd(math.sin(2.5)**2, "0.358") and rd(4 * 3.8e-3 / (3.81 * 0.358), "0.011") and rd(T_well(3.8e-3, 0.25), "0.0111"))
check("発展5(3) θ₀ = π の幅 0.314 nm で T = 0.9994（数値 0.99939）、E/V₀ = 1.0×10⁻³", rd(pi / 10, "0.314") and rd(1 - 9.87 / 16 * 3.8e-3 / 3.81, "0.9994") and rd(T_well(3.8e-3, pi / 10), "0.99939") and rd(3.8e-3 / 3.81, "1.0e-3"))
Ea = lambda V0, L: (V0 * L)**2 / (4 * C)
check("発展5(3) 浅く狭い井戸（θ₀ = 0.05）では T = E/(E + E_α)、E_α = mα²/2ℏ²", all(near(T_well(r * Ea(1.0, 0.05 * sqrt(C)), 0.05 * sqrt(C), 1.0), r / (r + 1), 5e-3) for r in (0.1, 1, 5)))
ks = sqrt(3.8e-3 / C)
check("発展5(3) k = 0.32 /nm、波長 20 nm、幅の 80 倍、波数の比は約 30", rd(ks, "0.32") and rd(2 * pi / ks, "20") and near(2 * pi / ks / 0.25, 80, 0.01) and near(sqrt(1 + 3.81 / 3.8e-3), 30, 0.06))
check("発展5 確かめ：E = 0.38 eV、L = 0.25 nm で T = 0.64。E ≫ V₀ で T → 1", rd(T_well(0.38, 0.25), "0.64") and T_well(100, 0.25) > 0.999)
rr = sqrt(1 + 3.81 / 3.8e-3)
check("発展5 誤り：1つの段の透過率 0.12、2乗して 0.014", rd(4 * rr / (1 + rr)**2, "0.12") and rd((4 * rr / (1 + rr)**2)**2, "0.014"))
check("発展5 誤り：E = E_α/10 なら T = 1/11 = 0.09", rd(0.1 / 1.1, "0.09"))
check("発展5 図1：E/V₀ = 0.5 で θ₀ = 2.5 は 1.00、θ₀ = π は 0.88", rd(Tf(0.5 * 3.81, 0.25), "1.00") and rd(Tf(0.5 * 3.81, pi / 10), "0.88"))

eg = np.geomspace(1e-6, 0.5, 400) * 3.81
check("発展5(3) 古典（T = 1）との違いは、L = 0.25 nm では E が小さいほど大きい。θ₀ = π では逆に、E → 0 で消える",
      bool(np.all(np.diff([Tf(e, 0.25) for e in eg]) > 0)) and Tf(eg[0], 0.25) < 1e-4 and Tf(eg[0], pi / 10) > 0.99999 and Tf(eg[-1], pi / 10) < 0.9)

# ══ 総合1　原子を1つずつ並べて、電子の帯をのぞく ══
ksu = sqrt(3.81 / C)
check("総合1(1) κs = 10 /nm、深さ 0.050 nm", near(ksu, 10) and rd(1 / (2 * ksu), "0.050"))
check("総合1(2) e^{−2} = 0.135 → 0.14 倍、ln1.02 = 0.020、1.0 pm、間隔の 1/300", rd(exp(-2), "0.135") and rd(exp(-2), "0.14") and rd(log(1.02), "0.020") and rd(log(1.02) / 20 * 1000, "1.0") and near(0.30 / 0.0010, 300))
M_, w_ = 1.0e-25, 1.0e13
hw = hb * w_ / eV
check("総合1(3) ℏω = 6.6×10⁻³ eV、k_BT = 4.3×10⁻⁴ eV、比 15、e^{−15} = 3×10⁻⁷", rd(hw, "6.6e-3") and rd(8.62e-5 * 5, "4.3e-4") and rd(hw / (8.62e-5 * 5), "15") and rd(exp(-15), "3e-7"))
sg = sqrt(hb / (2 * M_ * w_))
gx = np.linspace(-8, 8, 16001)
ph = np.exp(-gx**2 / 2)  # 基底状態（ℓ 単位）
check("総合1(3) σx = 7.3 pm（⟨x²⟩ = ℓ²/2 を数値積分でも）、1.0 pm の約7倍", rd(sg * 1e12, "7.3") and near(np.sum(gx**2 * ph**2) / np.sum(ph**2), 0.5, 1e-9))
Kmin = hb**2 / (8 * M_ * 1e-24)
check("総合1(3) σx = 1.0 pm なら 1.4×10⁻²⁰ J = 0.087 eV 以上、ℏω/4 = 0.0016 eV の約 50 倍", rd(Kmin, "1.4e-20") and rd(Kmin / eV, "0.087") and rd(hw / 4, "0.0016") and near(Kmin / eV / (hw / 4), 50, 0.06))
check("総合1(4) R² = 0.125、R = 0.35、2R/π = 0.23（束縛状態1つ）", near(1.905 * 0.05**2 / C, 0.125) and rd(sqrt(0.125), "0.35") and rd(2 * sqrt(0.125) / pi, "0.23"))
kap0 = 0.1905 / (2 * C)
check("総合1(4) κ₀ = 2.5 /nm、E = −0.24 eV、1/κ₀ = 0.40 nm、四角い井戸のままなら −0.20 eV", near(kap0, 2.5) and rd(-C * kap0**2, "-0.24") and near(1 / kap0, 0.40) and rd(square(1.905, 0.10), "-0.20"))
right = lambda E: (lambda q: math.cosh(q * 0.3) - 2.5 * 0.3 * math.sinh(q * 0.3) / (q * 0.3))(sqrt(-E / C)) if E < 0 else (lambda k: math.cos(k * 0.3) - 0.75 * math.sin(k * 0.3) / (k * 0.3))(sqrt(E / C))
bot = brentq(lambda E: right(E) - 1, -1.5, -0.3)
top = brentq(lambda E: right(E) + 1, 1.0, 3.6)
check("総合1(5) 帯の底（右辺 = 1）を直接探すと −0.72 eV。u = 1.307、tanh 0.6535 = 0.574、1.307×0.574 = 0.750", rd(bot, "-0.72") and rd(sqrt(-bot / C) * 0.3, "1.307") and rd(math.tanh(0.6535), "0.574") and rd(1.307 * 0.574, "0.750") and rd(-C * (1.307 / 0.3)**2, "-0.72") and rd(1.307 / 0.3, "4.36"))
check("総合1(5) 底より低いエネルギーでは右辺が1をこえる。原子1個より 0.48 eV 低い", all(right(E) > 1 for E in np.linspace(-3, bot - 1e-6, 50)) and rd(-C * kap0**2 - bot, "0.48"))
check("総合1(6) 上の端（右辺 = −1）を直接探すと 2.8 eV。w = 2.575、cot 1.2875 = 0.291、積 0.749、帯の幅 3.5 eV", rd(top, "2.8") and rd(sqrt(top / C) * 0.3, "2.575") and rd(1 / math.tan(1.2875), "0.291") and rd(2.575 * 0.291, "0.749") and rd(C * (2.575 / 0.3)**2, "2.8") and rd(top - bot, "3.5"))
check("総合1(6) 底から上の端まで、右辺はずっと −1 と 1 のあいだ。w = π のすぐ上からが次の帯", all(abs(right(E)) <= 1 for E in np.linspace(bot + 1e-6, top - 1e-6, 400) if abs(E) > 1e-9) and right(C * (pi / 0.3)**2 * 0.98) < -1 and abs(right(C * (pi / 0.3)**2 * 1.02)) < 1)
qb, kt = sqrt(-bot / C), sqrt(top / C)
check("総合1(6) 底の cosh κ(x − a/2)、上の端の sin k(x − a/2)（区間ごとに符号が逆）は、原子で傾きが −2κ₀φ だけとぶ",
      near(-2 * qb * math.sinh(qb * 0.15), -5 * math.cosh(qb * 0.15), 1e-9) and near(-2 * kt * math.cos(kt * 0.15), -5 * math.sin(kt * 0.15), 1e-9))


def chain(N, a=0.3):
    """N 個のデルタ関数の列の束縛状態（E < 0）を、左から解をつないで探す。"""
    def g(E):
        q = sqrt(-E / C)
        f, d = 1.0, q
        for j in range(N):
            d -= 2 * kap0 * f
            if j < N - 1:
                f, d = f * math.cosh(q * a) + d * math.sinh(q * a) / q, f * q * math.sinh(q * a) + d * math.cosh(q * a)
        return d + q * f
    Es = np.linspace(-0.9, -1e-4, 6000)
    v = [g(E) for E in Es]
    return [brentq(g, Es[i], Es[i + 1], xtol=1e-15) for i in range(len(Es) - 1) if v[i] * v[i + 1] < 0]


def chain_phi(E, N=20, a=0.3, n=60):
    q = sqrt(-E / C)
    f, d, out = 1.0, q, []
    for j in range(N):
        d -= 2 * kap0 * f
        if j < N - 1:
            z = np.linspace(0, a, n, endpoint=False)
            out += list(f * np.cosh(q * z) + d * np.sinh(q * z) / q)
            f, d = f * math.cosh(q * a) + d * math.sinh(q * a) / q, f * q * math.sinh(q * a) + d * math.cosh(q * a)
    return np.array(out + [f])


ch = chain(20)
check("総合1(7) 20個の列の下から3つは −0.714、−0.688、−0.645 eV（図2の値）、帯の底より上、3番目と1番目の差 0.070 eV",
      rd(ch[0], "-0.714") and rd(ch[1], "-0.688") and rd(ch[2], "-0.645") and ch[0] > bot and rd(ch[2] - ch[0], "0.070")
      and near(ch[0], -0.7141798552628092, 1e-9) and near(ch[1], -0.6880713095803078, 1e-9) and near(ch[2], -0.6446317771213222, 1e-9))
good = True
for i in range(5):
    f = chain_phi(ch[i])
    good &= int(np.sum(f[1:] * f[:-1] < 0)) == i and near(abs(f[len(f) // 2]) / max(abs(f)), 0, abs_=1e-6) == (i % 2 == 1)
check("総合1(7) 下から n 番目の節は n − 1 個で、n が偶数のときだけ列のまんなかが0（n = 1〜5）", good)
D = sqrt(8 * 9.87 * 0.0381 / 0.070)
check("総合1(7) D = 6.6 nm、しみ出し 0.23 nm、6.0 + 0.46 = 6.5 nm", rd(D, "6.6") and rd(1 / 4.36, "0.23") and rd(6.0 + 2 / 4.36, "6.5"))
check("総合1(8) σ = 0.15 nm で運動エネルギーは 0.42 eV 以上（1個の原子の 0.24 eV をこえる）", rd(C / (4 * 0.15**2), "0.42"))
nrm1 = quad(lambda x: exp(-2 * kap0 * x), 0, 20)[0] * 2
K1 = C * 2 * quad(lambda x: (kap0 * exp(-kap0 * x))**2, 0, 20)[0] / nrm1
nrmB = quad(lambda x: math.cosh(qb * (x - 0.15))**2, 0, 0.3)[0]
KB = C * quad(lambda x: (qb * math.sinh(qb * (x - 0.15)))**2, 0, 0.3)[0] / nrmB
VB = -0.1905 * math.cosh(qb * 0.15)**2 / nrmB
check("総合1(8) 平均：原子1個で運動 0.24、ポテンシャル −0.48 eV。列の底で 0.10、−0.82 eV（和は −0.72）", rd(K1, "0.24") and rd(-0.1905 / nrm1, "-0.48") and rd(KB, "0.10") and rd(VB, "-0.82") and near(KB + VB, bot, 1e-6))
u_ = lambda p: brentq(lambda z: z * math.tanh(z / 2) - p, 1e-9, 200)
check("総合1 極限：κ₀a = 40 で κ → κ₀、κ₀a = 0.001 で E → −α/a", near(u_(40), 40, 1e-9) and near(C * u_(1e-3)**2 / 0.3**2, 2 * C * 1e-3 / 0.3**2, 1e-3))
check("総合1 誤り：振幅で減るとすると 0.37 倍、9 を使うと D = 7.0 nm、κ = κ₀ なら u tanh(u/2) = 0.27", rd(exp(-1), "0.37") and rd(sqrt(9 * 9.87 * 0.0381 / 0.070), "7.0") and rd(0.75 * math.tanh(0.375), "0.27"))

print("OK  すべて合格" if ok_all else "NG  合わない項目があります")
sys.exit(0 if ok_all else 1)
