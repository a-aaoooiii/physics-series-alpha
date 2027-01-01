#!/usr/bin/env python3
"""問題集 第37巻「相転移」標準1〜10 の検算（乙）。
問題文で与えた値・小問の答え・解説の要になる途中の結果・確かめと「よくある誤り」の値・図とヒントの中の数値を確かめる。
できるだけ、解説の式とは別の道（数値積分、全配置の数え上げ、近似なしの方程式、格子の上の最小の探索）で確かめる。
使い方: python3 -B ja/problems/p37/checks/check_p37_hyojun.py   （各行が OK なら合格）"""
import itertools
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, fsolve, minimize_scalar

ok_all = True
kB, muB, R = 1.381e-23, 9.27e-24, 8.314
pi, ln, exp, sqrt, tanh, cosh, sinh = math.pi, math.log, math.exp, math.sqrt, math.tanh, math.cosh, math.sinh
Q = sp.Rational


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"0.186"、"3.5e2" など）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    m, _, e = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(e or 0))
    return d.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def zero(x):
    return sp.simplify(x) == 0


# ── 標準1　圧力の補正の温度変化から、力の形を読む ─────────────
def b2(u, T, cuts=(1e-3, 0.5, 1, 2, 80)):
    f = lambda r: -math.expm1(-u(r) / T) * r * r if u(r) / T < 700 else r * r  # noqa: E731
    return 2 * pi * sum(quad(f, a, b, limit=300)[0] for a, b in zip(cuts, cuts[1:]))


lj = lambda r: 4 * (r**-12 - r**-6)  # noqa: E731
check("標準1(1) ε = 3、σ = 2 の B2/σ³ は、ε = σ = 1 の kT/ε を同じにした値と同じ（数値積分）",
      close(b2(lambda r: 3 * lj(r / 2), 6.0, (2e-3, 1, 2, 4, 160)) / 8, b2(lj, 2.0), 1e-6))
check("標準1(1) 横1.5倍・縦1.2倍：B2_B(1.5T) = 1.2 B2_A(T) になるのは ε 1.5倍、σ 1.2^(1/3)倍",
      close(b2(lambda r: 1.5 * lj(r / 1.2 ** (1 / 3)), 1.5 * 2.0), 1.2 * b2(lj, 2.0), 1e-5))
check("標準1(1) 1.2^(1/3) = 1.063 → 1.06", shown(1.2 ** (1 / 3), "1.063") and shown(1.2 ** (1 / 3), "1.06"))


def bpow(T, q):
    f = lambda r: -math.expm1(-exp(min(-q * ln(r) - ln(T), 6.5))) * r * r  # noqa: E731
    return 2 * pi * (quad(f, 1e-6, 1, limit=300)[0] + quad(f, 1, np.inf, limit=300)[0])


check("標準1(2) u = α/r^q で B2 ∝ T^(−3/q)（q = 6, 9, 12 を数値積分）",
      all(close(bpow(1.6, q) / bpow(0.1, q), 16 ** (-3 / q), 1e-4) for q in (6, 9, 12)))
check("標準1(2) 16^(−3/q) = 1/2 から q = 12", close(16 ** (-3 / 12), 0.5))
check("標準1(2) q → ∞ で剛体球（u = (d/r)^q、d = 1 の B2 が 2π/3 に近づく）",
      close(bpow(1.0, 2000), 2 * pi / 3, 2e-3) and abs(bpow(1.0, 200) - 2 * pi / 3) > abs(bpow(1.0, 2000) - 2 * pi / 3))
T, A, D, q = sp.symbols("T A D q", positive=True)
B2 = A * T ** Q(-1, 4) - D / T
TB, Tm = (D / A) ** Q(4, 3), (4 * D / A) ** Q(4, 3)
num = {A: 2, D: 3}
check("標準1(3) T_B = (D/A)^(4/3) で B2 = 0", abs(sp.N(B2.subs(T, TB).subs(num))) < 1e-12)



def fixcore(nmax):
    """押し返す 12乗の項と、r > σ だけではたらく −4ε(σ/r)^6（内側の端を止める）。引力の指数関数を nmax 次まで。T_B と T_m（ε/k_B を単位）。"""
    F = lambda t: 2 * pi / 3 * math.gamma(0.75) * 4**0.25 * t**-0.25 - 2 * pi * sum((4 / t) ** n / (math.factorial(n) * (6 * n - 3)) for n in range(1, nmax + 1))  # noqa: E731
    tb = brentq(F, 0.8, 30)
    return tb, minimize_scalar(lambda t: -F(t), bounds=(1.5 * tb, 15 * tb), method="bounded").x


fc1, fcn = fixcore(1), fixcore(25)
check("標準1(4) 端を止めたまま：1次までで 6.3、近似しないと約 5.4（T_B のほうが大きな割合で上がる）", shown(fc1[1] / fc1[0], "6.3") and shown(fcn[1] / fcn[0], "5.4") and fcn[0] / fc1[0] > fcn[1] / fc1[1] > 1)
lj4 = lambda n: -math.gamma((2 * n - 1) / 4) / math.factorial(n) * 2.0 ** (n - 1.5)  # 12乗と6乗の形の B2 の、T^(−(2n+1)/4) の係数（共通の因子を除く）  # noqa: E731
ljs = lambda t, k: sum(lj4(n) * t ** (-(2 * n + 1) / 4) for n in range(k + 1))  # noqa: E731
rat = lambda k: (lambda tb: minimize_scalar(lambda t: -ljs(t, k), bounds=(2 * tb, 15 * tb), method="bounded").x / tb)(brentq(lambda t: ljs(t, k), 0.5, 12))  # noqa: E731
check("標準1 もう一歩 引力を1次までで 9、近似しないと 7.4", shown(rat(1), "9") and shown(rat(20), "7.4"))
check("標準1(3) dB2/dT = (1/T²)(D − (A/4)T^(3/4))、T_m で0、手前で正・先で負",
      zero(sp.diff(B2, T) - (D - A / 4 * T ** Q(3, 4)) / T**2)
      and sp.N(sp.diff(B2, T).subs(T, 0.9 * Tm).subs(num)) > 0 > sp.N(sp.diff(B2, T).subs(T, 1.1 * Tm).subs(num)))
