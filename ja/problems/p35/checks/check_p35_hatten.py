#!/usr/bin/env python3
"""問題集 第35巻「統計力学Ⅰ」発展1〜5・総合1 の検算（丙）。
問題文で与えた値・小問の答え・解説の途中の数・確かめ・よくある誤りの値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数え上げ・乱数の抜き取り・小さな刻みで運動を追う計算・数値積分・数値での最大化で確かめる。
≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p35/checks/check_p35_hatten.py   （各行が OK なら合格）"""
import itertools
import math
import random
import sys
from math import comb, exp, lgamma, log, pi, sqrt

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize, minimize_scalar

random.seed(35)
rng = np.random.default_rng(3535)
ok_all = True
kB, R, NA = 1.381e-23, 8.314, 6.022e23
h0 = 6.626e-34


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(a - b) <= max(abs_, rel * abs(b))


def sig(x, n):
    """有効数字 n 桁に四捨五入した値。"""
    return float(f"{x:.{n - 1}e}")


def is_(x, shown, n):
    """丸める前の値 x を有効数字 n 桁に四捨五入すると、本文の値 shown になるか。"""
    return close(sig(x, n), shown, 1e-9)


def s(x):
    return 0.0 if x <= 0 or x >= 1 else -x * log(x) - (1 - x) * log(1 - x)


def lnC(n, r):
    return lgamma(n + 1) - lgamma(r + 1) - lgamma(n - r + 1)


def xT(t):
    """k_B T/ε = t のとき、上の準位にいる割合。"""
    return 1 / (exp(1 / t) + 1)


# ══ 発展1　水銀の蒸気から、プランク定数を読む ═══════════════════════
T, m, P, SL, Lam = 298.15, 3.33e-25, 0.260, 75.90, 6.140e4
check("発展1 与えた値 e^(−10) = 4.54×10⁻⁵、e^(−0.47) = 0.625、15.8^(1/3) = 2.51、2^(1/3) = 1.26",
      is_(exp(-10), 4.54e-5, 3) and is_(exp(-0.47), 0.625, 3) and is_(15.8 ** (1 / 3), 2.51, 3) and is_(2 ** (1 / 3), 1.26, 3))
check("発展1 与えた値 222^(1/3) ≈ 6.05（222 に丸める前の 221.5… で 6.05）", abs(222 ** (1 / 3) - 6.05) < 0.006 and is_((NA / math.e * 1e-21) ** (1 / 3), 6.05, 3))
Pp, mm, kk, TT, hh, SS, RR = sp.symbols("P m k T h S R", positive=True)
hform = sp.sqrt(2 * sp.pi * mm * kk * TT) * (kk * TT / Pp) ** sp.Rational(1, 3) * sp.exp(sp.Rational(5, 6) - SS / (3 * RR))
ST = RR * (sp.log(kk * TT / Pp * (2 * sp.pi * mm * kk * TT / hform**2) ** sp.Rational(3, 2)) + sp.Rational(5, 2))
check("発展1 (1) h の式をサッカー-テトロードの式に戻すと S_気 になる", sp.simplify(sp.expand_log(ST, force=True) - SS) == 0)


def S_count(h, T=T, P=P, m=m, k=kB, R=R):
    return R * (log(k * T / P * (2 * pi * m * k * T / h**2) ** 1.5) + 2.5)


def h_from(SL=SL, Lam=Lam, P=P, shift=0.0):
    """熱の道 = 数える道（＋ shift·R）を、二分法で h について解く（式を使わない）。"""
    Sg = SL + Lam / T
    return exp(brentq(lambda lh: S_count(exp(lh), P=P) + shift * R - Sg, -120, 20, xtol=1e-14))


h = h_from()
Sg = SL + Lam / T
check("発展1 (2) Λ/T = 205.9、S_気 = 281.8 J/(mol·K)、3R = 24.94", is_(Lam / T, 205.9, 4) and is_(Sg, 281.8, 4) and is_(3 * R, 24.94, 4))
check("発展1 (2) 指数 5/6 − S_気/(3R) = −10.47（11.30 を引く）、e^(−10.47) = 2.84×10⁻⁵", is_(5 / 6 - Sg / (3 * R), -10.47, 4) and is_(Sg / (3 * R), 11.30, 4) and is_(4.54e-5 * 0.625, 2.84e-5, 3) and is_(exp(-10.47), 2.84e-5, 3))
check("発展1 (2) k_B T = 4.118×10⁻²¹ J、2πm k_B T = 8.62×10⁻⁴⁵、その平方根 9.28×10⁻²³、k_B T/P = 1.58×10⁻²⁰、3乗根 2.51×10⁻⁷",
      abs(kB * T - 4.118e-21) < 1e-24 and is_(2 * pi * m * kB * T, 8.62e-45, 3) and is_(sqrt(2 * pi * m * kB * T), 9.28e-23, 3) and is_(kB * T / P, 1.58e-20, 3) and is_((kB * T / P) ** (1 / 3), 2.51e-7, 3))
