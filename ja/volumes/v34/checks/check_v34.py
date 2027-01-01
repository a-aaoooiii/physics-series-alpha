#!/usr/bin/env python3
"""第34巻「確率と統計」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v34/checks/check_v34.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import pathlib
from fractions import Fraction as Fr

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def zero(expr):
    return sp.simplify(expr) == 0


# ── 第1節 ─────────────────────────────────────────────
import itertools
dice = list(itertools.product(range(1, 7), repeat=2))
def P(ev): return Fr(sum(1 for d in dice if ev(d)), 36)
check("1 ステップ4：1つ目が6のとき和10以上は 1/2、何も分からないときは 1/6", P(lambda d: d[0] == 6 and sum(d) >= 10) / P(lambda d: d[0] == 6) == Fr(1, 2) and P(lambda d: sum(d) >= 10) == Fr(1, 6))
pa = 0.01 * 0.95 + 0.99 * 0.02
check("1 例題：P(A) = 0.0293、P(B|A) ≈ 0.32", abs(pa - 0.0293) < 1e-12 and rel(0.0095 / pa, 0.324, 0.005))
check("1 式を読む：2台とも見のがす 0.01、少なくとも1台 0.99", abs(0.1 * 0.1 - 0.01) < 1e-12)
check("1.1：1/6、11/36、2/11", P(lambda d: sum(d) == 7) == Fr(1, 6) and P(lambda d: 6 in d) == Fr(11, 36) and P(lambda d: 6 in d and sum(d) == 7) / P(lambda d: 6 in d) == Fr(2, 11))
A = lambda d: d[0] % 2 == 0; B = lambda d: sum(d) == 7; C = lambda d: sum(d) == 8
check("1.2：A と B は独立、A と C は独立でない（1/12 と 5/72）、P(C|A) = 1/6", P(lambda d: A(d) and B(d)) == P(A) * P(B) and P(lambda d: A(d) and C(d)) == Fr(1, 12) and P(A) * P(C) == Fr(5, 72) and P(lambda d: A(d) and C(d)) / P(A) == Fr(1, 6))
check("1.3：0.512、0.384、0.488", abs(0.8**3 - 0.512) < 1e-12 and abs(3 * 0.2 * 0.8**2 - 0.384) < 1e-12 and abs(1 - 0.8**3 - 0.488) < 1e-12)

# ── 第2節 ─────────────────────────────────────────────
dist13 = [Fr(8, 10)**3, 3 * Fr(2, 10) * Fr(8, 10)**2, 3 * Fr(2, 10)**2 * Fr(8, 10), Fr(2, 10)**3]
check("2 ステップ1：崩壊した数の分布 0.512、0.384、0.096、0.008、和 1", [float(x) for x in dist13] == [0.512, 0.384, 0.096, 0.008] and sum(dist13) == 1)
t, tau, x, y, A_ = sp.symbols("t tau x y A", positive=True)
pexp = sp.exp(-t / tau) / tau
check("2 ステップ3：指数分布の全体の確率 1", zero(sp.integrate(pexp, (t, 0, sp.oo)) - 1))
th = sp.symbols("t_h", positive=True)
check("2 例題：t_1/2 = τ ln2、e^-1 − e^-2 ≈ 0.233", zero(sp.integrate(pexp, (t, 0, tau * sp.log(2))) - sp.Rational(1, 2)) and rel(math.exp(-1) - math.exp(-2), 0.2325, 0.001))
check("2 図2.1：柱の高さの和×幅 = 1 − e^-4（8本）", rel(sum((math.exp(-0.5 * i) - math.exp(-0.5 * (i + 1))) for i in range(8)), 1 - math.exp(-4), 1e-12))
pos = 1 / (sp.pi * sp.sqrt(A_**2 - x**2))
check("2 例題（単振動）：dθ/dx = 1/√(A²−x²)、全体の確率 1", zero(sp.diff(sp.asin(x / A_), x) - 1 / sp.sqrt(A_**2 - x**2)) and zero(sp.integrate(pos, (x, -A_, A_)) - 1))
check("2.1：C = 3/8、1/8、7/8", sp.integrate(sp.Rational(3, 8) * x**2, (x, 0, 2)) == 1 and sp.integrate(sp.Rational(3, 8) * x**2, (x, 0, 1)) == sp.Rational(1, 8))
check("2.2：0.368、0.383、e^-1", rel(math.exp(-1), 0.368, 0.001) and rel(math.exp(-0.5) - math.exp(-1.5), 0.383, 0.002) and rel(math.exp(-2) / math.exp(-1), math.exp(-1), 1e-12))
py = 1 / (2 * sp.sqrt(y))
check("2.3(1)：p_Y = 1/(2√y)、全体 1", zero(sp.integrate(py, (y, 0, 1)) - 1) and zero(sp.diff(sp.sqrt(y), y) - py))
xg = sp.exp(-y / tau)
check("2.3(2)：|dx/dy| = e^(−y/τ)/τ（y = −τ ln x の逆）", zero(sp.Abs(sp.diff(xg, y)) - sp.exp(-y / tau) / tau) and zero(-tau * sp.log(xg) - y))

# ── 第3節 ─────────────────────────────────────────────
die = range(1, 7)
mu_d = Fr(sum(die), 6); m2_d = Fr(sum(k * k for k in die), 6)
check("3 ステップ1・4：サイコロ 3.5、⟨X²⟩ = 91/6、σ² = 35/12、σ ≈ 1.71", mu_d == Fr(7, 2) and m2_d == Fr(91, 6) and m2_d - mu_d**2 == Fr(35, 12) and rel(math.sqrt(35 / 12), 1.708, 0.001))
ET = sp.integrate(t * pexp, (t, 0, sp.oo)); ET2 = sp.integrate(t**2 * pexp, (t, 0, sp.oo))
check("3 例題・ステップ4：⟨T⟩ = τ、⟨T²⟩ = 2τ²、σ = τ、半減期 0.69τ", zero(ET - tau) and zero(ET2 - 2 * tau**2) and rel(math.log(2), 0.693, 0.001))
L_ = sp.symbols("L", positive=True)
EX = sp.integrate(x / L_, (x, 0, L_)); EX2 = sp.integrate(x**2 / L_, (x, 0, L_))
check("3.1：L/2、L²/3、L²/12、0.29L、0.01/√12 ≈ 2.9e-3", zero(EX - L_ / 2) and zero(EX2 - L_**2 / 3) and zero(EX2 - EX**2 - L_**2 / 12) and rel(1 / math.sqrt(12), 0.2887, 0.001) and rel(0.01 / math.sqrt(12), 2.89e-3, 0.002))
ps = {s_: Fr(sum(1 for d in dice if sum(d) == s_), 36) for s_ in range(2, 13)}
ES = sum(s_ * q for s_, q in ps.items()); ES2 = sum(s_ * s_ * q for s_, q in ps.items())
check("3.2：⟨S⟩ = 7、⟨S²⟩ = 1974/36、分散 35/6", ES == 7 and ES2 == Fr(1974, 36) and ES2 - ES**2 == Fr(35, 6) and [int(q * 36) for q in ps.values()] == [1, 2, 3, 4, 5, 6, 5, 4, 3, 2, 1])
check("3.3(2)：e^-3 ≈ 0.050 < 1/4", rel(math.exp(-3), 0.0498, 0.002) and math.exp(-3) < 0.25)

# ── 第4節 ─────────────────────────────────────────────
from math import comb
def binomP(N, n, q): return comb(N, n) * q**n * (1 - q)**(N - n)
check("4 図4.1：N=10 の最大 0.246（p=0.5）と 0.302（p=0.2、n=2）", rel(binomP(10, 5, 0.5), 0.2461, 0.001) and rel(binomP(10, 2, 0.2), 0.302, 0.002) and max(range(11), key=lambda n: binomP(10, n, 0.2)) == 2)
check("4 図4.2：N P(n) の山 2.46、7.96、25.2（N = 10, 100, 1000）", rel(10 * binomP(10, 5, 0.5), 2.461, 0.001) and rel(100 * comb(100, 50) / 2**100, 7.959, 0.001) and rel(1000 * comb(1000, 500) / 2**1000, 25.225, 0.001))
Ns, ps_, qs_ = sp.symbols("N p q", positive=True)
nsym = sp.symbols("n", integer=True, nonnegative=True)
check("4 定理：⟨n⟩ = Np、σ² = Npq（N = 7, p = 0.3 で直接の和）", rel(sum(n * binomP(7, n, 0.3) for n in range(8)), 2.1, 1e-12) and rel(sum(n * n * binomP(7, n, 0.3) for n in range(8)) - 2.1**2, 7 * 0.3 * 0.7, 1e-12))
check("4 例題：N=100 で 50 ± 5、(1/2)^100 ≈ 7.9e-31", rel(math.sqrt(100) / 2, 5, 1e-12) and rel(0.5**100, 7.89e-31, 0.002))
check("4 よくある誤解：P(50) ≈ 0.08（N = 100）", rel(comb(100, 50) / 2**100, 0.0796, 0.002))
check("4.1：252/1024 ≈ 0.246、56/1024 ≈ 0.055", comb(10, 5) == 252 and comb(10, 8) + comb(10, 9) + 1 == 56 and rel(56 / 1024, 0.0547, 0.001))
check("4.2：2.0、√1.8 ≈ 1.3、0.9^20 ≈ 0.12、P(2) ≈ 0.29（0.9^18 ≈ 0.150）", rel(math.sqrt(1.8), 1.342, 0.001) and rel(0.9**20, 0.1216, 0.001) and rel(binomP(20, 2, 0.1), 0.2852, 0.001) and rel(0.9**18, 0.1501, 0.001))
pp, qq = sp.symbols("p q", positive=True)
N7 = 7
lhs1 = sp.diff((pp + qq)**N7, pp) * pp
rhs1 = sum(k * sp.binomial(N7, k) * pp**k * qq**(N7 - k) for k in range(N7 + 1))
lhs2 = sp.diff((pp + qq)**N7, pp, 2) * pp**2
rhs2 = sum(k * (k - 1) * sp.binomial(N7, k) * pp**k * qq**(N7 - k) for k in range(N7 + 1))
check("4.3：微分の等式（N = 7）と、q = 1 − p で Np、N(N−1)p²", zero(lhs1 - rhs1) and zero(lhs2 - rhs2) and zero(lhs1.subs(qq, 1 - pp) - N7 * pp) and zero(lhs2.subs(qq, 1 - pp) - N7 * (N7 - 1) * pp**2))

# ── 第5節 ─────────────────────────────────────────────
lam_, Nn = sp.symbols("lambda N", positive=True)
check("5 ステップ1：N→∞ で C(N,n)(λ/N)^n (1−λ/N)^(N−n) → λ^n e^(−λ)/n!（n = 3）", zero(sp.limit(sp.binomial(Nn, 3) * (lam_ / Nn)**3 * (1 - lam_ / Nn)**(Nn - 3), Nn, sp.oo) - lam_**3 * sp.exp(-lam_) / 6))
kk = sp.symbols("k", integer=True, nonnegative=True)
Ppo = lam_**kk * sp.exp(-lam_) / sp.factorial(kk)
check("5 式を読む・定理：和 1、⟨n⟩ = λ、⟨n(n−1)⟩ = λ²", zero(sp.summation(Ppo, (kk, 0, sp.oo)) - 1) and zero(sp.summation(kk * Ppo, (kk, 0, sp.oo)) - lam_) and zero(sp.summation(kk * (kk - 1) * Ppo, (kk, 0, sp.oo)) - lam_**2))
check("5 例題：e^-2 ≈ 0.135、1 − (19/3)e^-2 ≈ 0.143", rel(math.exp(-2), 0.1353, 0.001) and rel(1 - 19 / 3 * math.exp(-2), 0.1429, 0.002))
check("5 ステップ3：N(rt/N)² = (rt)²/N → 0", zero(sp.limit(Nn * (lam_ / Nn)**2, Nn, sp.oo)))
check("5.1：e^-3 ≈ 0.050、1 − 4e^-3 ≈ 0.80", rel(math.exp(-3), 0.0498, 0.002) and rel(1 - 4 * math.exp(-3), 0.8009, 0.001) and rel(4 * math.exp(-3), 0.199, 0.002))
check("5.2：4.0/s、0.20/s、2.5e3 s", rel(math.sqrt(400) / 100, 0.20, 1e-12) and rel(1e4 / 4.0, 2.5e3, 1e-12))
check("5.3：0.98^100 ≈ 0.133、e^-2 ≈ 0.135、二項 P(2) ≈ 0.273、ポアソン 0.271", rel(0.98**100, 0.1326, 0.002) and rel(comb(100, 2) * 0.02**2 * 0.98**98, 0.2734, 0.002) and rel(0.98**98, 0.138, 0.002) and rel(2 * math.exp(-2), 0.2707, 0.001))

# ── 第6節 ─────────────────────────────────────────────
nn_ = sp.symbols("n", positive=True)
fsym = nn_ * sp.log(x) - x
check("6 ステップ1：f' = 0 は x = n、f(n) = n ln n − n、f''(n) = −1/n", zero(sp.diff(fsym, x).subs(x, nn_)) and zero(fsym.subs(x, nn_) - (nn_ * sp.log(nn_) - nn_)) and zero(sp.diff(fsym, x, 2).subs(x, nn_) + 1 / nn_))
def stir(n): return math.sqrt(2 * math.pi * n) * n**n * math.exp(-n)
check("6 式を読む：10! の近似 3.599e6（0.8 % 小さい、1/(12n)）", rel(stir(10), 3.5987e6, 0.0005) and rel(1 - stir(10) / math.factorial(10), 1 / 120, 0.02))
check("6 式を読む：n = 1e20 で n ln n − n ≈ 4.5e21、(1/2)ln(2πn) ≈ 24", rel(1e20 * math.log(1e20) - 1e20, 4.505e21, 0.001) and rel(0.5 * math.log(2 * math.pi * 1e20), 23.94, 0.002))
Nq, pq_, nq = sp.symbols("N p n", positive=True)
d1 = sp.log(Nq - nq) - sp.log(nq) + sp.log(pq_ / (1 - pq_))
check("6 ステップ3：導関数が0になるのは n = Np、2階は −1/(Npq)", zero(sp.expand_log(d1.subs(nq, Nq * pq_), force=True)) and zero(sp.diff(d1, nq).subs(nq, Nq * pq_) + 1 / (Nq * pq_ * (1 - pq_))) and abs(float(d1.subs({nq: 37 * 0.3, Nq: 37, pq_: 0.3}))) < 1e-12)
check("6 ステップ3：比 P(n+1)/P(n) = (N−n)p/((n+1)q)（N=12, n=4, p=0.3）", rel(binomP(12, 5, 0.3) / binomP(12, 4, 0.3), (12 - 4) * 0.3 / (5 * 0.7), 1e-12))
sg, mu_s, aa_ = sp.symbols("sigma mu a", positive=True)
gauss = sp.exp(-(x - mu_s)**2 / (2 * sg**2)) / sp.sqrt(2 * sp.pi * sg**2)
check("6 ステップ5・定義：全体 1、期待値 μ、分散 σ²", zero(sp.integrate(gauss, (x, -sp.oo, sp.oo)) - 1) and zero(sp.integrate(x * gauss, (x, -sp.oo, sp.oo)) - mu_s) and zero(sp.integrate((x - mu_s)**2 * gauss, (x, -sp.oo, sp.oo)) - sg**2))
check("6 ステップ5：±σ 68.3 %、±2σ 95.4 %、±3σ 99.7 %", rel(math.erf(1 / math.sqrt(2)), 0.6827, 0.001) and rel(math.erf(2 / math.sqrt(2)), 0.9545, 0.001) and rel(math.erf(3 / math.sqrt(2)), 0.9973, 0.001))
check("6 例題：P(50) ≈ 0.0798（正しくは 0.0796）、P(60) ≈ 0.0108（両方）、40〜60 で約 95 %", rel(1 / math.sqrt(50 * math.pi), 0.0798, 0.001) and rel(comb(100, 50) / 2**100, 0.0796, 0.001) and rel(math.exp(-2) / math.sqrt(50 * math.pi), 0.0108, 0.005) and rel(comb(100, 60) / 2**100, 0.0108, 0.005) and 0.94 < sum(comb(100, k) for k in range(40, 61)) / 2**100 < 0.97)
check("6.1：118.0（1.7 % 小さい）、39.91、2.42、42.33", rel(stir(5), 118.02, 0.001) and rel(1 - stir(5) / 120, 0.0165, 0.02) and rel(20 * math.log(20) - 20, 39.91, 0.001) and rel(0.5 * math.log(40 * math.pi), 2.417, 0.001) and rel(math.lgamma(21), 42.336, 0.0005))
check("6.2：∫x² e^(−ax²) = √π/(2a^(3/2))", zero(sp.integrate(x**2 * sp.exp(-aa_ * x**2), (x, -sp.oo, sp.oo)) - sp.sqrt(sp.pi) / (2 * aa_**sp.Rational(3, 2))))
check("6.3：P(200) ≈ 0.0399（ガウス・スターリング・正しい値）、180〜220 で約 0.95", rel(1 / (10 * math.sqrt(2 * math.pi)), 0.0399, 0.002) and rel(1 / math.sqrt(200 * math.pi), 0.0399, 0.002) and rel(comb(400, 200) / 2**400, 0.0399, 0.003) and 0.94 < sum(comb(400, k) for k in range(180, 221)) / 2**400 < 0.97)

# ── 第7節 ─────────────────────────────────────────────
kq, bq, aq = sp.symbols("k b a", positive=True)
phiG = sp.integrate(gauss * sp.exp(sp.I * kq * x), (x, -sp.oo, sp.oo))
check("7 ステップ2：ガウス分布の特性関数 e^(ikμ − σ²k²/2)", zero(sp.simplify(phiG - sp.exp(sp.I * kq * mu_s - sg**2 * kq**2 / 2))))
inv = (1 / (bq + sp.I * x) + 1 / (bq - sp.I * x)) / (2 * sp.pi)
check("7 ステップ5：e^(−b|k|) の逆変換が (1/π) b/(x² + b²)", zero(sp.simplify(inv - bq / (sp.pi * (x**2 + bq**2)))) and zero(sp.integrate(sp.exp(-bq * kq) * sp.exp(-sp.I * kq * x), (kq, 0, sp.oo), conds="none") - 1 / (bq + sp.I * x)))
# 図7.1：N = 3 の和の確率密度（u3）が、一様分布3つの畳み込みと一致（数値）
uu = np.linspace(-1.5, 1.5, 7)
def conv3(s_):
    xs = np.linspace(-0.5, 0.5, 2001); acc = 0
    for x1 in xs:
        acc += max(0.0, 1 - abs(s_ - x1))
    return acc / 2001
def u3(s_):
    a_ = abs(s_)
    return 0.75 - s_ * s_ if a_ <= 0.5 else ((1.5 - a_)**2 / 2 if a_ <= 1.5 else 0.0)
check("7 図7.1：3個の和の確率密度の式（区分的な2次式）", all(abs(conv3(v) - u3(v)) < 2e-3 for v in uu))
check("7 図7.2：半値半幅1のガウスの σ = 1/√(2 ln 2) ≈ 0.849、山の高さ 0.470 と 1/π", rel(1 / math.sqrt(2 * math.log(2)), 0.8493, 0.001) and rel(math.sqrt(2 * math.log(2)) / math.sqrt(2 * math.pi), 0.4697, 0.001))
phiU = sp.integrate(sp.exp(sp.I * kq * x) / (2 * aq), (x, -aq, aq))
check("7.1：φ = sin(ka)/(ka)、展開 1 − a²k²/6", zero(sp.simplify((phiU - sp.sin(kq * aq) / (kq * aq)).rewrite(sp.exp))) and zero(sp.series(sp.sin(kq * aq) / (kq * aq), kq, 0, 4).removeO() - (1 - aq**2 * kq**2 / 6)))
def phiP(l, k): return sum(complex(math.cos(k * n), math.sin(k * n)) * l**n * math.exp(-l) / math.factorial(n) for n in range(80))
import cmath
check("7.2：Σ e^(ikn) λ^n e^(−λ)/n! = exp(λ(e^(ik) − 1))（λ = 2.3, k = 0.7 など）", all(abs(phiP(l, k) - cmath.exp(l * (cmath.exp(1j * k) - 1))) < 1e-12 for l, k in ((2.3, 0.7), (5.0, -1.9), (0.4, 3.0))))
Lq = sp.symbols("L", positive=True)
check("7.3：∫x²p = (b/π)(2L − 2b arctan(L/b))", zero(sp.simplify(sp.integrate(x**2 * bq / (sp.pi * (x**2 + bq**2)), (x, -Lq, Lq)) - bq / sp.pi * (2 * Lq - 2 * bq * sp.atan(Lq / bq)))))

# ── 第8節 ─────────────────────────────────────────────
walks = ["+++-+--+++-----++-----++++++-++-+------+--+---------+-+------+--+-+++++-+++-+++-++--+++++++++--++++-",
         "+++++-+---+--+--+-++-++-+---+----+++-+++++-++++-+-++----+++--++++++++++++----++--++-++--++----+-++-+",
         "+-+---+++-+--++-++---+--+-+++--+++-+----+--------++---+++-++-++++--+--+-++-+-+-++-+--+--+-+-+-------"]
def path(w):
    pos = 0; out = [0]
    for ch in w:
        pos += 1 if ch == "+" else -1; out.append(pos)
    return out
check("8 図8.1：3つの道は100歩、最後の位置 0・14・−12、どこでも |X| ≤ 20（縦軸の範囲）", all(len(w) == 100 for w in walks) and [path(w)[-1] for w in walks] == [0, 14, -12] and max(max(abs(v) for v in path(w)) for w in walks) <= 20)
Pp, tt, aa2, xx2, tau2 = sp.symbols("P t a x tau")
Pf = sp.Function("P")
lhs8 = sp.series(Pf(xx2, tt + tau2), tau2, 0, 2).removeO()
rhs8 = sp.series((Pf(xx2 - aa2, tt) + Pf(xx2 + aa2, tt)) / 2, aa2, 0, 3).removeO()
check("8 ステップ3：右辺の展開は P + (a²/2)∂²P/∂x²（1次の項は消える）", zero(sp.simplify(rhs8.doit() - Pf(xx2, tt) - aa2**2 / 2 * sp.diff(Pf(xx2, tt), xx2, 2))))
Dq = sp.symbols("D", positive=True)
G8 = sp.exp(-xx2**2 / (4 * Dq * tt)) / sp.sqrt(4 * sp.pi * Dq * tt)
tpos = sp.symbols("t", positive=True)
G8p = G8.subs(tt, tpos)
check("8 定理：熱核は拡散方程式を満たし、⟨x²⟩ = 2Dt", zero(sp.diff(G8p, tpos) - Dq * sp.diff(G8p, xx2, 2)) and zero(sp.integrate(xx2**2 * G8p, (xx2, -sp.oo, sp.oo)) - 2 * Dq * tpos))
check("8 図8.2：N = 20 の中心の確率 0.176 と 2a×熱核 ≈ 0.178", rel(comb(20, 10) / 2**20, 0.1762, 0.001) and rel(2 / math.sqrt(2 * math.pi * 20), 0.1784, 0.001))
check("8 例題：t = L²/(2D) = 1e5 s（1日以上）", rel((1e-2)**2 / (2 * 5e-10), 1e5, 1e-12) and 1e5 > 86400)
check("8 よくある誤解：√2 ≈ 1.4", rel(math.sqrt(2), 1.414, 0.001))
d81 = {(2 * n - 4): Fr(comb(4, n), 16) for n in range(5)}
check("8.1：1/16・4/16・6/16・4/16・1/16、⟨X²⟩ = 4a²", [d81[k] for k in (-4, -2, 0, 2, 4)] == [Fr(1, 16), Fr(4, 16), Fr(6, 16), Fr(4, 16), Fr(1, 16)] and sum(k * k * v for k, v in d81.items()) == 4)
check("8.2：分散 4pq a²、p = 0.6 で N > 96", rel(1 - 0.2**2, 0.96, 1e-12) and rel((2 * math.sqrt(0.96) / 0.2)**2, 96.0, 1e-9))
check("8.3：√(2Dt) ≈ 1.9e-3 m、t ≈ 3.3e2 s", rel(math.sqrt(2 * 5e-10 * 3600), 1.897e-3, 0.001) and rel(1e-6 / (6 * 5e-10), 333.3, 0.001))

# ── 第9節 ─────────────────────────────────────────────
import re as _re
src9 = pathlib.Path(__file__).resolve().parents[1].joinpath("sec09.typ").read_text()
blocks = [ln.strip()[2:].rstrip(",").rstrip(")").rstrip(")") for ln in src9.split("#let pts91 =")[1].split("#let fig91")[0].splitlines() if ln.startswith("  ((")]
def corr(pts):
    xs = [p_[0] for p_ in pts]; ys = [p_[1] for p_ in pts]
    mx = sum(xs) / len(xs); my = sum(ys) / len(ys)
    sxy = sum((a_ - mx) * (b_ - my) for a_, b_ in pts) / len(pts)
    return sxy / math.sqrt(sum((a_ - mx)**2 for a_ in xs) / len(xs) * sum((b_ - my)**2 for b_ in ys) / len(ys))
parsed = [[tuple(float(v) for v in q.split(", ")) for q in b_.split("), (")] for b_ in blocks]
check("9 図9.1：40 個ずつ、標本の相関係数 −0.01・0.74・−0.74、|x|・|y| < 2.6", [len(q) for q in parsed] == [40, 40, 40] and [round(corr(q), 2) for q in parsed] == [-0.01, 0.74, -0.74] and all(abs(a_) < 2.6 and abs(b_) < 2.6 for q in parsed for a_, b_ in q))
X_, Y_ = sp.symbols("X Y")
ax_, by_ = sp.symbols("a b")
check("9 式を読む：f = X^m Y^n なら f_x = m f/X、f_y = n f/Y", zero(sp.diff(X_**3 * Y_**-2, X_) - 3 * X_**3 * Y_**-2 / X_) and zero(sp.diff(X_**3 * Y_**-2, Y_) - (-2) * X_**3 * Y_**-2 / Y_))
g9 = 4 * math.pi**2 * 1.000 / 2.007**2
r9 = math.sqrt((0.002 / 1.000)**2 + (2 * 0.005 / 2.007)**2)
check("9 例題：g ≈ 9.801、相対 5.4e-3、σ_g ≈ 0.05、寄与の比 ≈ 6", rel(g9, 9.801, 0.0005) and rel(r9, 5.37e-3, 0.005) and rel(g9 * r9, 0.0526, 0.01) and rel((2 * 0.005 / 2.007)**2 / (0.002)**2, 6.2, 0.02) and rel((2 * 0.005 / 2.007)**2, 2.48e-5, 0.002))
check("9.1：5、√37 ≈ 6.1、√13 ≈ 3.6", rel(math.sqrt(37), 6.08, 0.002) and rel(math.sqrt(13), 3.61, 0.002))
check("9.2：K = 9.00 J、相対 0.041、σ_K ≈ 0.37 J、寄与の比 16", rel(math.sqrt(1e-4 + 1.6e-3), 0.0412, 0.002) and rel(9 * math.sqrt(1e-4 + 1.6e-3), 0.371, 0.003) and rel(1.6e-3 / 1e-4, 16, 1e-12))
Nn9 = 5
xs9 = sp.symbols("x1:6"); mu9 = sp.symbols("mu")
xb = sum(xs9) / Nn9
check("9.3(1)：Σ(x−x̄)² = Σ(x−μ)² − N(x̄−μ)²（N = 5）", zero(sp.expand(sum((xi - xb)**2 for xi in xs9) - (sum((xi - mu9)**2 for xi in xs9) - Nn9 * (xb - mu9)**2))))

# ── 第10節 ────────────────────────────────────────────
def lsq(xs, ys):
    N_ = len(xs); Sx = sum(xs); Sxx = sum(v * v for v in xs); Sy = sum(ys); Sxy = sum(a_ * b_ for a_, b_ in zip(xs, ys))
    D_ = N_ * Sxx - Sx * Sx
    return (N_ * Sxy - Sx * Sy) / D_, (Sxx * Sy - Sx * Sxy) / D_, D_, Sxx, N_
xs10 = [1, 2, 3, 4, 5]; ys10 = [2.1, 3.9, 6.2, 7.8, 10.1]
a10, b10, D10, Sxx10, N10 = lsq(xs10, ys10)
check("10 例題：S_xy = 110.2、Δ = 50、a = 1.99、b = 0.05、σ_a ≈ 0.06、σ_b ≈ 0.21", abs(sum(a_ * b_ for a_, b_ in zip(xs10, ys10)) - 110.2) < 1e-9 and D10 == 50 and rel(a10, 1.99, 1e-9) and rel(b10, 0.05, 1e-6) and rel(0.2 * math.sqrt(5 / 50), 0.0632, 0.001) and rel(0.2 * math.sqrt(55 / 50), 0.2098, 0.001))
coef = np.polyfit(xs10, ys10, 1)
check("10 例題：numpy の当てはめと一致", rel(coef[0], 1.99, 1e-9) and rel(coef[1], 0.05, 1e-6))
res10 = [y_ - (a10 * x_ + b10) for x_, y_ in zip(xs10, ys10)]
check("10 式を読む：残差から s = √(Σr²/(N−2)) ≈ 0.19（σ = 0.2 と合う）", rel(math.sqrt(sum(r_ * r_ for r_ in res10) / 3), 0.189, 0.01))
xs_s = sp.symbols("x1:5"); ys_s = sp.symbols("y1:5"); a_s, b_s = sp.symbols("a b")
Ssum = sum((yy - a_s * xx - b_s)**2 for xx, yy in zip(xs_s, ys_s))
sol10 = sp.solve([sp.diff(Ssum, a_s), sp.diff(Ssum, b_s)], [a_s, b_s])
Sx_s = sum(xs_s); Sxx_s = sum(v**2 for v in xs_s); Sy_s = sum(ys_s); Sxy_s = sum(xx * yy for xx, yy in zip(xs_s, ys_s)); D_s = 4 * Sxx_s - Sx_s**2
check("10 ステップ2：正規方程式の解（N = 4、記号で）", zero(sol10[a_s] - (4 * Sxy_s - Sx_s * Sy_s) / D_s) and zero(sol10[b_s] - (Sxx_s * Sy_s - Sx_s * Sxy_s) / D_s))
xb_s = Sx_s / 4
cs = [(xx - xb_s) / sum((v - xb_s)**2 for v in xs_s) for xx in xs_s]
check("10 ステップ3：Σc_i² = N/Δ、Σ(1/N − x̄c_i)² = S_xx/Δ", zero(sum(c_**2 for c_ in cs) - 4 / D_s) and zero(sum((sp.Rational(1, 4) - xb_s * c_)**2 for c_ in cs) - Sxx_s / D_s))
check("10.1：a = 27.9/14 ≈ 1.99、σ_a ≈ 0.027", rel(27.9 / 14, 1.993, 0.001) and rel(0.1 / math.sqrt(14), 0.0267, 0.002))
a2, b2, D2, Sxx2, N2 = lsq([0, 1, 2, 3], [1.0, 2.9, 5.1, 7.0])
check("10.2：a = 2.02、b = 0.97、σ_a ≈ 0.045、σ_b ≈ 0.084", rel(a2, 2.02, 1e-9) and rel(b2, 0.97, 1e-9) and D2 == 20 and rel(0.1 * math.sqrt(4 / 20), 0.0447, 0.002) and rel(0.1 * math.sqrt(14 / 20), 0.0837, 0.002))
lnN = [math.log(v) for v in (1000, 600, 370, 220)]
a3, b3, D3, Sxx3, N3 = lsq([0, 10, 20, 30], lnN)
check("10.3(3)：ln N = 6.908・6.397・5.914・5.394、S_y ≈ 24.61、S_xy ≈ 344.05、a ≈ −0.0503、τ ≈ 20 s", all(abs(a_ - b_) < 6e-4 for a_, b_ in zip(lnN, [6.908, 6.397, 5.914, 5.394])) and rel(sum(lnN), 24.61, 0.001) and rel(sum(t_ * y_ for t_, y_ in zip([0, 10, 20, 30], lnN)), 344.05, 0.0005) and rel(a3, -0.0503, 0.002) and rel(-1 / a3, 19.9, 0.01))

# ── 入口テスト ────────────────────────────────────────
xs = sp.symbols("x", positive=True)
check("入口1：∫0^1 x e^(−x²) dx = (1 − 1/e)/2 ≈ 0.316、∫0^∞ x e^(−x) dx = 1",
      zero(sp.integrate(xs * sp.exp(-xs**2), (xs, 0, 1)) - (1 - sp.exp(-1)) / 2) and rel((1 - math.exp(-1)) / 2, 0.316, 0.002)
      and zero(sp.integrate(xs * sp.exp(-xs), (xs, 0, sp.oo)) - 1))
check("入口2：1 + 0.1 + 0.005 + 0.000167 = 1.10517（e^0.1 = 1.1051709）、n ln(1 + 2/n) → 2、(1 + 2/n)^n → e² ≈ 7.39",
      abs(1 + 0.1 + 0.005 + 0.1**3 / 6 - 1.10517) < 5e-6 and abs(math.exp(0.1) - 1.10517) < 5e-6
      and abs(1e7 * math.log1p(2e-7) - 2) < 1e-6 and abs(math.e**2 - 7.39) < 0.005)
check("入口3：df = 9×0.01 + 12×0.02 = 0.33、正確には 0.332004（差 0.002）",
      abs(9 * 0.01 + 12 * 0.02 - 0.33) < 1e-12 and abs(2.01 * 3.02**2 - 18 - 0.332004) < 1e-9)
a_ = sp.symbols("a", positive=True); x_ = sp.symbols("x", real=True); k_ = sp.symbols("k", real=True)
check("入口4：∫x² e^(−ax²) dx = (1/(2a))√(π/a)、e^(−|x|) の変換は 2/(1 + k²)",
      zero(sp.integrate(x_**2 * sp.exp(-a_ * x_**2), (x_, -sp.oo, sp.oo)) - sp.sqrt(sp.pi / a_) / (2 * a_))
      and zero(sp.simplify(1 / (1 - sp.I * k_) + 1 / (1 + sp.I * k_) - 2 / (1 + k_**2))))
A5 = sp.Matrix([[3, 1], [1, 1]])
t_, D_ = sp.symbols("t D", positive=True)
G5 = sp.exp(-x_**2 / (4 * D_ * t_)) / sp.sqrt(4 * sp.pi * D_ * t_)
check("入口5：A⁻¹ = (1/2)[[1, −1], [−1, 3]]、解は (1, 2)、熱核は拡散方程式を満たす",
      A5.inv() == sp.Matrix([[1, -1], [-1, 3]]) / 2 and A5.inv() * sp.Matrix([5, 3]) == sp.Matrix([1, 2])
      and zero(sp.diff(G5, t_) - D_ * sp.diff(G5, x_, 2)))

# ── 到達テスト ────────────────────────────────────────
pB1 = 0.020 * 0.95 + 0.980 * 0.030
pBB = 0.020 * 0.95**2 + 0.980 * 0.030**2
check("到達1：P(B1) = 0.0484、P(D|B1) ≈ 0.39、P(B1∩B2) ≈ 0.01893、P(D|B1∩B2) ≈ 0.95、P(B1)² ≈ 0.0023（独立でない）",
      abs(pB1 - 0.0484) < 1e-12 and abs(0.019 / pB1 - 0.39) < 0.005 and abs(pBB - 0.01893) < 5e-6
      and abs(0.01805 / pBB - 0.95) < 0.005 and abs(pB1**2 - 0.0023) < 5e-5 and abs(pBB / pB1 - 0.39) < 0.005)
th_ = sp.symbols("theta", positive=True); u_ = sp.symbols("u", real=True)
check("到達2：∫(1/2)sinθ = 1、θ < π/3 は 1/4、U = cosΘ は一様 1/2、⟨U⟩ = 0、⟨U²⟩ = 1/3、300 個の和の σ = 10",
      zero(sp.integrate(sp.sin(th_) / 2, (th_, 0, sp.pi)) - 1) and zero(sp.integrate(sp.sin(th_) / 2, (th_, 0, sp.pi / 3)) - sp.Rational(1, 4))
      and zero(sp.integrate(u_ / 2, (u_, -1, 1))) and zero(sp.integrate(u_**2 / 2, (u_, -1, 1)) - sp.Rational(1, 3))
      and abs(math.sqrt(300 / 3) - 10) < 1e-12)
lam3 = 2.5
pois = [math.exp(-lam3) * lam3**n / math.factorial(n) for n in range(4)]
check("到達3：Np = 2.5、P(0..3) = 0.082・0.205・0.257・0.214、2% には λ = 2.5×10³ で 1.0×10³ s、待ち時間 > 1 s は e^(−2.5) ≈ 0.082 = P(0)、平均 0.40 s",
      abs(1.0e10 * 2.5e-10 - 2.5) < 1e-12 and all(abs(a - b) < 6e-4 for a, b in zip(pois, [0.082, 0.205, 0.257, 0.214]))
      and abs(1 / math.sqrt(2.5e3) - 0.02) < 1e-12 and abs(2.5e3 / 2.5 - 1.0e3) < 1e-9 and abs(math.exp(-2.5) - 0.082) < 5e-4 and abs(1 / 2.5 - 0.40) < 1e-12)
n_ = sp.symbols("n", positive=True)
fx = n_ * sp.log(xs) - xs
check("到達4(1)：f = n ln x − x の山は x = n、f''(n) = −1/n（スターリングの公式の導き方）",
      zero(sp.diff(fx, xs).subs(xs, n_)) and zero(sp.diff(fx, xs, 2).subs(xs, n_) + 1 / n_))
from math import comb, lgamma, log, exp, erf, sqrt, pi
def binom_p(N, p, n): return exp(lgamma(N + 1) - lgamma(n + 1) - lgamma(N - n + 1) + n * log(p) + (N - n) * log(1 - p))
check("到達4(2)(4)：N = 900、p = 0.1 で P(90) ≈ 1/√(2π·81) ≈ 0.0443（正確 0.0443）、72〜108 は ±2σ で ≈ 0.95（正確 0.960、71.5〜108.5 の積分 0.960）",
      abs(1 / sqrt(2 * pi * 81) - 0.0443) < 5e-5 and abs(binom_p(900, 0.1, 90) - 0.0443) < 5e-5
      and abs(sum(binom_p(900, 0.1, n) for n in range(72, 109)) - 0.960) < 5e-4 and abs(erf(18.5 / 9 / sqrt(2)) - 0.960) < 5e-4
      and abs(erf(2 / sqrt(2)) - 0.954) < 5e-4)
Nn = sp.symbols("N", positive=True); pp, qq = sp.symbols("p q", positive=True)
mterm = Nn * sp.log(Nn) - Nn * pp * sp.log(Nn * pp) - Nn * qq * sp.log(Nn * qq) + Nn * pp * sp.log(pp) + Nn * qq * sp.log(qq)
check("到達4(2)(3)：p + q = 1 で m ln m の項は消え、ln P の2階微分は −1/(Npq)",
      zero(sp.expand_log(mterm.subs(qq, 1 - pp), force=True).subs(pp, sp.Rational(1, 10)).subs(Nn, 900))
      and zero((-1 / (Nn * qq) - 1 / (Nn * pp)).subs(qq, 1 - pp) + 1 / (Nn * pp * (1 - pp))))
kk = sp.symbols("k", real=True)
phi5 = sp.integrate(sp.exp(-xs) * sp.exp(sp.I * kk * xs), (xs, 0, sp.oo), conds="none")
ser5 = sp.series(1 / (1 - sp.I * kk), kk, 0, 3).removeO()
Nbig = 10**6
phiZ = complex(sp.N(sp.exp(-sp.I * 0.7 * sp.sqrt(Nbig)) * (1 - sp.I * 0.7 / sp.sqrt(Nbig))**(-Nbig)))
check("到達5：φ = 1/(1 − ik)、展開 1 + ik − k² で ⟨X⟩ = 1・⟨X²⟩ = 2・分散1、Z の特性関数は e^(−k²/2) に近づく（N = 10⁶、k = 0.7）、ローレンツ型の平均は同じ形",
      zero(sp.simplify(phi5 - 1 / (1 - sp.I * kk))) and zero(sp.expand(ser5 - (1 + sp.I * kk - kk**2)))
      and abs(phiZ - math.exp(-0.49 / 2)) < 1e-3 and abs(math.exp(-1.0 * 0.7 / 5) ** 5 - math.exp(-0.7)) < 1e-12)
aa_, tau_ = sp.symbols("a tau", positive=True)
Pf = sp.Function("P")
lhs = sp.series(Pf(x_, t_ + tau_), tau_, 0, 2).removeO()
check("到達6：⟨X_N⟩ = 0、⟨X_N²⟩ = Na²、D = a²/(2τ)、50 歩で原点 0.1123 と熱核 0.1128、3次元で 42 s",
      abs(comb(50, 25) / 2**50 - 0.1123) < 5e-5 and abs(2 / sqrt(100 * pi) - 0.1128) < 5e-5
      and abs((1.0e-5) ** 2 / (6 * 4e-13) - 42) < 0.5
      and zero(sp.series((Pf(x_ - aa_, t_) + Pf(x_ + aa_, t_)) / 2, aa_, 0, 3).removeO().doit() - Pf(x_, t_) - aa_**2 / 2 * sp.diff(Pf(x_, t_), x_, 2)))
V7 = math.pi * 2.0**2 * 6.0 / 4
r2 = (2 * 0.01 / 2.0) ** 2 + (0.02 / 6.0) ** 2
check("到達7：0.06/√9 = 0.02、V = 6π ≈ 18.85、σ_V ≈ 0.20（独立）、相関 0.5 で 0.23、−0.5 で 0.17",
      abs(0.06 / 3 - 0.02) < 1e-12 and abs(V7 - 18.85) < 0.005 and abs(V7 * math.sqrt(r2) - 0.20) < 0.005
      and abs(V7 * math.sqrt(r2 + 4 * 0.5 * 0.005 * 0.02 / 6) - 0.23) < 0.005 and abs(V7 * math.sqrt(r2 - 4 * 0.5 * 0.005 * 0.02 / 6) - 0.17) < 0.005
      and abs(r2 - 1.11e-4) < 1e-6 and abs(4 * 0.005 * 0.02 / 6 - 0.67e-4) < 1e-6)
xv8 = [1.0, 2.0, 3.0, 4.0, 5.0, 6.0]; yv8 = [0.22, 0.39, 0.61, 0.80, 0.98, 1.21]
Sx8, Sy8 = sum(xv8), sum(yv8); Sxx8 = sum(v * v for v in xv8); Sxy8 = sum(p * q for p, q in zip(xv8, yv8)); D8 = 6 * Sxx8 - Sx8**2
a8 = (6 * Sxy8 - Sx8 * Sy8) / D8; b8 = (Sxx8 * Sy8 - Sx8 * Sxy8) / D8
a80 = Sxy8 / Sxx8; sa80 = 0.02 / math.sqrt(Sxx8)
check("到達8：S = 21・91・4.21・18.19、Δ = 105、a ≈ 0.197、b ≈ 0.011、σ_a ≈ 0.0048、σ_b ≈ 0.019、原点を通る a ≈ 0.1999・σ_a ≈ 0.0021、R = 5.00 ± 0.05 kΩ（0.052）",
      abs(Sx8 - 21) < 1e-9 and abs(Sxx8 - 91) < 1e-9 and abs(Sy8 - 4.21) < 1e-9 and abs(Sxy8 - 18.19) < 1e-9 and abs(D8 - 105) < 1e-9
      and abs(a8 - 0.197) < 5e-4 and abs(b8 - 0.011) < 5e-4
      and abs(0.02 * math.sqrt(6 / 105) - 0.0048) < 5e-5 and abs(0.02 * math.sqrt(91 / 105) - 0.019) < 5e-4
      and abs(a80 - 0.1999) < 5e-5 and abs(sa80 - 0.0021) < 5e-5 and abs(1 / a80 - 5.00) < 0.005 and abs(sa80 / a80**2 - 0.052) < 5e-4 and abs(b8) < 0.02 * math.sqrt(91 / 105))

# ===== 審査のあとに足した検算（第34巻の審査役の申し送りから） =====
from scipy.integrate import quad
tau_s = sp.symbols("tau_s", positive=True); t_s = sp.symbols("t_s", positive=True)
check("追加 第3節 ステップ4：⟨T²⟩ = 2τ²（指数分布）",
      zero(sp.integrate(t_s**2 * sp.exp(-t_s / tau_s) / tau_s, (t_s, 0, sp.oo)) - 2 * tau_s**2))
check("追加 別冊 2.2(2)：0.6065 − 0.2231 = 0.3834 ≈ 0.383",
      abs(math.exp(-0.5) - 0.6065) < 5e-5 and abs(math.exp(-1.5) - 0.2231) < 5e-5 and abs(math.exp(-0.5) - math.exp(-1.5) - 0.3834) < 5e-5)
check("追加 第5節：ポアソン分布の和は1、⟨n(n−1)⟩ = λ²、分散 λ（λ = 2.5）",
      abs(sum(math.exp(-2.5) * 2.5**n / math.factorial(n) for n in range(60)) - 1) < 1e-12
      and abs(sum(n * (n - 1) * math.exp(-2.5) * 2.5**n / math.factorial(n) for n in range(60)) - 6.25) < 1e-10)
g105 = math.lgamma(11.5); st105 = 10.5 * math.log(10.5) - 10.5 + 0.5 * math.log(2 * math.pi * 10.5)
check("追加 第6節：整数でない n でも Γ(n+1) のスターリング近似が使える（n = 10.5 で ln の差 < 0.01）", abs(g105 - st105) < 0.01)
b_l = 1.0
check("追加 第7節：ローレンツ型 b/(π(x²+b²)) の全確率1、半値の点 ±b",
      abs(quad(lambda x: b_l / (math.pi * (x * x + b_l * b_l)), -math.inf, math.inf)[0] - 1) < 1e-9 and abs((b_l / (math.pi * 2 * b_l * b_l)) / (1 / (math.pi * b_l)) - 0.5) < 1e-12)
om = list(itertools.product("HT", repeat=2))
PA = lambda ev: sum(1 for w in om if ev(w)) / 4
evA = lambda w: w[0] == "H"; evB = lambda w: w[1] == "H"; evC = lambda w: w[0] == w[1]
check("追加 第1節：2つずつ独立でも3つの積が成り立たない例（2枚の硬貨、A＝1枚目が表、B＝2枚目が表、C＝同じ面）",
      all(abs(PA(lambda w, e=e, f=f: e(w) and f(w)) - PA(e) * PA(f)) < 1e-12 for e, f in ((evA, evB), (evA, evC), (evB, evC)))
      and abs(PA(lambda w: evA(w) and evB(w) and evC(w)) - PA(evA) * PA(evB) * PA(evC)) > 0.1)

print("すべて OK" if ok_all else "NG があります")