check("標準1(3) T_m/T_B = 4^(4/3) = 4 × 1.587 → 6.3", shown(4 ** (1 / 3), "1.587") and shown(4 ** (4 / 3), "6.3"))
check("標準1(4) 2^(−1/12) = 0.944 → 0.94", shown(2 ** (-1 / 12), "0.944") and shown(2 ** (-1 / 12), "0.94"))
TBL = brentq(lambda t: b2(lj, t), 2, 5)
TML = minimize_scalar(lambda t: -b2(lj, t), bounds=(10, 60), method="bounded").x
BM = b2(lj, TML)
check("標準1(4) 12乗と6乗の形：T_B = 3.42、T_m = 25.2、比 7.4", shown(TBL, "3.42") and shown(TML, "25.2") and shown(TML / TBL, "7.4") and shown(25.2 / 3.42, "7.4"))
check("標準1(4) 6.3 は 7.4 より 14% 小さい", shown((1 - 4 ** (4 / 3) / (TML / TBL)) * 100, "14"))
curve1 = lambda x: (x**-0.25 - 1 / x) / (4 ** (-1 / 3) - 4 ** (-4 / 3))  # noqa: E731  T/T_B の関数、最大値で割る
check("標準1 確かめ・図1：最大値 (3/4)A T_m^(−1/4)、割る数 0.4725", close(4 ** (-1 / 3) - 4 ** (-4 / 3), 0.75 * (4 ** (4 / 3)) ** -0.25) and shown(4 ** (-1 / 3) - 4 ** (-4 / 3), "0.4725"))
check("標準1 確かめ 破線は 5T_B と 8T_B で最大値の 0.99 倍", shown(curve1(5), "0.99") and shown(curve1(8), "0.99"))
pts1 = ((0.63, -0.971), (0.7, -0.695), (0.8, -0.397), (0.9, -0.173), (1, 0), (1.2, 0.249), (1.5, 0.483), (2, 0.698), (2.5, 0.812), (3, 0.880),
        (4, 0.951), (5, 0.982), (6, 0.995), (7, 1.0), (8, 0.999), (9, 0.996), (10, 0.991), (12, 0.979), (14, 0.966), (16, 0.953))
check("標準1 図1 の実線の点が数値積分と合う（0.002 以内）", all(abs(b2(lj, x * TBL) / BM - y) < 0.002 for x, y in pts1))
check("標準1 確かめ T_m/T_B = (q/3)^(q/(q−3))：q = 12 で 4^(4/3)、q とともに増える",
      close((12 / 3) ** (12 / 9), 4 ** (4 / 3)) and 10 < (24 / 3) ** (24 / 21) < 11 and (1000 / 3) ** (1000 / 997) > 300)
check("標準1 誤り 1.2³ → 1.7、T^(−1/q) なら q = 4", shown(1.2**3, "1.7") and close(16 ** (-1 / 4), 0.5))
att = lambda t: sum(quad(lambda r: exp(-4 * r**-12 / t) * 4 * r**-6 / t * r * r, a, b, limit=300)[0] for a, b in ((0.05, 1), (1, 300)))  # noqa: E731
check("標準1 もう一歩 引力の1次の項は T^(−3/4) に比例（数値積分）", close(att(16) / att(1), 16**-0.75, 1e-5))
B2d = A * T ** Q(-1, 4) - D * T ** Q(-3, 4)
check("標準1 もう一歩 そのときの比は 9", zero(B2d.subs(T, (D / A) ** 2)) and zero(sp.diff(B2d, T).subs(T, (3 * D / A) ** 2)))

# ── 標準2　磁場で冷やす、相手も冷やす ────────────────────
x3 = ln(3)
S = lambda x: ln(2 * cosh(x)) - x * tanh(x)  # noqa: E731
dS = ln(2) - S(x3)
check("標準2(1) B_i = kT ln3/μ → 1.6 T", shown(kB * 1.0 * 1.0986 / muB, "1.6"))
check("標準2(1) 2cosh = 10/3、tanh = 0.8", close(2 * cosh(x3), 10 / 3) and close(tanh(x3), 0.8))
check("標準2(1) 与えた値だけで 1.8×1.0986 − 1.6094 = 0.368、もとの差とも一致", shown(1.8 * 1.0986 - 1.6094, "0.368") and shown(dS, "0.368") and close(dS, 1.8 * ln(3) - ln(5)))
check("標準2(1) 0.10 mol で 0.31 J", shown(0.368 * 0.10 * R * 1.0, "0.31"))
check("標準2(2) e^(−0.368) = 0.692 → 0.69 K、e^(−3.68) = 0.0252 → 0.025 K",
      shown(exp(-0.368), "0.692") and shown(exp(-3.68), "0.0252") and shown(exp(-dS), "0.69") and shown(exp(-10 * dS), "0.025"))


def demag(c0):
    """磁場を少しずつ下げる。(C_B + C_0) dT = −T (∂M/∂T)_B dB を追う（N k_B = 1、B は k_B·1K/μ を単位）。"""
    f = lambda b, y: [(b / y[0]) / cosh(b / y[0]) ** 2 / ((b / y[0]) ** 2 / cosh(b / y[0]) ** 2 + c0)]  # noqa: E731
    return solve_ivp(f, (x3, 0), [1.0], rtol=1e-9, atol=1e-12, max_step=0.01).y[0, -1]


check("標準2(2) 熱の式を小さな刻みで追っても 0.69 K、0.025 K", close(demag(1.0), exp(-dS), 1e-4) and close(demag(0.1), exp(-10 * dS), 1e-3))
check("標準2(3) 図1：S_i = 0.325、操作2の道 T = exp(−(S − S_i)) の終わりは 0.6921", shown(S(x3), "0.325") and shown(exp(-(ln(2) - S(x3))), "0.6921") and shown(ln(2), "0.693"))
check("標準2 確かめ 0.879 − 0.511 = 0.368", shown(x3 * 0.8, "0.879") and shown(ln(5 / 3), "0.511") and shown(0.879 - 0.511, "0.368"))
check("標準2 確かめ C_0 → ∞ で 1、C_0 → 0 で 0", close(exp(-dS / 1e9), 1) and exp(-dS / 1e-3) < 1e-100)
check("標準2 誤り 1 − 0.368 = 0.63 K、1 − 3.68 → −2.7 K", shown(1 - dS, "0.63") and shown(1 - 10 * dS, "-2.7"))
check("標準2 誤り 離したまま磁場を強めると温度が上がる（0.69 K、磁場0から B_i で 1.0 K にもどる）", close(brentq(lambda t: S(x3 / t) + ln(t) - (ln(2) + ln(exp(-dS))), 0.5, 2), 1.0))