check("発展1 (2) h = 6.6×10⁻³⁴ J·s（二分法で解いた値と、手で計算した積の両方）", is_(h, 6.6e-34, 2) and is_(9.28e-23 * 2.51e-7 * 2.84e-5, 6.6e-34, 2))
d1 = abs(h_from(SL=SL + 0.12) / h - 1)
d2 = abs(h_from(Lam=Lam + 40) / h - 1)
d3 = abs(h_from(P=P * 1.02) / h - 1)
check("発展1 (2) 測定値を1つずつずらして h を解き直すと 0.48%、0.54%、0.67%（0.0048、0.0054、0.0067）", abs(d1 - 0.0048) < 6e-5 and abs(d2 - 0.0054) < 6e-5 and abs(d3 - 0.0067) < 1.5e-4)
sam = [log(h_from(SL + 0.12 * a, Lam + 40 * b, P * (1 + 0.02 * c))) for a, b, c in rng.normal(size=(4000, 3))]
check("発展1 (2) 3つをまとめてゆらすと、h の相対的なばらつきは約 1.0%（√(0.0048² + 0.0054² + 0.0067²) = 0.010）", abs(np.std(sam) - 0.0098) < 0.0004 and abs(sqrt(0.0048**2 + 0.0054**2 + 0.0067**2) - 0.010) < 5e-4 and is_(sqrt((0.12 / R) ** 2 + (40 / (R * T)) ** 2 + 0.02**2) / 3 * 100, 0.98, 2) and d3 > d2 > d1)
check("発展1 (3) 光の実験の値 6.63×10⁻³⁴ と、ばらつき 1% の中で一致", abs(h / 6.626e-34 - 1) < 0.0098 and is_(h0, 6.63e-34, 3))
lnfac = lgamma(NA + 1)
ha1 = h_from(shift=lnfac / NA)
ha2 = h_from(shift=lgamma(2 * NA + 1) / (2 * NA))
check("発展1 (3a) 番号つき（ln N! を足す）で解き直すと 1 mol で 6.05×10⁷ 倍、2 mol ではさらに 1.26 倍、N/e = 222×10²¹",
      is_(ha1 / h, 6.05e7, 3) and abs(ha1 / h - 6.1e7) < 0.06e7 and is_(ha2 / ha1, 1.26, 3) and is_(NA / math.e, 2.22e23, 3))
check("発展1 (3b) 本当の S_液 が R ln2 大きいのに測定値を使うと、h は 2^(1/3) = 1.26 倍", is_(h_from(SL) / h_from(SL + R * log(2)), 1.26, 3))
check("発展1 確かめ h = 6.626×10⁻³⁴ を入れると S_気 = 281.88、熱の道は 281.84 で、差は 0.05 もなく、ばらつき √(0.12² + (40/T)²) = 0.18", is_(S_count(h0), 281.88, 5) and is_(Sg, 281.84, 5) and 0 < S_count(h0) - Sg < 0.05 and is_(sqrt(0.12**2 + (40 / T) ** 2), 0.18, 2))
Cl = 28.0  # 液体の熱容量（値は何でもよい）。h を一定に保つ P(T) の傾きが Λ/(RT²) になるか


def lnP_of(t):
    Sl = SL + Cl * log(t / T)
    La = Lam + (2.5 * R - Cl) * (t - T)
    return brentq(lambda lp: S_count(h, T=t, P=exp(lp)) - Sl - La / t, -40, 40, xtol=1e-14)


check("発展1 確かめ h を一定にした P(T) の傾き d ln P/dT = Λ/(RT²)（クラウジウス-クラペイロン）", close((lnP_of(T + 0.01) - lnP_of(T - 0.01)) / 0.02, Lam / (R * T**2), 1e-5))
check("発展1 誤り1 S_液 を忘れると 21 倍の 1.4×10⁻³²、S_気 = 206 で 76 足りない", is_(h_from(SL=0) / h, 21, 2) and is_(h_from(SL=0), 1.4e-32, 2) and is_(Lam / T, 206, 3) and round(S_count(h0) - Lam / T) == 76)
check("発展1 誤り2 1 mol の体積を入れると N_A^(1/3) = 8.4×10⁷ 倍", is_(NA ** (1 / 3), 8.4e7, 2) and close((R * T / P) / (kB * T / P), NA, 1e-3))
check("発展1 誤り3 40/61400 = 0.065%、Λ/(3RT) = 8.3 倍して 0.54%", is_(40 / 61400, 6.5e-4, 2) and is_(0.065 * 8.3, 0.54, 2) and is_(Lam / (3 * R * T), 8.3, 2) and is_(40 / 61400 * Lam / (3 * R * T), 0.0054, 2))

# ══ 発展2　太さのある粒の、1次元の気体 ════════════════════════════
for n, L, a in ((2, 1.0, 0.2), (3, 1.0, 0.1), (4, 1.0, 0.12)):
    q = np.sort(rng.uniform(0, L, size=(600000, n)), axis=1)  # 並べかえて順番をつける（体積は N! 分の1）
    good = (q[:, 0] >= 0) & (q[:, -1] + a <= L)
    for i in range(n - 1):
        good &= q[:, i] + a <= q[:, i + 1]
    exact = (L - n * a) ** n / math.factorial(n)
    check(f"発展2 (1) 位置の分の体積 (L − Na)^N/N!（N = {n} を抜き取りで）", abs(good.mean() * L**n / math.factorial(n) / exact - 1) < 0.02)
E, L, a, N, mm, hs, k = sp.symbols("E L a N m h k", positive=True)
free = sp.symbols("f", positive=True)  # f = L − Na
S2 = N * k * (sp.log(free / N) + sp.log(4 * sp.pi * mm * E / (N * hs**2)) / 2 + sp.Rational(3, 2))
check("発展2 (1) 1/T = Nk/(2E)、P/T = Nk/(L − Na)", sp.simplify(sp.diff(S2, E) - N * k / (2 * E)) == 0 and sp.simplify(sp.diff(S2, free) - N * k / free) == 0)


def lnOm2(n, f, e):  # m = h = 1 のとき ln Ω
    return n * log(f) - lgamma(n + 1) + n / 2 * log(2 * pi * e) - lgamma(n / 2 + 1)


n = 10**7
check("発展2 (1) S の式は、スターリング前の ln Ω と1個あたりで一致（N = 10⁷）", abs(lnOm2(n, 0.7 * n, 1.3 * n) / n - (log(0.7) + 0.5 * log(4 * pi * 1.3) + 1.5)) < 1e-5)
# 運動を追う：同じ質量の棒 N = 5 本を、ぶつかりごとに速度を入れかえて動かし、壁への力とすき間を測る
Ns, Ls, aa = 5, 5.0, 0.4
f_ = Ls - Ns * aa
xs = np.sort(rng.uniform(0, f_, Ns))
vs = rng.normal(size=Ns)
qs = xs + aa * np.arange(Ns)
tt, imp, gap_t, Tend, g0 = 0.0, 0.0, 0.0, 40000.0, 0.5


def time_ge(gap, dv, dt, g):
    """すき間 gap + dv·t が g 以上である時間（0 ≤ t ≤ dt）。"""
    if dv == 0:
        return dt if gap >= g else 0.0
    t0 = (g - gap) / dv
    return max(0.0, dt - min(max(t0, 0), dt)) if dv > 0 else min(max(t0, 0), dt)


while tt < Tend:
    ev = [(1e18, -1)]
    if vs[0] < 0:
        ev.append((qs[0] / -vs[0], 0))
    if vs[-1] > 0:
        ev.append(((Ls - aa - qs[-1]) / vs[-1], Ns))
    for i in range(Ns - 1):
        if vs[i] > vs[i + 1]:
            ev.append((max(0.0, (qs[i + 1] - qs[i] - aa) / (vs[i] - vs[i + 1])), i + 1))
    dt, w = min(ev)
    dt = min(dt, Tend - tt)
    gap_t += time_ge(qs[2] - qs[1] - aa, vs[2] - vs[1], dt, g0)
    qs = qs + vs * dt
    tt += dt
    if tt >= Tend:
        break
    if w == 0:
        vs[0] = -vs[0]
    elif w == Ns:
        imp += 2 * vs[-1]
        vs[-1] = -vs[-1]
    else:
        vs[w - 1], vs[w] = vs[w], vs[w - 1]
check("発展2 (1)・確かめ ぶつかりを追うと、壁が受ける平均の力は 2E/(L − Na)（N = 5）", abs(imp / Tend / ((vs**2).sum() / f_) - 1) < 0.005)
check("発展2 (2) 決まったすき間が g 以上の時間の割合は (1 − g/(L − Na))^N（N = 5 の運動を追って）", abs(gap_t / Tend - (1 - g0 / f_) ** Ns) < 0.02)
g = sp.symbols("g", positive=True)
check("発展2 (2) N → ∞（L − Na = N·ḡ）で (1 − g/(Nḡ))^N → e^(−g/ḡ)、g = ḡ/2 = a/2 で 1 − 0.607 = 0.393",
      sp.limit((1 - g / N) ** N, N, sp.oo) == sp.exp(-g) and is_(exp(-0.5), 0.607, 3) and is_(1 - exp(-0.5), 0.393, 3) and is_(1 - exp(-0.5), 0.39, 2))
check("発展2 (2) 確率密度は g とともに減り、g = 0 で最大", all(exp(-u) > exp(-u - 0.01) for u in np.arange(0, 5, 0.1)))


def adiab(f0, f1, n=20000):
    """dE = −P df、P = 2E/f を小さな刻みで積み上げる（T ∝ E）。"""
    e, f = 1.0, f0
    df = (f1 - f0) / n
    for _ in range(n):
        k1 = -2 * e / f
        k2 = -2 * (e + k1 * df / 2) / (f + df / 2)
        e += k2 * df
        f += df
    return e, (e / f1) / (1 / f0)


t1, p1 = adiab(1.0, 0.5)
t2, p2 = adiab(2.0, 1.5)
check("発展2 (3) 刻みで押し縮めると、棒は温度4倍・P 8倍、点の粒は 16/9 = 1.78 倍・64/27 = 2.37 倍",
      close(t1, 4, 1e-6) and close(p1, 8, 1e-6) and close(t2, 16 / 9, 1e-6) and close(p2, 64 / 27, 1e-6) and is_(16 / 9, 1.78, 3) and is_(64 / 27, 2.37, 3))