# ── 標準3　遠くまで届く相互作用なら、1次元でもそろうか ──────────
def straddle(n, r):
    """長さ n の鎖で、真ん中の境をまたぐ距離 r の組を直接数える。"""
    return sum(1 for i in range(n) if i + r < n and i < n // 2 <= i + r)


check("標準3(1) 境をまたぐ組は r 組（r ≤ N/2）、その先は N − r 組（直接数える）",
      all(straddle(40, r) == (r if r <= 20 else 40 - r) for r in range(1, 40)))


def wall(s, n):
    r = np.arange(1, n)
    return float((np.where(r <= n // 2, r, n - r) * r ** (-float(s))).sum())


half = lambda s, n: float((np.arange(1, n // 2 + 1) ** (1.0 - s)).sum())  # noqa: E731
check("標準3(1) s = 3：π²/6 = 1.645、2J × 1.645 → 3.3J", shown(pi**2 / 6, "1.645") and shown(2 * 1.645, "3.3") and close(half(3, 10**6), pi**2 / 6, 1e-5) and close(wall(3, 10**6), pi**2 / 6, 1e-4))
check("標準3(1) s = 2：和は ln(N/2) に近い（N が大きいほど比が1に近づく）", 1 < half(2, 10**6) / ln(10**6 / 2) < half(2, 10**3) / ln(10**3 / 2) < 1.1)
check("標準3(1) s = 1.5：和は 2√(N/2) に近く、ΔE ≈ 2√2 J√N", close(half(1.5, 10**6), 2 * sqrt(10**6 / 2), 2e-3) and close(2 * 2 * sqrt(0.5), 2 * sqrt(2)))
check("標準3(1) r > N/2 の組を入れても、s = 1.5 の増え方は √N、s = 2 は ln N、s = 3 は一定",
      close(wall(1.5, 4 * 10**6) / wall(1.5, 10**6), 2, 2e-3) and close(wall(2, 2 * 10**5) - wall(2, 10**5), ln(2), 1e-4) and close(wall(3, 2 * 10**5), wall(3, 10**5), 1e-4))
dF = lambda s, n, t: 2 * wall(s, n) - t * ln(n)  # noqa: E731  J = 1
check("標準3(2) ΔF の符号：s = 3 は T = 0.5 でも大きな N で負、s = 1.5 は T = 5 でも大きな N で正",
      dF(3, 10**7, 0.5) < 0 and dF(1.5, 10**6, 5) > 0)
slope2 = lambda t: dF(2, 2 * 10**6, t) - dF(2, 10**6, t)  # noqa: E731
check("標準3(2) s = 2：N を増やしたときの ΔF の増減は kT = 2J で入れかわる", slope2(1.95) > 0 > slope2(2.05))
check("標準3 確かめ N = 1000 で 7.10、2000 で 7.79、差 0.69（ln2 = 0.693）", shown(wall(2, 1000), "7.10") and shown(wall(2, 2000), "7.79") and shown(wall(2, 2000) - wall(2, 1000), "0.69") and shown(ln(2), "0.693"))
check("標準3 確かめ s → ∞ で ΔE → 2J", close(2 * wall(60, 1000), 2))
check("標準3 誤り 1組ずつ数えると s = 1.5 でも収束する（Σ1/r^1.5 → 2.612）", close(sum(r**-1.5 for r in range(1, 200001)) + 2 / sqrt(200000.5), 2.6123753, 1e-6))

# ── 標準4　鎖の分子がほどける ─────────────────────────
s, e, lam = sp.symbols("s e lam", positive=True)
Dd = sp.sqrt((s - 1) ** 2 + 4 * e * s)
l1 = (1 + s + Dd) / 2
M = sp.Matrix([[s, 1], [e * s, 1]])
check("標準4(1) 固有方程式 λ² − (1+s)λ + s(1−η) = 0", zero(sp.expand((M - lam * sp.eye(2)).det() - (lam**2 - (1 + s) * lam + s * (1 - e)))))
check("標準4(1) λ1 が解、根号の中は (s−1)² + 4ηs", zero(sp.expand((M - l1 * sp.eye(2)).det())) and zero((1 + s) ** 2 - 4 * s * (1 - e) - (s - 1) ** 2 - 4 * e * s))


def weight(cs, s_, e_):
    """並び方（1 = 巻いた、0 = ほどけた。左端の前はほどけたとみる）の重みを、規則どおりに数える。"""
    return s_ ** sum(cs) * e_ ** sum(1 for i, k in enumerate(cs) if k and (i == 0 or not cs[i - 1]))


check("標準4 問題文の例「ほ巻巻ほ巻」の重みは η²s³", close(weight((0, 1, 1, 0, 1), 1.3, 0.2), 0.2**2 * 1.3**3))
Mn = np.array([[1.2, 1.0], [0.05 * 1.2, 1.0]])
Zall = sum(weight(cs, 1.2, 0.05) for cs in itertools.product((0, 1), repeat=12))
check("標準4(1) 行列で数えた Z と、12単位の全配置の和が一致", close(np.array([0.0, 1.0]) @ np.linalg.matrix_power(Mn, 12) @ np.ones(2), Zall, 1e-10))
th = s / l1 * sp.diff(l1, s)
thS = (1 + (s - 1) / Dd) / 2
check("標準4(2) θ = (1/2)[1 + (s−1)/D]（3点で数値で一致）", all(abs(sp.N((th - thS).subs({s: a, e: b}))) < 1e-12 for a, b in ((0.7, 0.02), (1.3, 0.1), (1.01, 1e-4))))
Ds = sp.symbols("Ds", positive=True)
check("標準4(2) 分子の整理 2s(D+s−1+2η) = (D+s−1)(D+s+1)", zero(sp.expand((2 * s * (Dd + s - 1 + 2 * e) - (Dd + s - 1) * (Dd + s + 1)))))
check("標準4(2) s = 1 で 1/2、傾き 1/(4√η)、η = 1e−4 で 25", zero(thS.subs(s, 1) - Q(1, 2)) and zero(sp.diff(thS, s).subs(s, 1) - 1 / (4 * sp.sqrt(e))) and close(1 / (4 * sqrt(1e-4)), 25))
f4 = lambda x, y=1e-4: 0.5 * (1 + (x - 1) / sqrt((x - 1) ** 2 + 4 * y * x))  # noqa: E731
lo, hi = brentq(lambda x: f4(x) - 0.1, 0.5, 1.5), brentq(lambda x: f4(x) - 0.9, 0.5, 1.5)
check("標準4(2) 近似 (1.6/0.6)√η = 0.027 → 0.973 と 1.027", shown(1.6 / 0.6 * 0.01, "0.027") and close(sqrt(2.56 / 0.36), 1.6 / 0.6))
check("標準4 確かめ 近似しないと 0.974 と 1.027、ずれは 0.001 より小さい", shown(lo, "0.974") and shown(hi, "1.027") and abs(lo - (1 - 1.6 / 0.6 * 0.01)) < 0.001 and abs(hi - (1 + 1.6 / 0.6 * 0.01)) < 0.001)
nu4 = e / l1 * sp.diff(l1, e)
check("標準4(3) 区間の数は (η/λ1)(s/D)、s = 1 の平均の長さは 1 + 1/√η、η = 1e−4 で 101",
      zero(nu4 - e / l1 * s / Dd) and zero(sp.simplify((thS / nu4).subs(s, 1) - 1 - 1 / sp.sqrt(e))) and close(1 + 1 / sqrt(1e-4), 101))
rng = np.random.default_rng(37)


def chain_mean(s_, e_, n, steps=400000):
    """転送行列から作った確率で1本の長い鎖を順に作り、巻いた割合と区間の平均の長さを数える。"""
    m = np.array([[s_, 1.0], [e_ * s_, 1.0]])
    w, v = np.linalg.eig(m)
    k = int(np.argmax(w.real))
    vr = np.abs(v[:, k].real)
    p = m * vr[None, :] / (w[k].real * vr[:, None])
    u = rng.random(n)
    st, wound, starts = 1, 0, 0
    for t in u:
        nx = 0 if t < p[st, 0] else 1
        wound += nx == 0
        starts += st == 1 and nx == 0
        st = nx
    return wound / n, wound / starts


w4, l4 = chain_mean(1.0, 0.04, 400000)
check("標準4(3) 乱数で作った長い鎖（η = 0.04、s = 1）で、割合 1/2、区間の長さ 1 + 1/0.2 = 6（3% 以内）", close(w4, 0.5, 0.03) and close(l4, 6, 0.03))
b, J, h = sp.symbols("b J h", positive=True)
Ti = sp.Matrix([[sp.exp(b * (J + h)), sp.exp(-b * J)], [sp.exp(-b * J), sp.exp(b * (J - h))]]) / sp.exp(b * (J - h))
check("標準4(4) 右下で割った行列の和と行列式が、s = e^(2βh)、η = e^(−4βJ) の (1) と同じ",
      zero(sp.expand(sp.simplify(Ti.trace() - 1 - sp.exp(2 * b * h)))) and zero(sp.simplify(sp.expand(Ti.det() - sp.exp(2 * b * h) * (1 - sp.exp(-4 * b * J))))))
check("標準4(4) 対応する磁化 (1+m)/2 が θ と一致", all(close(0.5 * (1 + sinh(0.5 * ln(p)) / sqrt(sinh(0.5 * ln(p)) ** 2 + r)), f4(p, r), 1e-10) for p, r in ((0.6, 0.01), (1.4, 1e-3))))
check("標準4(4) η = 0 なら D = |s−1| で θ は 0 か 1", close(f4(0.99, 0.0), 0) and close(f4(1.01, 0.0), 1))
check("標準4 確かめ η = 1 で θ = s/(1+s)、長さ 2", close(f4(1.7, 1.0), 1.7 / 2.7) and 1 + 1 / sqrt(1) == 2)
check("標準4 誤り 行列を転置しても固有値は同じ、s をかけ忘れると η = 1 で 1/(1+s)", zero(sp.expand((M - lam * sp.eye(2)).det() - (M.T - lam * sp.eye(2)).det())) and all(close(sp.N((sp.diff(l1, s) / l1).subs({e: 1, s: v})), 1 / (1 + v)) for v in (0.5, 1.7, 3.0)))

# ── 標準5　1% のつながりで、鎖の束はそろうか ──────────────────
exact = lambda x, K: sinh(x) / sqrt(sinh(x) ** 2 + exp(-4 * K))  # noqa: E731


def m_bundle(t, jp, zp=4):
    """自己無撞着方程式 m = exact(z'J'm/kT) の正の解（なければ0）。J = 1。くり返し代入。"""
    m = 1.0
    for _ in range(20000):
        m = exact(zp * jp * m / t, 1 / t)
    return m


check("標準5(2) 傾き e^(2βJ)βz'J'（数値微分）", close(exact(1e-6, 1 / 0.7) / 1e-6, exp(2 / 0.7), 1e-6))
xx, kk = sp.symbols("xx kk", positive=True)
ser = sp.series(sp.sinh(xx) / sp.sqrt(sp.sinh(xx) ** 2 + sp.exp(-4 * kk)), xx, 0, 4).removeO()
check("標準5(2) 原点で傾きがいちばん大きい（3次の項が負、K > 0）", all(float(ser.coeff(xx, 3).subs(kk, v)) < 0 for v in (0.01, 0.3, 1.4)))
check("標準5(2) 与えた値 e^(−2/0.70) = 0.0574、e^(−2/0.43) = 0.00955", shown(exp(-2 / 0.70), "0.0574") and shown(exp(-2 / 0.43), "0.00955"))
check("標準5(2) J' = 0.010J と 0.0010J", shown(0.70 / 4 * 0.0574, "0.010") and shown(0.43 / 4 * 0.00955, "0.0010"))
tc = lambda jp: brentq(lambda t: t - 4 * jp * exp(2 / t), 0.05, 5)  # noqa: E731
check("標準5(2) 逆に解いても 0.70、0.43、比は 0.61", shown(tc(0.010), "0.70") and shown(tc(0.0010), "0.43") and shown(0.43 / 0.70, "0.61") and shown(tc(0.001) / tc(0.01), "0.61"))
check("標準5(2) 自己無撞着方程式を解くと、T_c の 2% 下では m > 0、2% 上では0", m_bundle(0.98 * tc(0.010), 0.010) > 0.05 and m_bundle(1.02 * tc(0.010), 0.010) < 1e-6)
xi5 = -1 / ln(tanh(1 / 0.70))
check("標準5(3)・確かめ 2ξ ≈ 1/0.0574 → 17（17.4）、ξ = 8.7、2ξ = 17.4", shown(1 / 0.0574, "17") and shown(1 / 0.0574, "17.4") and shown(xi5, "8.7") and shown(2 * xi5, "17.4"))
check("標準5(3) J' → 0 で T_c → 0", tc(1e-3) > tc(1e-6) > tc(1e-12) and tc(1e-12) < 0.09)
check("標準5(4) T_c のすぐ下の m は (T_c − T)^(1/2)", close(m_bundle(tc(0.01) * (1 - 4e-4), 0.01) / m_bundle(tc(0.01) * (1 - 1e-4), 0.01), 2, 0.02))
check("標準5 確かめ J = 0 で kT_c = z'J'", close(exact(1e-6, 0) / 1e-6, 1))
check("標準5 誤り 2J + 4J' = 2.04J（0.70 の約3倍）、0.04J は 0.70J の 6%", close(2 + 4 * 0.01, 2.04) and shown(2.04 / 0.70, "3") and shown(0.04 / 0.70 * 100, "6"))
check("標準5 図2 の点と曲線（u = 1.07 で J'/J = 0.041）", shown(0.70 / 4 * exp(-2 / 0.70), "0.01005") and shown(0.43 / 4 * exp(-2 / 0.43), "0.001027") and shown(1.07 / 4 * exp(-2 / 1.07), "0.041"))


# ── 標準6　互い違いにそろう磁石に、磁場をかける ─────────────────
def two(tq, hw, hb, m0=(0.9, -0.7)):
    """2つの自己無撞着方程式（T_c を単位、z|J| = 1）を近似なしで解く。"""
    g = lambda v: [v[0] - tanh((hw - v[1]) / tq), v[1] - tanh((hb - v[0]) / tq)]  # noqa: E731
    return fsolve(g, m0, xtol=1e-12)


tq = 0.80 / ln(3)
check("標準6(1) T < T_c では m_白 = −m_黒 ≠ 0、T > T_c では0", close(sum(two(0.9, 0, 0)), 0, abs_=1e-9) and two(0.9, 0, 0)[0] > 0.4 and abs(two(1.1, 0, 0)[0]) < 1e-6)
check("標準6(1) m_s は強磁性の式 m = tanh(m T_c/T) の解", close(two(0.9, 0, 0)[0], brentq(lambda m: m - tanh(m / 0.9), 0.1, 1), 1e-8))
check("標準6(2) T > T_c：χ = 1/[k(T + T_c)]（T = 1.5T_c で 0.4）で、影響し合わないときの 1/(kT) より小さい", close(sum(two(1.5, 1e-5, 1e-5, (0, 0))) / 2e-5, 0.4, 1e-5) and 0.4 < 1 / 1.5)
check("標準6(2) m_s = 0.80 は T = 0.728T_c（0.80/1.099）", shown(0.80 / 1.099, "0.728") and shown(tq, "0.728") and close(tanh(ln(3)), 0.8))
chi6 = lambda m: (1 - m * m) / (m / math.atanh(m) + 1 - m * m)  # noqa: E731
check("標準6(2) 0.36/(0.728+0.36) → 0.33、近似なしの解とも一致", shown(0.36 / (0.728 + 0.36), "0.33") and close(sum(two(tq, 1e-5, 1e-5)) / 2e-5, chi6(0.8), 1e-4))
check("標準6(2) T_c で 0.5、T → 0 で 0、式の2つの書き方が一致", close(chi6(1e-5), 0.5) and chi6(1 - 1e-12) < 1e-10 and close(chi6(0.8), (1 - 0.64) / (tq + (1 - 0.64))))
check("標準6(2) 交点での傾き (1 − m_s²)T_c/T は1より小さい", all((1 - m * m) * math.atanh(m) / m < 1 for m in np.linspace(0.01, 0.999, 200)))
check("標準6(2) T_c で折れ曲がる（下の傾き +1/2、上の傾き −1/4）", close((0.5 - chi6(0.03)) / (1 - 0.03 / math.atanh(0.03)), 0.5, 0.01) and close((1 / 2.001 - 0.5) / 0.001, -0.25, 0.01))
check("標準6(3) 色で符号を変えた磁場：m_s/h' = 1/[k(T − T_c)]（T = 1.5T_c で 2）", close((lambda v: (v[0] - v[1]) / 2 / 1e-6)(two(1.5, 1e-6, -1e-6, (0, 0))), 2, 1e-4))


def two2(TK, h, zJ, z2J2, m0):
    '''同じ色どうしの相互作用も入れた2つの式（K を単位）を、代入のくり返しで近似なしに解く。'''
    a, b_ = m0
    for _ in range(200000):
        a, b_, old = tanh((h - zJ * b_ + z2J2 * a) / TK), tanh((h - zJ * a + z2J2 * b_) / TK), a
        if abs(a - old) < 1e-15:
            break
    return a, b_


check("標準6(4) 90 K と 30 K：和 120 K の上では互い違いの解が消え、下では残る", abs(two2(121, 0, 90, 30, (0.9, -0.9))[0]) < 1e-6 < 0.1 < two2(119, 0, 90, 30, (0.9, -0.9))[0])
ix = [1e-4 / (sum(two2(t, 1e-4, 90, 30, (0, 0))) / 2) for t in (150, 200, 300)]
check("標準6(4) 1/χ は傾き k_B の直線で、横軸と −60 K で交わる", close(ix[1] - ix[0], 50, 1e-5) and close(ix[2] - ix[1], 100, 1e-5) and close(150 - ix[0], -60, 1e-5))
check("標準6(4) (120 + 60)/2 = 90、(120 − 60)/2 = 30。J_2 = 0 なら θ = T_c", close((120 + 60) / 2, 90) and close((120 - 60) / 2, 30) and close(150 - 1e-4 / (sum(two2(150, 1e-4, 120, 0, (0, 0))) / 2), -120, 1e-5))
v6 = two(0.728, 0.010, 0.010)
check("標準6 確かめ h = 0.010 で m = 0.0033、割ると 0.33", shown(sum(v6) / 2, "0.0033") and shown(sum(v6) / 2 / 0.010, "0.33"))
check("標準6 図2 の点 (0.7282, 0.3308)", shown(tq, "0.7282") and shown(chi6(0.8), "0.3308"))
check("標準6 誤り 1つの平均だけだと h = 0 の解は0だけ、χ(T > T_c) は同じ", all(abs(brentq(lambda m: m - tanh(-m / t), -1, 1)) < 1e-9 for t in (0.3, 0.7, 1.5)) and close(brentq(lambda m: m - tanh((1e-6 - m) / 1.5), 0, 1) / 1e-6, 0.4, 1e-5))
check("標準6 誤り 低温に 1/[k(T + T_c)] を使うと 1/(kT_c) で、T_c での 1/(2kT_c) より大きい", close(1 / (0 + 1), 1) and close(chi6(1e-5), 0.5))

# ── 標準7　4つの向きのどれを選ぶか ─────────────────────────
a7, b7, w7, mx, my, ph, m7 = sp.symbols("a b w mx my ph m", real=True)
f7 = a7 * (mx**2 + my**2) + b7 * (mx**2 + my**2) ** 2 + w7 * mx**2 * my**2
ops = (lambda i, j: ((-1) ** i, i, j), lambda i, j: ((-1) ** j, i, j), lambda i, j: (1, j, i))
mons = [(i, j) for i in range(5) for j in range(5) if 0 < i + j <= 4]
rows = []
for op in ops:
    for k, (i, j) in enumerate(mons):
        row = [0] * len(mons)
        row[k] += 1
        sg, i2, j2 = op(i, j)
        row[mons.index((i2, j2))] -= sg
        rows.append(row)
null = sp.Matrix(rows).nullspace()
span = sp.Matrix([[sp.Poly(sp.expand(g), mx, my).coeff_monomial(mx**i * my**j) for i, j in mons] for g in (mx**2 + my**2, (mx**2 + my**2) ** 2, mx**2 * my**2)])
check("標準7(1) 3つの操作で変わらない4次までの多項式は3つだけで、a・b・w の項と同じ空間", len(null) == 3 and sp.Matrix([list(v) for v in null]).col_join(span).rank() == 3)
check("標準7(2) f = a m² + [b + (w/4)sin²2φ] m⁴", zero(f7.subs({mx: m7 * sp.cos(ph), my: m7 * sp.sin(ph)}) - (a7 * m7**2 + (b7 + w7 / 4 * sp.sin(2 * ph) ** 2) * m7**4)))
gr = np.linspace(-1.5, 1.5, 601)
GX, GY = np.meshgrid(gr, gr)
F7 = lambda p, w_: -(p[0] ** 2 + p[1] ** 2) + (p[0] ** 2 + p[1] ** 2) ** 2 + w_ * p[0] ** 2 * p[1] ** 2  # noqa: E731
for w_, axis, m2, dep in ((2.0, True, 0.5, -0.25), (-2.0, False, 1.0, -0.5)):
    v = F7((GX, GY), w_)
    i = np.unravel_index(np.argmin(v), v.shape)
    px, py = abs(GX[i]), abs(GY[i])
    check(f"標準7(2) a = −1、b = 1、w = {w_:+.0f}：格子の上の最小は{'軸' if axis else '斜め'}の向き、m0² = {m2}、深さ {dep}",
          (min(px, py) < 0.01 if axis else abs(px - py) < 0.01) and close(px**2 + py**2, m2, 0.02) and close(v[i], dep, 1e-3))
check("標準7(2) w = −4b では、斜めの向きに m を大きくすると下がり続ける", F7((10, 10), -4.0) < F7((5, 5), -4.0) < F7((1, 1), -4.0) < 0)
H = lambda hx, hy, w_: (lambda p: [-2 * p[0] + 4 * p[0] * (p[0] ** 2 + p[1] ** 2) + 2 * w_ * p[0] * p[1] ** 2 - hx, -2 * p[1] + 4 * p[1] * (p[0] ** 2 + p[1] ** 2) + 2 * w_ * p[1] * p[0] ** 2 - hy])  # noqa: E731
sol7 = lambda hx, hy, w_: fsolve(H(hx, hy, w_), (sqrt(0.5), 0.0), xtol=1e-12)  # noqa: E731
check("標準7(3) χ_x = 1/(4|a|)、χ_y = 1/(2w m0²) = b/(w|a|)（弱い磁場の解を直接求める）",
      close((sol7(1e-6, 0, 2.0)[0] - sqrt(0.5)) / 1e-6, 0.25, 1e-3) and close(sol7(0, 1e-6, 2.0)[1] / 1e-6, 0.5, 1e-4) and close(sol7(0, 1e-7, 0.02)[1] / 1e-7, 50, 1e-3))
check("標準7(3) a + 2b m0² = 0、2a + 12b m0² = −4a", zero((a7 + 2 * b7 * m7**2).subs(m7**2, -a7 / (2 * b7))) and zero(2 * a7 + 12 * b7 * (-a7 / (2 * b7)) + 4 * a7))
check("標準7 確かめ w = 2 で軸 −0.25・斜め −1/6 = −0.17、w = −2 で −0.25 と −0.50", close(-1 / 4, F7((sqrt(0.5), 0), 2.0)) and shown(-1 / (4 * 1.5), "-0.17") and close(-1 / (4 * 0.5), -0.5))
check("標準7 誤り w = −2 で m0² = 0.5 とすると −0.375、w = 4b で χ が等しい", close(F7((0.5, 0.5), -2.0), -0.375) and close(1 / (2 * 4 * 0.5), 0.25))

# ── 標準8　伸び縮みできる磁石 ──────────────────────────
a8, b8, g8, la, ka, v0, P, m8, e8 = sp.symbols("a8 b8 g8 la ka v0 P m8 e8", positive=True)
F8 = a8 * m8**2 + b8 * m8**4 + g8 * m8**6 - la * e8 * m8**2 + ka * e8**2 / 2 + P * v0 * e8
es = sp.solve(sp.diff(F8, e8), e8)[0]
eff = sp.expand(F8.subs(e8, es))
check("標準8(1) e = (λm² − Pv0)/κ", zero(es - (la * m8**2 - P * v0) / ka))
check("標準8(1) m² の係数に λPv0/κ、m⁴ の係数に −λ²/(2κ)、定数 −(Pv0)²/(2κ)",
      zero(eff.coeff(m8, 2) - a8 - la * P * v0 / ka) and zero(eff.coeff(m8, 4) - b8 + la**2 / (2 * ka)) and zero(eff.coeff(m8, 0) + (P * v0) ** 2 / (2 * ka)))
A0, B0, G0, LA, KA, V0 = 1.0e-23, 3.0e-21, 1.0e-20, 2.0e-19, 4.0e-18, 2.0e-29
bp = B0 - LA**2 / (2 * KA)
check("標準8(3) b' = −2.0e−21 J、λ² > 2κb", close(bp, -2.0e-21) and LA**2 > 2 * KA * B0)
check("標準8(3) 10 K、m1² = 0.10、m1 → 0.32、Δe = 5.0e−3（0.50%）", close(bp**2 / (4 * A0 * G0), 10) and close(-bp / (2 * G0), 0.10) and shown(sqrt(0.1), "0.32") and close(LA * 0.10 / KA, 5.0e-3))


def ground(dT, press=0.0, clamp=False):
    """m と e の両方について f を直接最小にする（e = 0 に固定することもできる）。m の値を返す。"""
    ms = np.linspace(0, 0.6, 60001)
    es_ = 0 * ms if clamp else (LA * ms**2 - press * V0) / KA
    fs = A0 * dT * ms**2 + B0 * ms**4 + G0 * ms**6 - LA * es_ * ms**2 + KA * es_**2 / 2 + press * V0 * es_
    return ms[int(np.argmin(fs))]


check("標準8(2)(3) 圧力0：+10.1 K で m = 0、+9.9 K で m ≈ 0.32（とぶ）", ground(10.1) == 0 and close(ground(9.9), 0.317, 0.01))
check("標準8(2) 体積を固定：0 K より上で0、−0.1 K で小さく、続けて立ち上がる", ground(0.1, clamp=True) == 0 and ground(-0.1, clamp=True) < 0.02 and close(ground(-0.4, clamp=True) / ground(-0.1, clamp=True), 2, 0.02))
check("標準8(4) −λv0/(κa0) = −1.0e−7 K/Pa、Δv/Δs も同じ、Δv = 1.0e−31、Δs = −1.0e−24", close(-LA * V0 / (KA * A0), -1.0e-7) and close(V0 * 5.0e-3, 1.0e-31) and close(-A0 * 0.1, -1.0e-24) and close(1.0e-31 / -1.0e-24, -1.0e-7))
check("標準8(4) 1.0e8 Pa で転移は T0 + 0 K（直接の最小：+0.1 K で0、−0.1 K でとぶ）", ground(0.1, 1.0e8) == 0 and ground(-0.1, 1.0e8) > 0.3)
check("標準8(4) 1.0e8 Pa はおよそ1000気圧", shown(1.0e8 / 1.013e5 / 1000, "1"))
check("標準8 確かめ 10 + 30 + 10 − 100 + 50 = 0（1e−24 J）", close(A0 * 10 * 0.1 / 1e-24, 10) and close(B0 * 0.01 / 1e-24, 30) and close(G0 * 0.001 / 1e-24, 10) and close(LA * 5e-3 * 0.1 / 1e-24, 100) and close(KA * 25e-6 / 2 / 1e-24, 50))
bw = B0 - LA**2 / KA
check("標準8 誤り κe²/2 を忘れると b' = −7.0e−21、約 120 K、m1² = 0.35", close(bw, -7.0e-21) and shown(bw**2 / (4 * A0 * G0), "1.2e2") and close(-bw / (2 * G0), 0.35))
check("標準8 図1 の曲線：100m² − 2000m⁴ + 10000m⁶ は m² = 0.1 で0、体積固定は m > 0 で正", close(100 * 0.1 - 2000 * 0.01 + 10000 * 0.001, 0, abs_=1e-9) and min(100 * m**2 + 3000 * m**4 + 10000 * m**6 for m in np.linspace(0.01, 0.5, 50)) > 0)
check("標準8 もう一歩 λ → −λ で b' は同じ、圧力の効果は逆", close(B0 - (-LA) ** 2 / (2 * KA), bp) and -(-LA) * V0 / (KA * A0) > 0)


# ── 標準9　ばらばらのデータを、曲線に重ねる ─────────────────────
def landau(t, h_, a_=1.0, b_=0.7):
    r = np.roots([4 * b_, 0, 2 * a_ * t, -h_])
    r = [z.real for z in r if abs(z.imag) < 1e-9]
    return min(r, key=lambda m: a_ * t * m**2 + b_ * m**4 - h_ * m)


check("標準9(1) M = m/|t|^(1/2) は H = h/|t|^(3/2) と t の符号だけで決まる", all(close(landau(g * 0.04, 0.5 * 0.04**1.5) / 0.04**0.5, landau(g * 0.0025, 0.5 * 0.0025**1.5) / 0.0025**0.5, 1e-8) for g in (1, -1)))
check("標準9(1) ±2aM + 4bM³ = H を満たす", all(close(g * 2 * mm + 4 * 0.7 * mm**3, 0.5, 1e-7) for g in (1, -1) for mm in (landau(g * 0.04, 0.5 * 0.04**1.5) / 0.2,)))
check("標準9(1) H = 0：t > 0 で0、t < 0 で M² = a0Tc/(2b)", abs(landau(0.04, 1e-15)) < 1e-12 and close((landau(-0.04, 1e-12) / 0.2) ** 2, 1 / 1.4, 1e-6))
al, De, tt, hh = sp.symbols("al De tt hh", positive=True)
Phi = sp.Function("Phi")
z = sp.symbols("z", positive=True)
fs9 = tt ** (2 - al) * Phi(hh / tt**De)
P1 = sp.Function("P1")
test = {Phi: sp.Lambda(z, -sp.sqrt(1 + z) - z**2)}
fx = tt ** (2 - al) * (-(1 + hh / tt**De) ** Q(1, 2) - (hh / tt**De) ** 2)
mex, cex = -sp.diff(fx, hh), -sp.diff(fx, hh, 2)
val = lambda ex, t_, al_=0.11, De_=1.56: float(ex.subs({hh: 0, tt: t_, al: al_, De: De_}))  # noqa: E731
check("標準9(2) 例の Φ で、h = 0 の m ∝ |t|^(2−α−Δ)、χ ∝ |t|^(2−α−2Δ)",
      close(ln(val(mex, 0.02) / val(mex, 0.01)) / ln(2), 2 - 0.11 - 1.56, 1e-9) and close(ln(val(cex, 0.02) / val(cex, 0.01)) / ln(2), 2 - 0.11 - 2 * 1.56, 1e-9))
be, ga = 2 - al - De, 2 * De - 2 + al
check("標準9(2) α + 2β + γ = 2、γ = Δ − β = β(δ − 1)（δ = Δ/β）", zero(al + 2 * be + ga - 2) and zero(ga - (De - be)) and zero(ga - be * (De / be - 1)))
check("標準9(2) |t|^β = h^(β/Δ) x^(−β/Δ)（x = h/|t|^Δ）", close(0.03**0.33, 0.7 ** (0.33 / 1.56) * (0.7 / 0.03**1.56) ** (-0.33 / 1.56)))
check("標準9(2) ランダウ理論でも t → 0 の m は h^(β/Δ) = h^(1/3)", close(landau(1e-12, 8e-3) / landau(1e-12, 1e-3), 2, 1e-6))
check("標準9(3) Δ = 0.326×4.79 = 1.56、4^1.56 = 8.7、4^0.326 = 1.57", shown(0.326 * 4.79, "1.56") and shown(4**1.56, "8.7") and shown(4**0.326, "1.57"))
check("標準9(3) 1/8.7 → 0.115、0.30/1.57 → 0.19", shown(1 / 8.7, "0.115") and shown(4**-1.56, "0.115") and shown(0.30 / 1.57, "0.19") and shown(0.30 / 4**0.326, "0.19"))
check("標準9 確かめ 平均場近似 Δ = 3/2、γ = 1、δ = 3。2次元 Δ = 15/8、γ = 7/4、δ = 15",
      [x.subs({al: 0, De: Q(3, 2)}) for x in (be, ga, De / be)] == [Q(1, 2), 1, 3] and [x.subs({al: 0, De: Q(15, 8)}) for x in (be, ga, De / be)] == [Q(1, 8), Q(7, 4), 15])
check("標準9 誤り 1/8 = 0.125、m = 0.30/2 = 0.15（0.19 より2割ほど小さい）", close(4**-1.5, 0.125) and close(0.30 / 2, 0.15) and shown((1 - 0.15 / (0.30 / 4**0.326)) * 10, "2"))
check("標準9 図1 の左の曲線の右端は h = 0.12、右の曲線の右端は H = 3", all(close(t * m + m**3, 0.12, 2e-3) for t, m in ((-0.16, 0.6), (-0.04, 0.5202), (0.04, 0.4662), (0.16, 0.3872))) and close(1.6717**3 - 1.6717, 3, 1e-3) and close(1.2134**3 + 1.2134, 3, 1e-3))

# ── 標準10　散らばる光の向きから、相関長を測る ────────────────────
q0, x0 = 1.3, 0.8
rad = quad(lambda r: exp(-r / x0) * math.sin(q0 * r), 0, 60, limit=400)[0]
check("標準10(1) ∫e^(−r/ξ) sin(qr) dr = q/(q² + 1/ξ²)", close(rad, q0 / (q0**2 + x0**-2)))
ang = lambda r: quad(lambda t: math.cos(q0 * r * math.cos(t)) * math.sin(t), 0, pi)[0]  # noqa: E731
check("標準10(1) 角の積分 2 sin(qr)/(qr)", all(close(ang(r), 2 * math.sin(q0 * r) / (q0 * r), 1e-8) for r in (0.3, 1.7, 4.0)))
full = quad(lambda r: 2 * pi * r * r * exp(-r / x0) / r * ang(r), 1e-9, 30, limit=200)[0]
check("標準10(1) 全体の積分 4πA/(q² + 1/ξ²)（角と r の2重の数値積分）、q → 0 で 4πAξ²", close(full, 4 * pi / (q0**2 + x0**-2), 1e-5) and close(4 * pi / (1e-12 + x0**-2), 4 * pi * x0**2))
s1, s2, s3 = (1.25 - 1.00) / 1e14, (2.00 - 1.25) / 3e14, (2.00 - 1.00) / 4e14
check("標準10(2) どの2点からも傾き 2.5e−15 m²、ξ = 5.0e−8 m、横軸との交点 −1/ξ² = −4e14", close(s1, 2.5e-15) and close(s2, s1) and close(s3, s1) and close(sqrt(s1), 5.0e-8) and close(-1 / s1, -4e14))
check("標準10(3) 700/450 = 1.556、4乗 5.9、2乗 2.4", shown(700 / 450, "1.556") and shown(1.556**4, "5.9") and shown(1.556**2, "2.4") and shown((700 / 450) ** 4, "5.9") and shown((700 / 450) ** 2, "2.4"))
inten = lambda k, th_, xi: k**4 / ((2 * k * math.sin(th_ / 2)) ** 2 + xi**-2)  # noqa: E731
k1, k2 = 2 * pi / 450e-9, 2 * pi / 700e-9
check("標準10(3) もとの式で ξ = 1 nm なら 5.9、ξ = 10 μm なら 2.4（θ = 90°）", shown(inten(k1, pi / 2, 1e-9) / inten(k2, pi / 2, 1e-9), "5.9") and shown(inten(k1, pi / 2, 1e-5) / inten(k2, pi / 2, 1e-5), "2.4"))
check("標準10(3) ξ が長いと前（30°）が後ろ（150°）より強い", inten(k1, pi / 6, 1e-5) > 10 * inten(k1, 5 * pi / 6, 1e-5))
kk0 = 2 * pi / 500e-9
check("標準10 確かめ 2k → 2.5e7 /m、q²ξ² → 1.6、強さ → 0.4", shown(2 * kk0, "2.5e7") and shown((2 * kk0 * 5e-8) ** 2, "1.6") and shown(1 / (1 + (2 * kk0 * 5e-8) ** 2), "0.4"))
check("標準10 (2) の q = 2.0e7 /m は、液体の中の波長 500 nm の 2k より小さい（測れる範囲）", 2.0e7 < 2 * kk0)
check("標準10 誤り q に対する傾きは 0.25 と 0.75", close((1.25 - 1.00) / 1, 0.25) and close((2.00 - 1.25) / 1, 0.75))

sys.exit(0 if ok_all else 1)