Sbad = lambda n, f, e: n * (log(f / n**2) + 0.5 * log(4 * pi * e / n) + 1.5)
check("発展2 誤り1 N! で2回割ると、2倍の系の S は 2S より 2Nk ln2 小さい", close(Sbad(2000, 1400, 2600) - 2 * Sbad(1000, 700, 1300), -2 * 1000 * log(2), 1e-9))
check("発展2 誤り2 (1 − g/L)^N なら 1 − e^(−1/4) = 0.22、すき間の平均は 2a で合計は 2Na = L", is_(1 - exp(-0.25), 0.22, 2) and abs(quad(lambda u: exp(-u / 2), 0, 200)[0] - 2) < 1e-9)
check("発展2 誤り3 点の粒の式なら、L を 2Na から Na まで縮めても温度は4倍", close(adiab(2.0, 1.0)[0], 4, 1e-6))

# ══ 発展3　気体を片側に集める機械は作れるか ═════════════════════════
check("発展3 与えた値 2^100 = 1.27×10³⁰、上限 7.9×10⁻³¹、2^99 = 6.3×10²⁹", is_(2.0**100, 1.27e30, 3) and is_(2.0**-100, 7.9e-31, 2) and is_(2.0**99, 6.3e29, 2))
check("発展3 (2) 99 k ln2 = 9.5×10⁻²² J/K、誤りの 100 k ln2 = 9.6×10⁻²² J/K", is_(99 * kB * 0.693, 9.5e-22, 2) and is_(100 * kB * 0.693, 9.6e-22, 2))
best = 0
for _ in range(3000):  # 1対1の写しを乱数で選ぶ：気体 2^3 通り × 機械 6 通り、用意した状態は 2 通り、成功の範囲は 3 通り
    perm = rng.permutation(48)
    start = [g_ * 6 + d for g_ in range(8) for d in range(2)]
    best = max(best, sum(1 for z in start if perm[z] in (0, 1, 2)) / 16)
check("発展3 (1) 1対1の写しでは、成功の割合は 2^(−N)Φ1/Φ0 = (1/8)(3/2) をこえない（N = 3、Φ0 = 2、Φ1 = 3）", best <= (1 / 8) * (3 / 2) + 1e-12 and best > 0.12)
check("発展3 確かめ 原子3個・機械1通りなら、8個のうち多くて1個（2^(−3) = 1/8）", max(sum(1 for z in range(8) if p[z] == 0) for p in (rng.permutation(16) for _ in range(500))) == 1)
# 体積が変わらないこと：機械（質量のある戸）と原子1個の、非線形なハミルトニアン H = p²/2 + P²/2 + q²Q²/2 + q⁴/4 + Q²/2 で、写しのヤコビ行列式を数で


def flow(z, t=1.5, n=1500):
    dt = t / n
    q_, Q_, p_, P_ = z
    for _ in range(n):
        p_ -= dt / 2 * (q_ * Q_**2 + q_**3)
        P_ -= dt / 2 * (Q_ * q_**2 + Q_)
        q_ += dt * p_
        Q_ += dt * P_
        p_ -= dt / 2 * (q_ * Q_**2 + q_**3)
        P_ -= dt / 2 * (Q_ * q_**2 + Q_)
    return np.array([q_, Q_, p_, P_])


z0 = np.array([0.3, -0.5, 0.8, 0.4])
J = np.array([(flow(z0 + d) - flow(z0 - d)) / 2e-5 for d in 1e-5 * np.eye(4)]).T
check("発展3 (1) 気体と機械が力を及ぼし合っても、点の集まりの体積は変わらない（写しの行列式 = 1）", abs(np.linalg.det(J) - 1) < 1e-6)
wb = quad(lambda v: kB * 300 / v, 0.5, 1)[0]
check("発展3 (3) V/2 から V まで ∫ k_B T/V dV = 2.9×10⁻²¹ J", is_(wb, 2.9e-21, 2) and is_(kB * 300 * 0.693, 2.9e-21, 2))
check("発展3 (3) Φ1/Φ0 ≥ 2 を熱源が引き受けると、渡す熱は k_B T ln2 以上で、正味の仕事は0以下", all(wb - kB * 300 * log(r) <= 1e-30 for r in (2, 2.5, 4, 10)))
check("発展3 確かめ N = 1 mol で R ln2 = 5.76 J/K、もう一歩 2^(2/3) = 1.59 で (E'/E)^(3N/2) = 2^N", is_(R * log(2), 5.76, 3) and is_(2 ** (2 / 3), 1.59, 3) and close((2 ** (2 / 3)) ** (1.5 * 7), 2**7))

# ══ 発展4　負の温度から、仕事を取り出す ════════════════════════════
check("発展4 与えた値 s(0.90) = 0.325、s(0.269) = 0.582、ln 9 = 2.20、e = 2.72", is_(s(0.9), 0.325, 3) and is_(s(0.269), 0.582, 3) and is_(log(9), 2.20, 3) and is_(math.e, 2.72, 3))
Nn = 1000
best_n = min(j for j in range(Nn + 1) if lnC(Nn, j) >= lnC(Nn, 900) - 1e-9)
check("発展4 (1) 状態数が減らない終わりのうち、いちばん低いのは x = 0.10（N = 1000 の数え上げ）で 0.80Nε", best_n == 100)
check("発展4 (1) 1 mol、ε/k = 2.0 K で Nε = 16.6 J、0.80 倍して 13.3 J", is_(R * 2.0, 16.6, 3) and is_(0.80 * R * 2.0, 13.3, 3))


def wmax(t, x0=0.9):
    """終わりの x をしらみつぶしに動かして、仕事の上限を探す（Nε を単位、t = k_B T/ε）。"""
    xs_ = np.linspace(1e-6, 1 - 1e-6, 400001)
    f = x0 - xs_ + t * (-xs_ * np.log(xs_) - (1 - xs_) * np.log(1 - xs_) - s(x0))
    i = int(np.argmax(f))
    return f[i], xs_[i]


w1, x1 = wmax(1.0)
check("発展4 (2) k_B T = ε：しらみつぶしの最大は x = 0.269 で 0.888Nε（0.631 + 0.257）", is_(x1, 0.269, 3) and is_(w1, 0.888, 3) and is_(0.9 - x1, 0.631, 3) and is_(s(x1) - s(0.9), 0.257, 3) and is_(1 / 3.72, 0.269, 3))
ts = np.linspace(0.1, 3, 291)
wsv = [0.9 - xT(t) + t * (s(xT(t)) - s(0.9)) for t in ts]
check("発展4 (2) w(T) はどの温度でも 0.80Nε 以上で、最小は k_B T = ε/ln 9 = 0.455ε", min(wsv) >= 0.8 - 1e-12 and abs(ts[int(np.argmin(wsv))] - 1 / log(9)) < 0.011 and is_(1 / log(9), 0.455, 3) and abs(wmax(1 / log(9))[0] - 0.8) < 1e-6)
check("発展4 (2) 0.455ε より高温では熱をもらい（s 増）、低温では捨てる（s 減）", s(xT(0.6)) > s(0.9) > s(xT(0.35)))
check("発展4 図1・確かめ 接線が高さ s(0.90) を切るのは x = 0.012、横の距離 0.888", is_(xT(1) - (s(xT(1)) - s(0.9)), 0.012, 2) and is_(0.269 - 0.257, 0.012, 2) and is_(0.90 - 0.012, 0.888, 3))
# 上限に近づく操作：入れかえて x = 0.10 → x を止めて準位の差を変え、熱源と同じ温度に → 熱源に触れさせたまま差を ε へもどす（dw = −x dε）
eps1 = log(9)  # k_B T = 1 で x = 0.10 がつり合う差
wrev = 0.80 - 0.10 * (eps1 - 1) + quad(lambda e1: -1 / (exp(e1) + 1), eps1, 1.0)[0]
check("発展4 (2) 準位の差をゆっくり変える可逆な操作の仕事は、上限 0.888Nε と同じ（k_B T = ε）", close(wrev, w1, 1e-6))
check("発展4 確かめ T → 0 で w → 0.90Nε", abs(wmax(0.001)[0] - 0.9) < 4e-4)
# (3) 有限の熱源で：要素 K 個（割合 0.90）に、割合 0.10 の M 個を触れさせる
K, M = 10**7, 1
xf = (0.9 * K + 0.1 * M) / (K + M)
dSres = K * (s(xf) - s(0.9))
check("発展4 (3) 大きな熱源（10⁷ 個）から1個分がもらう熱は 0.80ε、熱源のエントロピーは 1.76 k 増える", abs(xf - 0.1 - 0.8) < 1e-6 and is_(dSres / M, 1.76, 3) and is_(0.80 * 2.20, 1.76, 3))
Th, Tl = -1.0, 0.50
qls = np.linspace(-3, 3, 600001)
okq = qls[-1.0 / Th - qls / Tl >= -1e-12]
check("発展4 (3) T_H = −1.0 K、T_L = 0.50 K：1 J もらうと仕事は 1.5 J まで（T_L から 0.5 J）。エントロピーは +1.0 と −1.0 J/K", abs(okq.max() - 0.5) < 1e-5 and abs(1 + okq.max() - 1.5) < 1e-5 and close(-1.0 / Th, 1.0) and close(-0.5 / Tl, -1.0))
check("発展4 (3) 負の温度の熱源へ仕事を熱として渡すだけだと、エントロピーが減る（できない）", 1.0 / Th < 0)
check("発展4 誤り s(0) = 0 < 0.325、0.631 < 0.80、1 − 0.50/1.0 = 0.5", s(0) == 0 and 0.631 < 0.80 and close(1 - Tl / abs(Th), 0.5))

# ══ 発展5　動きがそろうまで ════════════════════════════════════
mi = rng.uniform(1, 3, 6)
pi_ = rng.normal(size=(6, 3))
Mt, Pt = mi.sum(), pi_.sum(axis=0)
pr = pi_ - np.outer(mi / Mt, Pt)
check("発展5 (1) Σp²/2m = Σp'²/2m + P²/2M、Σp' = 0", close((pi_**2 / (2 * mi[:, None])).sum(), (pr**2 / (2 * mi[:, None])).sum() + (Pt**2).sum() / (2 * Mt), 1e-10) and np.allclose(pr.sum(axis=0), 0))
# 状態数で直接：1次元・同じ質量1の粒子3個で、全運動量 ≈ P、エネルギー ≤ E の体積が、P = 0、E − P²/2M の体積と同じ
pts = rng.uniform(-4, 4, size=(4000000, 3))
Et, Pv, dP = 3.0, 1.8, 0.1
c1 = ((np.abs(pts.sum(1) - Pv) < dP) & ((pts**2).sum(1) / 2 <= Et)).sum()
c0 = ((np.abs(pts.sum(1)) < dP) & ((pts**2).sum(1) / 2 <= Et - Pv**2 / 6)).sum()
check("発展5 (1) W(E, P) = W₀(E − P²/2M)（3個の粒子を抜き取りで）", abs(c1 / c0 - 1) < 0.03)
Ey, Px, Ms = sp.symbols("E P_x M", positive=True)
S0 = sp.Function("S0")
S5 = S0(Ey - Px**2 / (2 * Ms))
check("発展5 (1) ∂S/∂P = −V/T（∂S/∂E = 1/T）", sp.simplify(sp.diff(S5, Px).doit() + Px / Ms * sp.diff(S5, Ey).doit()) == 0)


def bulk(p1, m1, m2, ptot):
    return p1**2 / (2 * m1) + (ptot - p1) ** 2 / (2 * m2)


Cc = 1000.0  # 物体の熱容量 J/K。S_i = C ln(内部のエネルギー/C) として、E₁ と P₁ の両方で最大を探す
for m1, m2, v1, v2 in ((1.0, 1.0, 2.0, 0.0), (1.0, 2.0, 3.0, 0.0)):
    U0, pt = Cc * 300.0, m1 * v1 + m2 * v2
    Etot = 2 * U0 + m1 * v1**2 / 2 + m2 * v2**2 / 2
    fun = lambda z: -(math.log((U0 + z[0] - z[1] ** 2 / (2 * m1)) / U0) + math.log((Etot - U0 - z[0] - (pt - z[1]) ** 2 / (2 * m2)) / U0)) * 1e6
    r = minimize(fun, [1.0, 0.3], method="Nelder-Mead", options={"xatol": 1e-9, "fatol": 1e-13, "maxiter": 40000, "maxfev": 40000})
    V1, V2 = r.x[1] / m1, (pt - r.x[1]) / m2
    T1 = (U0 + r.x[0] - r.x[1] ** 2 / (2 * m1)) / Cc
    T2 = (Etot - U0 - r.x[0] - (pt - r.x[1]) ** 2 / (2 * m2)) / Cc
    check(f"発展5 (2) S₁ + S₂ を E₁・P₁ で最大にすると速度と温度がそろう（質量 {m1}・{m2} kg、速度 {V1:.3f}・{V2:.3f}）", abs(V1 - V2) < 2e-3 and abs(T1 - T2) < 5e-3 and abs(V1 - 1.0) < 2e-3)
    if m2 == 1.0:
        check("発展5 (2) そのときの ΔS = 3.3×10⁻³ J/K（1.0 J ÷ 300 K）", is_(-r.fun * 1e-6 * Cc, 3.3e-3, 2))
check("発展5 (2) なくなるまとまった動き 1.0 J、ΔS/k = 2.4×10²⁰（3.33×10⁻³/1.381×10⁻²³）", close(bulk(2.0, 1, 1, 2.0) - bulk(1.0, 1, 1, 2.0), 1.0) and is_(1 / 300, 3.3e-3, 2) and is_(1 / 300 / kB, 2.4e20, 2) and is_(1 / 300, 3.33e-3, 3))
rk = rng.normal(size=(7, 3))
Mk = rng.uniform(1, 2, 7)
rk -= (Mk[:, None] * rk).sum(0) / Mk.sum()
Lv = np.array([0.4, -1.1, 2.3])
cons = [{"type": "eq", "fun": lambda v: (Mk[:, None] * v.reshape(7, 3)).sum(0)}, {"type": "eq", "fun": lambda v: np.cross(rk, Mk[:, None] * v.reshape(7, 3)).sum(0) - Lv}]
sol = minimize(lambda v: 0.5 * (Mk[:, None] * v.reshape(7, 3) ** 2).sum(), rng.normal(size=21), constraints=cons, method="SLSQP", options={"ftol": 1e-15, "maxiter": 1000})
Iten = sum(M_ * (r_ @ r_ * np.eye(3) - np.outer(r_, r_)) for M_, r_ in zip(Mk, rk))
om = np.linalg.solve(Iten, Lv)
check("発展5 (3) 全運動量 0 と L を決めた最大は v_k = ω × r_k（3次元の7つの部分で、数値の最小化と比べる）", np.allclose(sol.x.reshape(7, 3), np.cross(om, rk), atol=1e-4))
uk = rng.normal(size=(7, 3))
uk -= (Mk[:, None] * uk).sum(0) / Mk.sum()
uk -= np.cross(np.linalg.solve(Iten, np.cross(rk, Mk[:, None] * uk).sum(0)), rk)
check("発展5 確かめ 角運動量0の余分 u_k とのかけ合わせの項は0", abs((Mk[:, None] * uk * np.cross(om, rk)).sum()) < 1e-12)
check("発展5 (3) 円板：L = 0.40、20 rad/s、8.0 J → 4.0 J、4.0/300 = 0.013 J/K", close(0.010 * 40, 0.40) and close(0.40 / 0.020, 20) and close(0.5 * 0.010 * 1600, 8.0) and close(0.5 * 0.020 * 400, 4.0) and is_(4.0 / 300, 0.013, 2))
check("発展5 確かめ 1.0 kg・3.0 m/s と 2.0 kg：4.5 J、速度がそろうと 1.0 m/s で 1.5 J、運動量をそろえると 1.125 + 0.5625 = 1.69 J",
      close(bulk(3.0, 1, 2, 3.0), 4.5) and close(3.0 / 3.0, 1.0) and close(bulk(1.0, 1, 2, 3.0), 1.5) and close(1.5**2 / 2, 1.125) and close(1.5**2 / 4, 0.5625) and is_(1.6875, 1.69, 3))
check("発展5 誤り3 片方から見た 2.0 J から、残る 1.0 J を引くと 1.0 J", close(0.5 * 1 * 4, 2.0) and close(0.5 * 2.0 * 1.0**2, 1.0))

# ══ 総合1　2つの温度をもつ気体 ════════════════════════════════════
e_ = 500.0
check("総合1 与えた値 s(0.130) = 0.386、s(0.119) = 0.365、e^(500/290) = 5.61、ln(500/290) = 0.545、ln(263/216) = 0.197", is_(s(0.130), 0.386, 3) and is_(s(0.119), 0.365, 3) and is_(exp(500 / 290), 5.61, 3) and is_(log(500 / 290), 0.545, 3) and is_(log(263 / 216), 0.197, 3))
check("総合1 与えた値 e^1.90 = 6.69、e^0.217 = 1.242、e^(−0.145) = 0.865、2^(3/2) = 2.83、e = 2.718", is_(exp(1.90), 6.69, 3) and is_(exp(0.217), 1.242, 4) and is_(exp(-0.145), 0.865, 3) and is_(2**1.5, 2.83, 3) and is_(math.e, 2.718, 4))


def lnW(N, n, K, V):  # m = h = 1。スターリングを使わない
    return N * log(V) + 1.5 * N * log(2 * pi * K) - lgamma(N + 1) - lgamma(1.5 * N + 1) + lnC(N, n)


def Sf(N, n, K, V):
    return N * (log(V / N * (4 * pi * K / (3 * N)) ** 1.5) + 2.5) + N * s(n / N)


NN = 10**7
check("総合1 (1) S の式は、スターリング前の ln W と1個あたりで一致（N = 10⁷）", abs(lnW(NN, 3 * 10**6, 1.7 * NN, 50.0 * NN) - Sf(NN, 3 * 10**6, 1.7 * NN, 50.0 * NN)) / NN < 1e-5)
check("総合1 (2) C(N,n)/N! = 1/(n!(N−n)!)（すべての n ≤ N ≤ 12）", all(sp.Rational(comb(N_, n_), math.factorial(N_)) == sp.Rational(1, math.factorial(n_) * math.factorial(N_ - n_)) for N_ in range(1, 13) for n_ in range(N_ + 1)))
S1 = lambda N, T, V: N * (log(V / N * (2 * pi * T) ** 1.5) + 2.5)
check("総合1 (2) 2つの気体のエントロピーの和 = (1) の S、混合の分 = N s(x)", close(S1(30.0, 2.0, 1e4) + S1(70.0, 2.0, 1e4), Sf(100.0, 30.0, 1.5 * 100 * 2.0, 1e4), 1e-12) and close(-30 * log(0.3) - 70 * log(0.7), 100 * s(0.3), 1e-12))
Nq = 40000
Eq = Nq * (1.5 + xT(1.0))
nb = max(range(8000, 14000), key=lambda n_: lnW(Nq, n_, Eq - n_, 1e9))
check("総合1 (3) いちばん状態数の多い n（4万個で数え上げ、k_B T = ε）は ln((N−n)/n) = ε/(k_B T) を満たす", abs(log((Nq - nb) / nb) - 1.0) < 1e-3)
check("総合1 (4) 与えた中の温度 −228 K は、x = 0.90 の温度", is_(-500 / log(9), -228, 3))
N4, n4 = 10**6, 9 * 10**5
K4 = 1.5 * N4 * 290 / 500  # ε を単位にした、動きのエネルギー
up_c = exp(lnC(N4, n4 - 1) - lnC(N4, n4))
up_k = exp(lnW(N4, 0, K4 + 1, 1.0) - lnW(N4, 0, K4, 1.0))
check("総合1 (4) 原子1個が下がると、選び方の数は9倍、動きの状態数は 5.6 倍、全体で約 50 倍（100万個で、スターリングを使わずに）", abs(up_c - 9) < 1e-3 and is_(up_k, 5.6, 2) and round(up_c * up_k, -1) == 50 and is_(9 * 5.6, 50, 1))
dn = exp(lnC(N4, n4 + 1) - lnC(N4, n4) + lnW(N4, 0, K4 - 1, 1.0) - lnW(N4, 0, K4, 1.0))
check("総合1 (4) 逆に1個上がると、およそ 1/50 倍", abs(dn * 50 - 1) < 0.02)
ex = lambda t: 1.5 * t + e_ * xT(t / e_)
Tf = brentq(lambda t: ex(t) - 885, 200, 900)
check("総合1 (5) つり合いの温度は 500 K（3桁）、x = 0.269（1/3.718）、885 K と 884.5 K、差は温度で 0.3 K", is_(Tf, 500, 3) and is_(1 / 3.718, 0.269, 3) and is_(xT(1), 0.269, 3) and close(1.5 * 290 + 0.9 * 500, 885) and close(750 + 0.269 * 500, 884.5) and is_(Tf - 500, 0.3, 1))
dS6 = Sf(1.0, xT(1), 1.5 * 500, 1.0) - Sf(1.0, 0.9, 1.5 * 290, 1.0)
check("総合1 (6) 圧力 1.72 倍、ΔS = (0.817 + 0.257)R = 1.07R = 8.9 J/K", is_(500 / 290, 1.72, 3) and abs(1.5 * log(500 / 290) - 0.817) < 6e-4 and is_(dS6, 1.07, 3) and is_(dS6 * R, 8.9, 2) and close(round(1.5 * 0.545, 3), 0.818, 2e-3))
gmax = minimize_scalar(lambda x: -(1.5 * log((885 - 500 * x) / 435) + s(x)), bounds=(0.01, 0.99), method="bounded")
check("総合1 図1 E を決めた S(x) の最大は x = 0.269、差は 1.07R", abs(gmax.x - 0.269) < 1e-3 and abs(-gmax.fun - s(0.9) - 1.07) < 0.006)
check("総合1 (6) P = 2K/(3V)（∂S/∂V = P/T）", close((Sf(1.0, 0.3, 2.0, 1.0001) - Sf(1.0, 0.3, 2.0, 0.9999)) / 0.0002 * (2.0 / 1.5), 2 * 2.0 / 3, 1e-6))
check("総合1 (7a) 真空へ 3.51 倍に広げて、エントロピーは 1.26R 増える", is_(Sf(1.0, 0.269, 750.0, 3.51) - Sf(1.0, 0.269, 750.0, 1.0), 1.26, 3))


def expand(r_end, frozen, n=40000):
    """断熱で体積を1から r_end まで広げる：dE = −P dV、P = T/V（1個あたり、k_B で割る）。frozen なら x を変えない。"""
    lv, dl, t = 0.0, log(r_end) / n, 500.0

    def rate(t):
        if frozen:
            c = 1.5
        else:
            x = xT(t / e_)
            c = 1.5 + x * (1 - x) * (e_ / t) ** 2
        return -t / c

    work = 0.0
    for _ in range(n):
        k1 = rate(t)
        tm = t + k1 * dl / 2
        t += rate(tm) * dl
        work += tm * dl
        lv += dl
    return t, work


ts_, wslow = expand(3.51, False)
tf_, wfast = expand(3.51, True)
check("総合1 (7b) 刻みで追うと、ゆっくり 3.51 倍で 250 K（x = 0.119）、2.83 × 1.242 = 3.51", is_(ts_, 250, 3) and is_(xT(0.5), 0.119, 3) and is_(2.83 * 1.242, 3.51, 3) and is_(2**1.5 * exp(s(xT(1)) - s(xT(0.5))), 3.51, 3) and is_(0.582 - 0.365, 0.217, 3))
check("総合1 (7b) 中の状態がなければ 2.83 倍で 250 K", is_(expand(2**1.5, True)[0], 250, 3))
check("総合1 (8) x を止めて 3.51 倍に広げると 216 K、250 × 0.865 = 216、0.217×2/3 = 0.145", is_(tf_, 216, 3) and is_(250 * 0.865, 216, 3) and is_(0.217 * 2 / 3, 0.145, 3))
Teq = brentq(lambda t: ex(t) - (1.5 * tf_ + e_ * xT(1)), 150, 500)
check("総合1 (8) 待つと 263 K、x = 0.130（500/263 = 1.90、1/7.69）、458.5 K と 459.5 K、差は温度で 0.5 K", is_(Teq, 263, 3) and is_(xT(263 / 500), 0.130, 3) and is_(1 / 7.69, 0.130, 3) and is_(500 / 263, 1.90, 3) and close(324 + 134.5, 458.5) and close(394.5 + 65, 459.5) and is_(1.0 / (1.5 + 0.13 * 0.87 * 1.9**2), 0.5, 1))
dS8 = 1.5 * log(Teq / tf_) + s(xT(Teq / 500)) - s(xT(1))
check("総合1 (8) ΔS = (0.296 − 0.196)R ≈ 0.1R ≈ 0.8 J/K、丸める前は 0.095R = 0.79 J/K", abs(1.5 * 0.197 - 0.296) < 6e-4 and is_(0.582 - 0.386, 0.196, 3) and round(dS8, 1) == 0.1 and abs(dS8 - 0.095) < 5e-4 and is_(dS8 * R, 0.79, 2) and is_(0.1 * R, 0.8, 1))
check("総合1 (8) 速く広げるほうが、外にする仕事が少ない", wfast < wslow and close(ex(500) - ex(ts_), wslow, 1e-4))
check("総合1 確かめ ln 3.51 = 1.256、−1.5×0.693 = −1.040、合計 −0.001", is_(log(3.51), 1.256, 4) and abs(-1.5 * 0.693 + 1.040) < 6e-4 and round(1.256 - 1.040 - 0.217, 3) == -0.001)
check("総合1 誤り1 x が 0.90 から増えると S は減る", 1.5 * log((885 - 500 * 0.95) / 435) + s(0.95) < s(0.9))
check("総合1 誤り2 中が空になると 885/1.5 = 590 K、増加は 0.74R", close(885 / 1.5, 590) and is_(1.5 * log(590 / 290) - s(0.9), 0.74, 2))
check("総合1 誤り3 2.83 倍で止めると、全体のエントロピーが 0.22R 減ったことになる", is_(s(xT(0.5)) - s(xT(1)), -0.22, 2))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
