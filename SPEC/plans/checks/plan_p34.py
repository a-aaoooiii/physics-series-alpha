"""問題集 第34巻の目次案（/tmp/plans/p34.md）と読み物の目次案（r34.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import itertools
import math
import sys
from fractions import Fraction as F

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad
from scipy.optimize import brentq, minimize_scalar
from scipy.special import gammainc, gammaln
from scipy.stats import binom, norm, poisson

pi = math.pi
E = math.e
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


# ───────── 基本1：2台の検出器
nA, nB, nAB = 720, 600, 540
check("基本1 効率 A 0.90、B 0.75", nAB / nB == 0.90 and nAB / nA == 0.75)
check("基本1 通った数 800", nA * nB / nAB == 800)
check("基本1 どちらも逃した数 20（2通り）", 800 - (nA + nB - nAB) == 20 and rel(800 * 0.1 * 0.25, 20, 1e-12))
a_ = 400 * 0.9 + 400 * 0.3
ab_ = 400 * 0.81 + 400 * 0.09
check("基本1 2種類まざり：各480、両方360", rel(a_, 480, 1e-12) and rel(ab_, 360, 1e-12))
check("基本1 2種類まざり：効率の見積もり 0.75（本当の平均 0.60）、通った数 640（本当は800）", rel(ab_ / a_, 0.75, 1e-12) and rel(a_ / 800, 0.6, 1e-12) and rel(a_ * a_ / ab_, 640, 1e-12))

# ───────── 基本2：2つの出口と1つの寿命
t = sp.symbols("t", positive=True)
lA, lB = sp.Rational(1, 3), sp.Rational(1, 6)
check("基本2 合わせた割合 1/2 → 平均寿命 2.0 h", 1 / (lA + lB) == 2)
check("基本2 A が先に起こる確率 2/3", sp.integrate(lA * sp.exp(-lA * t) * sp.exp(-lB * t), (t, 0, sp.oo)) == sp.Rational(2, 3))
dens = lA * sp.exp(-lA * t) * sp.exp(-lB * t)
tot = (lA + lB) * sp.exp(-(lA + lB) * t)
check("基本2 時刻 t に崩壊したとき A の道である確率は t によらず 2/3", zero(dens / tot - sp.Rational(2, 3)))
check("基本2 A の道だけの時刻の平均も 2.0 h", zero(sp.integrate(t * dens, (t, 0, sp.oo)) / sp.Rational(2, 3) - 2))

# ───────── 基本3：ばらつきと慣性モーメント
x, c, mu, L, M, m1, m2, d = sp.symbols("x c mu L M m1 m2 d", positive=True)
EX, EX2 = sp.symbols("EX EX2")
check("基本3 ⟨(X−c)²⟩ = σ² + (μ−c)²", zero((EX2 - 2 * c * EX + c ** 2) - ((EX2 - EX ** 2) + (EX - c) ** 2)))
var_u = sp.integrate((x - L / 2) ** 2 / L, (x, 0, L))
check("基本3 棒：中心 ML²/12、端 ML²/3", zero(var_u - L ** 2 / 12) and zero(var_u + (L / 2) ** 2 - L ** 2 / 3))
p1 = m1 / (m1 + m2)
mean = (1 - p1) * d
v2 = p1 * mean ** 2 + (1 - p1) * (d - mean) ** 2
check("基本3 2つの球：分散 m1m2d²/M²、I = 換算質量×d²", zero(v2 - m1 * m2 * d ** 2 / (m1 + m2) ** 2) and zero((m1 + m2) * v2 - m1 * m2 / (m1 + m2) * d ** 2))
check("基本3 分散は p(1−p)d²（二項分布の1回ぶん）", zero(v2 - p1 * (1 - p1) * d ** 2))

# ───────── 基本4：多数決
p = sp.symbols("p")
f3 = sum(sp.binomial(3, k) * p ** k * (1 - p) ** (3 - k) for k in (2, 3))
f5 = sum(sp.binomial(5, k) * p ** k * (1 - p) ** (5 - k) for k in (3, 4, 5))
check("基本4 3回：3p²−2p³、p=0.1 で 0.028", zero(f3 - (3 * p ** 2 - 2 * p ** 3)) and f3.subs(p, sp.Rational(1, 10)) == sp.Rational(28, 1000))
check("基本4 5回：p=0.1 で 0.0086", rel(float(f5.subs(p, sp.Rational(1, 10))), 0.00856, 1e-3))
check("基本4 f−p = p(1−p)(2p−1)、交点 0,1/2,1", zero(f3 - p - p * (1 - p) * (2 * p - 1)))
check("基本4 N=25, p=0.1：平均 2.5、標準偏差 1.5、12.5 までのへだたり 6.7σ", rel(math.sqrt(25 * .09), 1.5, 1e-9) and rel(10 / 1.5, 6.7, 0.01))

# ───────── 基本5：いちばん近い隣
n = 400.0
r_ = sp.symbols("r", positive=True)
ns = sp.symbols("n", positive=True)
pr = 2 * sp.pi * ns * r_ * sp.exp(-sp.pi * ns * r_ ** 2)
check("基本5 密度の積分は1", zero(sp.integrate(pr, (r_, 0, sp.oo)) - 1))
check("基本5 最大は r = 1/√(2πn)", zero(sp.diff(pr, r_).subs(r_, 1 / sp.sqrt(2 * sp.pi * ns))))
check("基本5 平均 1/(2√n)", zero(sp.integrate(sp.exp(-sp.pi * ns * r_ ** 2), (r_, 0, sp.oo)) - 1 / (2 * sp.sqrt(ns))) and zero(sp.integrate(r_ * pr, (r_, 0, sp.oo)) - 1 / (2 * sp.sqrt(ns))))
check("基本5 n=400：いちばん多い 2.0 cm、平均 2.5 cm、格子 5.0 cm", rel(100 / math.sqrt(2 * pi * n), 2.0, 0.01) and rel(100 / (2 * math.sqrt(n)), 2.5, 1e-9) and rel(100 / math.sqrt(n), 5.0, 1e-9))

# ───────── 基本6：2つの山
s, D = sp.symbols("sigma d", positive=True)
X = sp.symbols("x", real=True)
g = lambda u: sp.exp(-u ** 2 / (2 * s ** 2)) / sp.sqrt(2 * sp.pi * s ** 2)
mix = (g(X - D) + g(X + D)) / 2
check("基本6 分散 σ² + d²", zero(sp.integrate(sp.expand((X + D) ** 2) * g(X), (X, -sp.oo, sp.oo)) - (s ** 2 + D ** 2)))
curv = sp.simplify(sp.diff(mix, X, 2).subs(X, 0) / mix.subs(X, 0))
check("基本6 x=0 の曲がりは (d²−σ²)/σ⁴ の符号", zero(curv - (D ** 2 - s ** 2) / s ** 4))
ratio = sp.simplify(sp.diff(mix, X) / mix + (X - D * sp.tanh(X * D / s ** 2)) / s ** 2)
check("基本6 p' = 0 は x = d tanh(xd/σ²)", abs(complex(ratio.subs({X: 0.7, D: 1.3, s: 0.9}))) < 1e-12 and abs(complex(ratio.subs({X: -1.1, D: 0.4, s: 1.2}))) < 1e-12)
top = brentq(lambda u: u - 2 * math.tanh(2 * u), 1, 3)
h = lambda u, dd: (math.exp(-(u - dd) ** 2 / 2) + math.exp(-(u + dd) ** 2 / 2)) / 2
check("基本6 d=2σ：山は x≈2.00σ、谷は山の 0.27 倍", rel(top, 2.0, 0.002) and rel(h(0, 2) / h(top, 2), 0.27, 0.01))
check("基本6 d=0.5σ, σ：x=0 の高さは1つの山の 0.88、0.61 倍", rel(h(0, .5), 0.88, 0.01) and rel(h(0, 1), 0.61, 0.01))

# ───────── 基本7：装置のぼけ
check("基本7 ガウス 5,3→4、ローレンツ 5,3→2", math.sqrt(25 - 9) == 4 and 5 - 3 == 2)
k = sp.symbols("k", real=True)
sX, sE = sp.symbols("s_X s_E", positive=True)
prod = sp.series(sp.exp(-sX ** 2 * k ** 2 / 2) * sp.exp(-sE ** 2 * k ** 2 / 2), k, 0, 4).removeO()
check("基本7 2次の係数が足し算（−(σ_X²+σ_E²)/2）", zero(prod.coeff(k, 2) + (sX ** 2 + sE ** 2) / 2))
conv = quad(lambda u: 1 / pi * 2 / (u * u + 4) * 1 / pi * 3 / ((1.7 - u) ** 2 + 9), -np.inf, np.inf)[0]
check("基本7 ローレンツ b=2 と b=3 の畳み込みは b=5", rel(conv, 5 / pi / (1.7 ** 2 + 25), 1e-6))

# ───────── 基本8：からまった鎖
N, b = 1e4, 0.60
check("基本8 √⟨R²⟩ = 60 nm、伸ばすと 6.0 μm", rel(math.sqrt(N) * b, 60, 1e-9) and rel(N * b / 1000, 6.0, 1e-9))
dens0 = (3 / (2 * pi * N * b * b)) ** 1.5
check("基本8 1成分の分散 Nb²/3 から、両端が b 以内 1.4×10⁻⁶", rel(dens0 * 4 * pi / 3 * b ** 3, 1.4e-6, 0.02) and rel(math.sqrt(6 / pi), dens0 * 4 * pi / 3 * b ** 3 * N ** 1.5, 1e-9))
check("基本8 √(6/π) ≈ 1.38", rel(math.sqrt(6 / pi), 1.38, 0.002))
check("基本8 詰まり具合 N/(N^{3/2}) = N^{-1/2}：4分の1の長さで大きさ1/2、詰まり2倍", (0.25 ** 0.5 == 0.5) and rel(0.25 / 0.25 ** 1.5, 2, 1e-12))

# ───────── 基本9：天びん
sg = 2.0
check("基本9 A=50.002 g、B=30.001 g", rel((80.003 + 20.001) / 2, 50.002, 1e-9) and rel((80.003 - 20.001) / 2, 30.001, 1e-9))
check("基本9 ばらつき σ/√2 = 1.4 mg、共分散0", rel(sg / math.sqrt(2), 1.4, 0.02) and (sg ** 2 - sg ** 2) / 4 == 0)
check("基本9 A と A+B から：B は √2σ = 2.8 mg、相関係数 −1/√2", rel(math.sqrt(2) * sg, 2.8, 0.02) and rel(-sg ** 2 / (sg * math.sqrt(2) * sg), -1 / math.sqrt(2), 1e-12))

# ───────── 基本10：どこで測るか
xa, xb = np.array([0, 1, 2, 3.]), np.array([0, 0, 3, 3.])
Q = lambda v: ((v - v.mean()) ** 2).sum()
check("基本10 Σ(x−x̄)² は 5 と 9、σ_a は 0.45σ と 0.33σ（比 0.75）", rel(Q(xa), 5, 1e-12) and rel(Q(xb), 9, 1e-12) and rel(1 / math.sqrt(5), .45, .01) and rel(1 / 3, .33, .011) and rel(math.sqrt(5) / 3, .75, .01))
ya, yb = 1 + xa ** 2, 1 + xb ** 2
pa, pb = np.polyfit(xa, ya, 1), np.polyfit(xb, yb, 1)
check("基本10 y=1+x² の4点：y=3x、残差 1,−1,−1,1", np.allclose(pa, [3, 0]) and np.allclose(ya - np.polyval(pa, xa), [1, -1, -1, 1]))
check("基本10 両端だけ：y=3x+1、残差は全部0", np.allclose(pb, [3, 1]) and np.allclose(yb - np.polyval(pb, xb), 0))

# ───────── 標準1：混ぜた名札
def fixed(Nn):
    cnt = {}
    for q in itertools.permutations(range(Nn)):
        z = sum(q[i] == i for i in range(Nn))
        cnt[z] = cnt.get(z, 0) + 1
    return cnt


c4 = fixed(4)
check("標準1 N=4 の数 9,8,6,0,1（24通り）", [c4.get(i, 0) for i in range(5)] == [9, 8, 6, 0, 1])
for Nn in (2, 3, 4, 5, 6):
    cc = fixed(Nn)
    tt = math.factorial(Nn)
    m_ = F(sum(i * v for i, v in cc.items()), tt)
    v_ = F(sum(i * i * v for i, v in cc.items()), tt) - m_ ** 2
    check(f"標準1 N={Nn} 期待値1、分散1", m_ == 1 and v_ == 1)
Ns = sp.symbols("N", positive=True)
cov = 1 / (Ns * (Ns - 1)) - 1 / Ns ** 2
check("標準1 共分散 1/(N²(N−1))、合計の分散1", zero(cov - 1 / (Ns ** 2 * (Ns - 1))) and zero(Ns * (1 / Ns) * (1 - 1 / Ns) + Ns * (Ns - 1) * cov - 1))
check("標準1 独立だと思うと分散 1−1/N：N=4 で 0.75", 4 * .25 * .75 == .75)
c5 = fixed(5)
check("標準1 0人の確率 N=4 0.375、N=5 0.367、1/e 0.368", 9 / 24 == .375 and rel(c5[0] / 120, .367, .001) and rel(1 / E, .368, .001))
check("標準1 ポアソン P(1)=0.368、P(2)=0.184、P(3)=0.061（N=5 は 45,20,10 /120）", [c5.get(i, 0) for i in range(6)] == [44, 45, 20, 10, 0, 1] and rel(1 / (2 * E), .184, .002) and rel(1 / (6 * E), .061, .01))

# ───────── 標準2：長い間隔に当たりやすい
ta = sp.symbols("tau", positive=True)
Ls = sp.symbols("L", positive=True)
ps = Ls * sp.exp(-Ls / ta) / ta ** 2
check("標準2 p*(L) = L e^{−L/τ}/τ² の積分1、平均2τ、最大は L=τ", zero(sp.integrate(ps, (Ls, 0, sp.oo)) - 1) and zero(sp.integrate(Ls * ps, (Ls, 0, sp.oo)) - 2 * ta) and zero(sp.diff(ps, Ls).subs(Ls, ta)))
u = sp.symbols("u", positive=True)
check("標準2 前と後の待ち時間の和（畳み込み）が同じ式", zero(sp.integrate(sp.exp(-u / ta) / ta * sp.exp(-(Ls - u) / ta) / ta, (u, 0, Ls)) - ps))
check("標準2 5分と15分：平均の待ち 6.25 分、当たる間隔の平均 12.5 分", (25 + 225) / 2 / 20 == 6.25 and (25 + 225) / 2 / 10 == 12.5)
check("標準2 (μ/2)(1+σ²/μ²)：σ=0 で5、σ=5 で6.25、σ=10 で10", [5 * (1 + sg_ ** 2 / 100) for sg_ in (0, 5, 10)] == [5, 6.25, 10])
check("標準2 15分の間隔に当たる確率 3/4", 15 / 20 == .75)

# ───────── 標準3：空の小部屋
Md = 20000
lam = math.log(5)
check("標準3 λ=ln5=1.61、粒の数 3.2×10⁴", rel(lam, 1.61, .001) and rel(Md * lam, 3.2e4, .01))
check("標準3 空の数の標準偏差 √3200 ≈ 57", rel(math.sqrt(Md * .2 * .8), 57, .01))
check("標準3 σ_λ ≈ 0.0141、割合 0.9%", rel(math.sqrt(3200) / 4000, .0141, .01) and rel(math.sqrt(3200) / 4000 / lam, .009, .03))
check("標準3 粒の数 (3.22±0.03)×10⁴", rel(Md * lam, 3.22e4, .001) and rel(Md * math.sqrt(3200) / 4000, 283, .01))
rr = lambda l: math.sqrt(math.exp(l) - 1) / l
opt = minimize_scalar(rr, bounds=(.5, 4), method="bounded").x
check("標準3 いちばんよい λ ≈ 1.59、λe^λ = 2(e^λ−1)", rel(opt, 1.594, .001) and rel(opt * math.exp(opt), 2 * (math.exp(opt) - 1), 1e-4))
check("標準3 √(e^λ−1)/λ：0.1→3.24, 1→1.31, 1.6→1.24, 3→1.46, 6→3.34", all(rel(rr(a), b_, .004) for a, b_ in ((.1, 3.24), (1, 1.31), (1.6, 1.24), (3, 1.46), (6, 3.34))))
check("標準3 粒を全部数えると 1/√λ：λ=1.6 で 0.79", rel(1 / math.sqrt(1.6), .79, .002))
check("標準3 使った e の値：e^0.1=1.105, e=2.718, e^1.6=4.953, e^3=20.09, e^6=403.4", rel(math.exp(.1), 1.105, .001) and rel(math.exp(1.6), 4.953, .001) and rel(math.exp(3), 20.09, .001) and rel(math.exp(6), 403.4, .001))
lam_ = sp.symbols("lambda", positive=True)
check("標準3 相対的なばらつき² = (e^λ−1)/(Mλ²)", zero((sp.exp(-lam_) * (1 - sp.exp(-lam_)) / sp.exp(-lam_) ** 2) - (sp.exp(lam_) - 1)))

f_ = .2
check("標準3 粒の総数を決めると、空の数の標準偏差は約44", rel(math.sqrt(Md * f_ * (1 - (1 + lam) * f_)), 44, .01))
_e = (rng0 := np.random.default_rng(3)).integers(0, Md, size=(300, round(Md * lam)))
check("標準3 乱数でも、総数を決めたときの標準偏差は約44", rel(np.std([Md - len(np.unique(v)) for v in _e]), 44, .12))

# ───────── 標準4：ガウス分布はどこまで
ser = sp.series((1 + x) * sp.log(1 + x) + (1 - x) * sp.log(1 - x), x, 0, 8).removeO()
check("標準4 展開 x² + x⁴/6 + x⁶/15", zero(ser - (x ** 2 + x ** 4 / 6 + x ** 6 / 15)))


def lnP(N_, n_):
    return gammaln(N_ + 1) - gammaln(n_ + 1) - gammaln(N_ - n_ + 1) - N_ * math.log(2)


def lnG(N_, n_):
    return .5 * math.log(2 / (pi * N_)) - 2 * (n_ - N_ / 2) ** 2 / N_


def lnS(N_, xx):
    return .5 * math.log(2 / (pi * N_ * (1 - xx ** 2))) - N_ / 2 * ((1 + xx) * math.log(1 + xx) + (1 - xx) * math.log(1 - xx))


check("標準4 スターリングの式は n=75 で正確な値と1%以内", rel(math.exp(lnS(100, .5)), math.exp(lnP(100, 75)), .01))
check("標準4 n=75：正確 1.91×10⁻⁷、ガウス 2.97×10⁻⁷（1.6倍）", rel(math.exp(lnP(100, 75)), 1.91e-7, .005) and rel(math.exp(lnG(100, 75)), 2.97e-7, .005) and rel(math.exp(lnG(100, 75) - lnP(100, 75)), 1.6, .04))
check("標準4 n=60：正確 0.01084、ガウス 0.01080", rel(math.exp(lnP(100, 60)), .01084, .001) and rel(math.exp(lnG(100, 60)), .01080, .001))
check("標準4 kσ で Nx⁴/12 = k⁴/(12N)：k=2 で 0.013、k=5 で 0.52", rel(16 / 1200, .013, .03) and rel(625 / 1200, .52, .01))
check("標準4 n=100：正確 7.9×10⁻³¹、ガウス 1.5×10⁻²³、2×10⁷倍", rel(2. ** -100, 7.9e-31, .01) and rel(math.exp(lnG(100, 100)), 1.5e-23, .03) and rel(math.exp(lnG(100, 100)) / 2. ** -100, 2e7, .03))
check("標準4 与える数：e^{-12.5}=3.73×10⁻⁶、e^{-50}=1.93×10⁻²²、√(2/100π)=0.0798", rel(math.exp(-12.5), 3.73e-6, .002) and rel(math.exp(-50), 1.93e-22, .002) and rel(math.sqrt(2 / (100 * pi)), .0798, .001))
check("標準4 N=10²⁰：k=1000（数のずれ 5×10¹²）で k⁴/(12N) ≈ 8×10⁻¹⁰", rel(1e12 / 12e20, 8e-10, .05) and rel(1000 * 1e10 / 2, 5e12, 1e-12))
check("標準4 N=10²⁰：k⁴/(12N) = 0.01 になる k ≈ 5.9×10⁴、数のずれ 2.9×10¹⁴ ≈ 0.29 N^{3/4}", rel((.01 * 12e20) ** .25, 5.9e4, .01) and rel((.01 * 12e20) ** .25 * 1e10 / 2, .29 * 1e15, .02))
check("標準4 4次までの補正 exp(k²/(2N) − k⁴/(12N))：k=5, N=100 で 0.67（本当は 0.64）、k=2 で 1.007（本当は 1.004）", rel(math.exp(.125 - 625 / 1200), .67, .01) and rel(math.exp(lnP(100, 75) - lnG(100, 75)), .64, .01) and rel(math.exp(.02 - 16 / 1200), 1.007, .001) and rel(math.exp(lnP(100, 60) - lnG(100, 60)), 1.004, .001))

# ───────── 標準5：3乗と4乗
A3, B3, sx2, sy2, A4, B4 = sp.symbols("A3 B3 sx2 sy2 A4 B4")
Xp, Yp = sp.symbols("Xp Yp")


def expect(poly):
    P_ = sp.Poly(sp.expand(poly), Xp, Yp)
    mx = {0: 1, 1: 0, 2: sx2, 3: A3, 4: A4}
    my = {0: 1, 1: 0, 2: sy2, 3: B3, 4: B4}
    return sum(co * mx[i] * my[j] for (i, j), co in P_.terms())


check("標準5 3乗は足し算", zero(expect((Xp + Yp) ** 3) - (A3 + B3)))
check("標準5 4乗は 6σ_X²σ_Y² が残り、⟨X'⁴⟩−3σ⁴ が足し算", zero(expect((Xp + Yp) ** 4) - (A4 + B4 + 6 * sx2 * sy2)) and zero((expect((Xp + Yp) ** 4) - 3 * (sx2 + sy2) ** 2) - (A4 - 3 * sx2 ** 2 + B4 - 3 * sy2 ** 2)))
check("標準5 指数分布 ⟨(T−τ)³⟩=2τ³", zero(sp.integrate((t - ta) ** 3 * sp.exp(-t / ta) / ta, (t, 0, sp.oo)) - 2 * ta ** 3))
j = sp.symbols("j", integer=True, nonnegative=True)
fac3 = lam_ ** 3 + 3 * lam_ ** 2 + lam_
check("標準5 ポアソン ⟨n³⟩=λ³+3λ²+λ、ずれの3乗 λ、割合 1/√λ（λ=100 で 0.1）", rel(sum(i ** 3 * poisson.pmf(i, 2.5) for i in range(60)), float(fac3.subs(lam_, 2.5)), 1e-9) and zero(fac3 - 3 * lam_ * (lam_ ** 2 + lam_) + 2 * lam_ ** 3 - lam_))
for N_ in (2, 5, 9):
    q4 = sum(math.comb(N_, i) / 2 ** N_ * (2 * i - N_) ** 4 for i in range(N_ + 1))
    check(f"標準5 ±a の歩み N={N_}：⟨X⁴⟩ = (3N²−2N)a⁴", rel(q4, 3 * N_ ** 2 - 2 * N_, 1e-12))
check("標準5 ガウス分布 ⟨x⁴⟩=3σ⁴", zero(sp.integrate(X ** 4 * g(X), (X, -sp.oo, sp.oo)) - 3 * s ** 4))
check("標準5 指数分布 ⟨(T−τ)⁴⟩=9τ⁴ → 9−3=6 が N で 6/N", zero(sp.integrate((t - ta) ** 4 * sp.exp(-t / ta) / ta, (t, 0, sp.oo)) - 9 * ta ** 4))
check("標準5 N=100 で 3乗の割合 0.20、4乗は 3.06", 2 / 10 == .2 and rel(3 + 6 / 100, 3.06, 1e-12))
K = sp.symbols("K")
lnphi = sp.series(sp.log(1 - K ** 2 / 2 - sp.I * A3 * K ** 3 / 6 + A4 * K ** 4 / 24), K, 0, 5).removeO()
check("標準5 ln φ の k³ は −i⟨X'³⟩/6、k⁴ は (⟨X'⁴⟩−3)/24（σ=1）", zero(lnphi.coeff(K, 3) + sp.I * A3 / 6) and zero(lnphi.coeff(K, 4) - (A4 - 3) / 24))

# ───────── 標準6：覚えている歩み
def msd(N_, gam):
    return sum(gam ** abs(i - jj) for i in range(N_) for jj in range(N_))


fm = lambda N_, gam: N_ * (1 + gam) / (1 - gam) - 2 * gam * (1 - gam ** N_) / (1 - gam) ** 2
check("標準6 ⟨X_N²⟩ の式", all(rel(msd(N_, gm), fm(N_, gm), 1e-9) for N_ in (1, 2, 5, 30) for gm in (.8, -.6, .3)))
check("標準6 p=0.9, N=100：860a²（記憶なしは100a²）", rel(fm(100, .8), 860, .001))
P_ = sp.symbols("P")
check("標準6 (1+γ)/(1−γ) = p/(1−p)", zero((1 + (2 * P_ - 1)) / (1 - (2 * P_ - 1)) - P_ / (1 - P_)))
check("標準6 p=0.9 で9倍（広がり3倍）、p=0.1 で1/9", rel(.9 / .1, 9, 1e-9) and rel(.1 / .9, 1 / 9, 1e-9))
# 同じ向きに続く歩数の平均 1/(1−p)=10
check("標準6 同じ向きに続く歩数の平均 10", rel(sum(i * .9 ** (i - 1) * .1 for i in range(1, 2000)), 10, 1e-6))
check("標準6 N=2 の直接計算 2a²(1+γ)", rel(fm(2, .8), 2 * 1.8, 1e-12))
check("標準6 N=5, γ=0.8 では 18a²（記憶なしの5a² と まっすぐの25a² のあいだ）、γ→1 で N²", rel(fm(5, .8), 18.1072, 1e-3) and rel(fm(5, .999999), 25, 1e-4))

# ───────── 標準7：雨量計
m0, sm, lm = sp.symbols("m0 s_m lambda_", positive=True)
phi_m = 1 + sp.I * k * m0 - k ** 2 * (sm ** 2 + m0 ** 2) / 2
lnS_ = sp.expand(lm * (phi_m - 1))
check("標準7 平均 λ⟨m⟩、分散 λ⟨m²⟩", zero(lnS_.coeff(k, 1) - sp.I * lm * m0) and zero(-2 * lnS_.coeff(k, 2) - lm * (sm ** 2 + m0 ** 2)))
check("標準7 λ=800：そろった粒 3.5%、指数分布の質量 5.0%", rel(1 / math.sqrt(800), .035, .02) and rel(math.sqrt(2 / 800), .05, 1e-9))
check("標準7 平均 40 g、ばらつき 2.0 g → 1滴 0.10 g、400滴", rel(4 / 40, .1, 1e-9) and rel(40 / .1, 400, 1e-9))
check("標準7 ばらつきの式 σ_S²/⟨S⟩ = ⟨m²⟩/⟨m⟩（指数分布では 2⟨m⟩）", zero(sp.integrate(t ** 2 * sp.exp(-t / ta) / ta, (t, 0, sp.oo)) / ta - 2 * ta))

# ───────── 標準8：絶対零度
uu = np.array([-2, -1, 0, 1, 2.])
yy = np.array([100.3, 109.2, 118.6, 127.4, 137.0])
a8 = (uu * yy).sum() / 10
ym = yy.mean()
check("標準8 残差 0.12, −0.14, 0.10, −0.26, 0.18（σ=0.2 と合う大きさ）", np.allclose(yy - (ym + a8 * uu), [.12, -.14, .10, -.26, .18]))
check("標準8 平均 118.5 kPa、傾き 9.16 kPa（25℃ごと）", rel(ym, 118.5, 1e-9) and rel(a8, 9.16, 1e-9))
u0 = -ym / a8
check("標準8 圧力0は u=−12.94、t=−273 ℃", rel(u0, -12.94, .001) and abs(50 + 25 * u0 + 273.4) < .05)
sl = lambda q: .2 * math.sqrt(1 / 5 + q * q / 10)
check("標準8 線のばらつき：u=0 で 0.09、±2 で 0.15、u₀ で 0.82 kPa", rel(sl(0), .09, .01) and rel(sl(2), .155, .01) and rel(sl(u0), .82, .01))
check("標準8 温度のばらつき 2.2 ℃", round(25 * sl(u0) / a8, 1) == 2.2)
xs = np.array([-100, -50, 0, 50, 100.])
Q2 = Q(xs)
sT = .2 / (a8 / 25) * math.sqrt(1 / 5 + 273 ** 2 / Q2)
check("標準8 −100〜100 ℃ で測ると 0.97 ℃（2.3 分の1）", Q2 == 25000 and rel(sT, .97, .01) and rel(25 * sl(u0) / a8 / sT, 2.3, .02))
check("標準8 点を4倍にすると半分の 1.1 ℃", round(25 * sl(u0) / a8 / 2, 1) == 1.1)
check("標準8 √(0.2+16.7)≈4.11、√(0.2+2.98)≈1.78", rel(math.sqrt(.2 + u0 ** 2 / 10), 4.11, .003) and rel(math.sqrt(.2 + 273 ** 2 / 25000), 1.78, .003))

# ───────── 標準9：周期の3つの方法
Np = 10
C = np.diag([2.] * Np) - np.diag([1.] * (Np - 1), 1) - np.diag([1.] * (Np - 1), -1)
one = np.ones(Np) / Np
check("標準9 平均した周期の分散は 2σ²/N²", rel(one @ C @ one, 2 / Np ** 2, 1e-12))
check("標準9 Σ(j−j̄)² = N(N+1)(N+2)/12：N=10 で110", Q(np.arange(11.)) == 110 and 10 * 11 * 12 / 12 == 110)
check("標準9 σ=0.10 s：まちがった独立 0.045、両端 0.014、最小二乗 0.0095 s", rel(.1 * math.sqrt(2 / 10), .045, .01) and rel(.1 * math.sqrt(2) / 10, .014, .011) and rel(.1 / math.sqrt(110), .0095, .01))
check("標準9 N=100：0.0014 と 0.00034 s（約4倍）", rel(.1 * math.sqrt(2) / 100, .0014, .011) and rel(.1 * math.sqrt(12 / (100 * 101 * 102)), .00034, .01) and rel(math.sqrt(2) / 100 / math.sqrt(12 / (100 * 101 * 102)), 4.1, .02))
check("標準9 N=1 では2つが一致、N 大で比 √(N/6)", rel(math.sqrt(12 / 6), math.sqrt(2), 1e-12) and rel(math.sqrt(2) / 1e4 / math.sqrt(12 / 1e12), math.sqrt(1e4 / 6), 1e-3))

# ───────── 発展1：平均では決まらない場所
hh = 1.0
Ix = lambda xx: quad(lambda y: hh / (2 * pi * (xx * xx + y * y + hh * hh) ** 1.5), -np.inf, np.inf)[0]
check("発展1 面密度を y で積分すると h/(π(x²+h²))", all(rel(Ix(v), hh / (pi * (v * v + hh * hh)), 1e-6) for v in (0, .5, 2)))
check("発展1 面密度 h/(2π(r²+h²)^{3/2}) は 1−h/√(r²+h²) から", zero(sp.diff(1 - L / sp.sqrt(r_ ** 2 + L ** 2), r_) - L * r_ / (r_ ** 2 + L ** 2) ** sp.Rational(3, 2)))
check("発展1 ±h の外に出る確率 1/2", rel(1 - 2 * math.atan(1) / pi, .5, 1e-12))
check("発展1 真ん中の値のばらつき πh/(2√N)：N=100 で 0.16h、1 mm には約250個", rel(pi / 20, .16, .02) and rel((pi / 2 / .1) ** 2, 247, .002))
rng = np.random.default_rng(34)
med = np.median(rng.standard_cauchy((4000, 251)), axis=1)
check("発展1 乱数：251個の真ん中の値の標準偏差 ≈ 0.10h", rel(med.std(), pi / 2 / math.sqrt(251), .05))
check("発展1 平均のほうは何個でも半分が ±h の外", abs((np.abs(rng.standard_cauchy((4000, 251)).mean(axis=1)) > 1).mean() - .5) < .03)

# ───────── 発展2：先に着くのは
A_, B_ = 1.0, 40.0
hf = lambda r: (1 / r - 1 / B_) / (1 / A_ - 1 / B_)
rs, As, Bs, Ds = sp.symbols("r A B D", positive=True)
hs = (1 / rs - 1 / Bs) / (1 / As - 1 / Bs)
check("発展2 3次元 h はラプラス方程式と端の条件を満たす", zero(sp.diff(rs ** 2 * sp.diff(hs, rs), rs)) and zero(hs.subs(rs, As) - 1) and zero(hs.subs(rs, Bs)))
check("発展2 B→∞ で A/r、r=10A で 0.10", zero(sp.limit(hs, Bs, sp.oo) - As / rs))
h2 = sp.log(Bs / rs) / sp.log(Bs / As)
check("発展2 平面 h はラプラス方程式と端の条件、B→∞ で1", zero(sp.diff(rs * sp.diff(h2, rs), rs)) and zero(h2.subs(rs, As) - 1) and zero(h2.subs(rs, Bs)) and rel(math.log(1e300 / 10) / math.log(1e300), 1, .01))
check("発展2 平面 r=10A、B=10⁶A で 5/6", rel(math.log(1e5) / math.log(1e6), 5 / 6, 1e-12))
Ts = (Bs ** 2 - rs ** 2) / (6 * Ds)
check("発展2 平均の時間 (B²−r²)/(6D) は D∇²T=−1", zero(Ds * sp.diff(rs ** 2 * sp.diff(Ts, rs), rs) / rs ** 2 + 1))
check("発展2 1歩の1成分の分散 a²/3 → D=a²/(6τ)", zero(sp.Rational(1, 3) / 2 - sp.Rational(1, 6)))
check("発展2 B=10a なら平均100歩", 10 ** 2 == 100)


def lattice_exit(R):  # 格子の歩みで、中心から距離 R をこえるまでの平均の歩数
    pts = {}
    for i in range(-R - 1, R + 2):
        for jj in range(-R - 1, R + 2):
            for kk in range(-R - 1, R + 2):
                if i * i + jj * jj + kk * kk < R * R:
                    pts[(i, jj, kk)] = len(pts)
    from scipy.sparse import lil_matrix
    from scipy.sparse.linalg import spsolve
    n_ = len(pts)
    Am = lil_matrix((n_, n_))
    for (i, jj, kk), q in pts.items():
        Am[q, q] = 1
        for dd in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)):
            nb = (i + dd[0], jj + dd[1], kk + dd[2])
            if nb in pts:
                Am[q, pts[nb]] -= 1 / 6
    sol = spsolve(Am.tocsc(), np.ones(n_))
    return sol[pts[(0, 0, 0)]]


check("発展2 格子で直接解くと、R=8a で約 64〜70 歩（連続の式 64）", 63 < lattice_exit(8) < 73)

# ───────── 発展3：最後の1個
for Nn in (1, 3, 8):
    mt = quad(lambda q: 1 - (1 - math.exp(-q)) ** Nn, 0, 60)[0]
    m2_ = quad(lambda q: 2 * q * (1 - (1 - math.exp(-q)) ** Nn), 0, 60)[0]
    check(f"発展3 N={Nn} 平均 Σ1/j、分散 Σ1/j²", rel(mt, sum(1 / i for i in range(1, Nn + 1)), 1e-6) and rel(m2_ - mt ** 2, sum(1 / i ** 2 for i in range(1, Nn + 1)), 1e-6))
check("発展3 Σ1/j − ln N → 0.577、Σ1/j² → π²/6", rel(sum(1 / i for i in range(1, 100001)) - math.log(1e5), .577, .001) and rel(sum(1 / i ** 2 for i in range(1, 100001)), pi ** 2 / 6, 1e-4))
check("発展3 N=10²⁰：46.6τ、ばらつき 1.28τ（割合 2.8%）", rel(20 * math.log(10) + .5772, 46.6, .001) and rel(pi / math.sqrt(6), 1.28, .002) and rel(1.2825 / 46.63, .028, .02))
check("発展3 平均寿命 8.0 日のたとえ：373 日 ± 10 日", rel(46.63 * 8, 373, .001) and rel(1.2825 * 8, 10, .03))
check("発展3 半減期で数えると ln N/ln2 = 66.4 回", rel(20 * math.log(10) / math.log(2), 66.4, .001))
gu = lambda q: math.exp(-q - math.exp(-q))
check("発展3 極限の確率密度関数：積分1、平均 0.577、最大は u=0、分散 π²/6", rel(quad(gu, -10, 60)[0], 1, 1e-8) and rel(quad(lambda q: q * gu(q), -10, 60)[0], .5772, 1e-3) and gu(0) > max(gu(.01), gu(-.01)) and rel(quad(lambda q: (q - .57722) ** 2 * gu(q), -10, 60)[0], pi ** 2 / 6, 1e-3))
check("発展3 平均より 2τ 以上早い 0.016、2τ 以上遅い 0.073", rel(math.exp(-math.exp(2 - .5772)), .016, .02) and rel(1 - math.exp(-math.exp(-2.5772)), .073, .005))
check("発展3 与える数 e^{1.423}=4.15、e^{−4.15}=0.016、e^{−2.577}=0.076", rel(math.exp(1.423), 4.15, .001) and rel(math.exp(-4.15), .016, .02) and rel(math.exp(-2.577), .076, .001))
check("発展3 N=10⁶ でも極限の式とほとんど同じ", rel((1 - math.exp(-(math.log(1e6) + 2))) ** 1e6, math.exp(-math.exp(-2)), 1e-4))
check("発展3 最後の1つの待ち時間だけで分散の 61%、最後の3つで 83%", rel(6 / pi ** 2, .61, .005) and rel((1 + 1 / 4 + 1 / 9) * 6 / pi ** 2, .83, .005))
check("発展3 ガウス分布なら ±2 は対称（標準偏差で 1.56 倍ずれ → 片側 0.06）", rel(2 / 1.2825, 1.56, .01) and rel(norm.sf(1.56), .06, .02))

# ───────── 発展4：ぼやけた顕微鏡
dd, dc = .40, -.10
check("発展4 ε²=0.10 μm²、D=1.0 μm²/s、そのまま使うと 2.0（2倍）", rel(-dc, .1, 1e-12) and rel((dd + 2 * dc) / (2 * .1), 1.0, 1e-9) and rel(dd / .2, 2.0, 1e-9))
check("発展4 ε = 0.32 μm", rel(math.sqrt(.1), .32, .02))
check("発展4 誤差なし：割合 √(2/N)、5% には800歩", rel(math.sqrt(2 / 800), .05, 1e-9))
be = 1.0
Nt = 1000
tot4 = lambda m_: (be / m_) ** 2 + 2 * m_ / Nt
mo = minimize_scalar(tot4, bounds=(1, 200), method="bounded").x
check("発展4 m³=β²N、N=1000 で m=10、かたより10%・ばらつき14%、合わせて17%", rel(mo, 10, 1e-3) and rel(math.sqrt(2 * 10 / 1000), .14, .02) and rel(math.sqrt(tot4(10)), .17, .02))
# (1) の方法（2乗の平均＋となりどうしの積の平均の2倍）のばらつき：ガウス分布の4次の平均から正確に
Nc = 1000
cov_ = lambda lag: (2 * 1 + 2 * be if lag == 0 else (-be if abs(lag) == 1 else 0.))  # 単位 DΔt、d の共分散
v_ = 0.
# T = Σ d_i²/N + 2Σ d_i d_{i+1}/(N−1)。Var = Σ 2 tr(A C A C)
Cm = np.diag([cov_(0)] * Nc) + np.diag([cov_(1)] * (Nc - 1), 1) + np.diag([cov_(1)] * (Nc - 1), -1)
Am = np.eye(Nc) / Nc + (np.diag([1.] * (Nc - 1), 1) + np.diag([1.] * (Nc - 1), -1)) / (Nc - 1)
AC = Am @ Cm
v_ = 2 * np.sum(AC * AC.T) / 4
check("発展4 (1) の方法は平均がちょうど D で、ばらつき 11%（N=1000、β=1）", rel(np.trace(AC) / 2, 1, 1e-9) and rel(math.sqrt(v_), .11, .02))

# ───────── 発展5：明暗のつぶ
Isym = sp.symbols("I", positive=True)
ph = quad(lambda q: math.cos(.3 * math.cos(q) + .2 * math.sin(q)) / (2 * pi), 0, 2 * pi)[0]
check("発展5 1つの波の特性関数 ≈ 1 − (k₁²+k₂²)/4", abs(ph - (1 - .13 / 4)) < 3e-4)
check("発展5 1/10 より暗い 0.095、5倍より明るい 0.0067", rel(1 - math.exp(-.1), .095, .003) and rel(math.exp(-5), .0067, .006))
check("発展5 平均の M 枚重ね：5% には 400 枚", rel(1 / .05 ** 2, 400, 1e-9))
check("発展5 2枚重ね：4I e^{−2I} の積分1・平均1・分散1/2、1/10 より暗い 0.0175", rel(quad(lambda q: 4 * q * math.exp(-2 * q), 0, 60)[0], 1, 1e-9) and rel(quad(lambda q: 4 * q * q * math.exp(-2 * q), 0, 60)[0], 1, 1e-9) and rel(quad(lambda q: 4 * q ** 3 * math.exp(-2 * q), 0, 60)[0] - 1, .5, 1e-9) and rel(1 - 1.2 * math.exp(-.2), .0175, .005))
z = np.exp(1j * rng.uniform(0, 2 * pi, (20000, 50))).sum(axis=1)
Ii = np.abs(z) ** 2 / 50
check("発展5 乱数（50個の波）：平均1、標準偏差1、1/10 より暗い割合 0.095", rel(Ii.mean(), 1, .03) and rel(Ii.std(), 1, .05) and rel((Ii < .1).mean(), .095, .1))
check("発展5 位相をそろえると N² 倍（50個で 2500 倍）、でたらめなら平均 N 倍（50 倍）", abs(np.abs(np.exp(1j * np.full(50, .7)).sum()) ** 2 - 2500) < 1e-9 and rel(Ii.mean() * 50, 50, .03))

# ───────── 総合1：弱い線源
check("総合1 (1) s = 1.0×10¹⁰×1.2×10⁻⁹×0.25 = 3.0 /s", rel(1e10 * 1.2e-9 * .25, 3.0, 1e-12))
n1 = sp.symbols("n", integer=True)
chk = [sum(binom.pmf(i, 40, .3) * binom.pmf(q, i, .25) for i in range(q, 41)) for q in range(6)]
check("総合1 (1) 二項分布を割合 ε で数えると、確率 pε の二項分布", all(rel(chk[q], binom.pmf(q, 40, .075), 1e-9) for q in range(6)))
check("総合1 (2) 1秒に1つも数えない確率 e^{−4} = 0.018", rel(math.exp(-4), .018, .02))
sr = lambda t1, t2: math.sqrt(4 / t1 + 1 / t2)
check("総合1 (3) 5000 s ずつ：0.032", rel(sr(5000, 5000), .032, .02))
T = 1e4
bt = minimize_scalar(lambda q: sr(q, T - q), bounds=(10, T - 10), method="bounded").x
check("総合1 (4) t1:t2 = 2:1、σ = 3/√T = 0.030、1% には 1.0×10⁴ s", rel(bt / (T - bt), 2, 1e-3) and rel(sr(bt, T - bt), .030, 1e-4) and rel((3 / .03) ** 2, 1e4, 1e-9))
check("総合1 (4) 一般の式 (√(s+b)+√b)²/T", rel((math.sqrt(4) + math.sqrt(1)) ** 2 / T, sr(bt, T - bt) ** 2, 1e-6))
check("総合1 (5) 130回以上 0.0013（ガウス）、強いほう 0.95", rel(norm.sf(3), .0013, .04) and rel(norm.sf((130 - 150) / math.sqrt(150)), .95, .01))
check("総合1 (5) 120回以上 0.023、0.99", rel(norm.sf(2), .023, .02) and rel(norm.sf((120 - 150) / math.sqrt(150)), .99, .005))
post = lambda q, f: .01 * q / (.01 * q + .99 * f)
check("総合1 (5) 本物の確率 0.88 と 0.30", rel(post(.95, .0013), .88, .01) and rel(post(.99, .023), .30, .02))
px = [poisson.sf(130, 100), poisson.sf(130, 150), poisson.sf(120, 100), poisson.sf(120, 150)]
check("総合1 注意：ポアソン分布で正確に足すと 0.85 と 0.31（結論は変わらない）", rel(post(px[1], px[0]), .85, .02) and rel(post(px[3], px[2]), .31, .03))
check("総合1 (6) n 個目までの時間 平均 n/r、標準偏差 √n/r、10⁴個で1%", rel(math.sqrt(1e4) / 1e4, .01, 1e-12))
yv = np.array([5.00, 4.62, 4.25, 3.86, 3.48])
af = (uu * yv).sum() / 10
check("総合1 (7) 傾き −0.380 /h、残差は 0.01 以内", rel(af, -.380, 1e-6) and np.abs(yv - yv.mean() - af * uu).max() < .0101)
sa = .01 / math.sqrt(10)
check("総合1 (7) σ_a=0.0032、τ=2.63±0.02 h、半減期 1.82±0.02 h", rel(sa, .0032, .02) and rel(-1 / af, 2.63, .002) and rel(sa / af ** 2, .022, .01) and rel(-math.log(2) / af, 1.82, .003) and rel(math.log(2) * sa / af ** 2, .015, .02))
check("総合1 (7) 10⁴個数える時間：はじめ 67 s、おわり 308 s", rel(1e4 / math.exp(5), 67, .01) and rel(1e4 / math.exp(3.48), 308, .01))

# ───────── 総合2：ふらつく測定器
def meanvar(N_):
    return sum(min(i, jj) for i in range(1, N_ + 1) for jj in range(1, N_ + 1)) / N_ ** 2


check("総合2 平均のふらつき (N+1)(2N+1)/(6N)", all(rel(meanvar(N_), (N_ + 1) * (2 * N_ + 1) / (6 * N_), 1e-12) for N_ in (1, 2, 7, 40)))
sg2, a2 = 1.0, .010
Vf = lambda N_: sg2 ** 2 / N_ + N_ * a2 ** 2 / 3
No = minimize_scalar(Vf, bounds=(1, 1e5), method="bounded", options={"xatol": 1e-6}).x
check("総合2 いちばんよい回数 √3σ/a = 173、最小のばらつき 0.107 mV", rel(No, 173.2, .001) and rel(math.sqrt(Vf(No)), .107, .005) and rel(Vf(No), 2 * a2 / math.sqrt(3), 1e-6))
exactV = lambda N_: 1 / N_ + (N_ + 1) * (2 * N_ + 1) / (6 * N_) * 1e-4
check("総合2 近似しない式でも 170〜176、0.108 mV", 165 < min(range(100, 300), key=exactV) < 180 and rel(math.sqrt(exactV(173)), .108, .005))
check("総合2 N=10⁴ では 0.58 mV", rel(math.sqrt(Vf(1e4)), .58, .005))
check("総合2 ふらつきが追いつくのは (σ/a)² = 10⁴ 回目", rel((sg2 / a2) ** 2, 1e4, 1e-9))
check("総合2 見のがす確率 0.50（c=0.060）、0.023（c=0.10）", norm.cdf(0) == .5 and rel(norm.cdf((.060 - .10) / .020), .023, .02))
check("総合2 N=10 で 0.32、N=1000 で 0.19 mV", rel(math.sqrt(Vf(10)), .32, .015) and round(math.sqrt(Vf(1000)), 2) == .19)
check("総合2 組にして引く：√((2σ²+a²)/M)、M=5000 で 0.020 mV", rel(math.sqrt((2 + 1e-4) / 5000), .020, .001))
check("総合2 信号 0.060 mV は 3.0 倍、まちがいの確率 0.0013", rel(.06 / .020, 3.0, 1e-9))
check("総合2 組にする方法と、いちばんよい単純な平均の比 5.4 倍", rel(math.sqrt(Vf(No)) / .02, 5.4, .01))


def slopevar(N_):
    i = np.arange(1, N_ + 1.)
    ci = (i - i.mean()) / Q(i)
    Cw = np.minimum.outer(i, i)
    H = np.eye(N_) - 1 / N_ - np.outer(i - i.mean(), i - i.mean()) / Q(i)
    return ci @ Cw @ ci, np.trace(H @ Cw) / (N_ - 2) / Q(i)


tr, nv = slopevar(100)
check("総合2 N=100：傾きの本当のばらつき 0.11a、残差から見積もると 0.0092a（12分の1）", rel(math.sqrt(tr), .11, .01) and rel(math.sqrt(nv), .0090, .02) and rel(math.sqrt(tr / nv), 12, .03))
tq = sp.symbols("q", positive=True)
check("総合2 √(6/(5N)) a：∫(6q(1−q))²dq = 6/5", sp.integrate((6 * tq * (1 - tq)) ** 2, (tq, 0, 1)) == sp.Rational(6, 5) and rel(math.sqrt(1.2 / 100), math.sqrt(tr), .001))
check("総合2 両端を結ぶ傾き a/√N：N=100 で 0.10a", rel(1 / math.sqrt(100), .10, 1e-9))

# ───────── 読み物
check("読み物1 1万個のうち信号100・知らせ95、雑音9900・知らせ198、95/293=0.32", rel(95 / 293, .32, .02) and 9900 * .02 == 198)
check("読み物1 信号が半分なら 0.98", rel(.5 * .95 / (.5 * .95 + .5 * .02), .98, .002))
check("読み物2 コイン±1 を4枚：和の2乗の平均4、ずれ2", (16 * 1 + 4 * 4 + 0 + 4 * 4 + 16) / 16 == 4)
check("読み物2 100枚で ±10、1万枚で ±100（枚数の10%、1%）", math.sqrt(100) == 10 and math.sqrt(1e4) == 100)
check("読み物2 平均寿命 τ と半減期 0.69τ", rel(math.log(2), .69, .005))
check("読み物3 平均4の数え：√4=2、±2 の範囲 2〜6 に 0.80", rel(sum(poisson.pmf(i, 4) for i in range(2, 7)), .80, .01))
check("読み物3 平均4で0回 0.018、4回 0.195", rel(math.exp(-4), .018, .02) and rel(poisson.pmf(4, 4), .195, .005))
check("読み物3 100回で10%、1万回で1%", 1 / math.sqrt(100) == .1 and 1 / math.sqrt(1e4) == .01)
c3 = {}
for q in itertools.product(range(1, 7), repeat=3):
    c3[sum(q)] = c3.get(sum(q), 0) + 1
check("読み物4 サイコロ3つの和：10 と 11 が27通り、3 と 18 が1通り（216通り）", c3[10] == c3[11] == 27 and c3[3] == c3[18] == 1 and sum(c3.values()) == 216)
check("読み物4 コイン100枚：ちょうど50枚は 0.080、40〜60枚は 0.96", rel(binom.pmf(50, 100, .5), .080, .006) and rel(sum(binom.pmf(i, 100, .5) for i in range(40, 61)), .965, .001))
check("読み物4 ±σ 68%、±2σ 95%、±3σ 99.7%", rel(norm.cdf(1) - norm.cdf(-1), .683, .001) and rel(norm.cdf(2) - norm.cdf(-2), .954, .001) and rel(norm.cdf(3) - norm.cdf(-3), .997, .001))
check("読み物4 k=1 での (1−k²/2N)^N：N=1 0.5、10 0.599、100 0.605、行き先 0.607", all(rel((1 - .5 / N_) ** N_, v, .001) for N_, v in ((1, .5), (10, .5987), (100, .6058))) and rel(math.exp(-.5), .607, .001))
check("読み物5 4歩：0 に6通り、±2 に4通り、±4 に1通り、2乗の平均4", [math.comb(4, i) for i in range(5)] == [1, 4, 6, 4, 1])
check("読み物5 砂糖 1 cm に 1×10⁵ s（1日あまり）、10 μm に 0.1 s", rel(1e-4 / 1e-9, 1e5, 1e-9) and rel(1e-10 / 1e-9, .1, 1e-9) and 1e5 / 86400 > 1)
check("読み物6 3 と 4 を足すと 5（7 ではない）", math.hypot(3, 4) == 5)
check("読み物6 振り子：周期の寄与が長さの6倍", rel((2 * .005 / 2.007) ** 2 / .002 ** 2, 6.2, .01))
xr, yr = np.array([1, 2, 3.]), np.array([2.0, 4.3, 6.0])
check("読み物6 3点 (1,2.0),(2,4.3),(3,6.0)：傾き 2.0、切片 0.1、残差 −0.1,+0.2,−0.1", np.allclose(np.polyfit(xr, yr, 1), [2.0, .1]) and np.allclose(yr - np.polyval([2, .1], xr), [-.1, .2, -.1]))
check("読み物6 残差の2乗の和 0.06、傾きを 2.2（切片 −0.3）にすると 0.14", rel(sum((yr - 2 * xr - .1) ** 2), .06, 1e-6) and rel(sum((yr - 2.2 * xr + .3) ** 2), .14, 1e-6))

check("読み物3 平均寿命だけたっても 37% は残る", rel(math.exp(-1), .37, .01))
check("読み物4 スターリングの公式：10! で 0.8% 小さい", rel(1 - math.sqrt(20 * pi) * 10 ** 10 * math.exp(-10) / math.factorial(10), .0083, .01))
check("読み物6 傾き 2.2・切片 −0.3 の直線も平均の点 (2, 4.1) を通る", rel(2.2 * 2 - .3, yr.mean(), 1e-12) and rel(2 * 2 + .1, yr.mean(), 1e-12))

# ───────── 注意に書いた数
check("基本6 d=2σ：x=0 は g の頂上の 0.14 倍、山は 0.50 倍", rel(h(0, 2), .135, .003) and rel(h(top, 2), .50, .003))
Hd = np.array([[1, 1, 1, 1], [1, -1, 1, -1], [1, 1, -1, -1], [1, -1, -1, 1.]])
check("基本9 もう一歩：4つを4回とものせると σ/2", np.allclose(np.sqrt(np.diag(np.linalg.inv(Hd.T @ Hd))), .5))
check("標準3 1.24/0.79 ≈ 1.6 倍", rel(1.24 / .79, 1.6, .03))
check("標準9 √110 ≈ 10.5、√85850 ≈ 293、比 4.1 ≈ √(100/6)", rel(math.sqrt(110), 10.5, .002) and 100 * 101 * 102 / 12 == 85850 and rel(math.sqrt(85850), 293, .001) and rel(math.sqrt(100 / 6), 4.1, .01))
check("標準1 注意：N=5 の P(0) と 1/e の差は1%より小さい", abs(44 / 120 * E - 1) < .01)
check("標準4 注意：スターリングのずれ 1/(4N) は N=100 で 0.25%", rel(1 - math.exp(lnP(100, 50) - lnG(100, 50)), .0025, .02))
check("標準5 注意：⟨Tⁿ⟩ = n! τⁿ", all(zero(sp.integrate(t ** q * sp.exp(-t / ta) / ta, (t, 0, sp.oo)) - sp.factorial(q) * ta ** q) for q in (1, 2, 3, 4)))
check("発展4 注意：ぼやけの分を入れるとばらつきは 1.1 倍", rel((2 * 10 * .1 + 2 * .1) / (2 * 10 * .1), 1.1, 1e-9))

# ───────── 目次案の表（時間・節の数）
import collections
import os
import re

path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "p34.md")
if os.path.exists(path):
    txt = open(path, encoding="utf-8").read().split("## 2. ")[0]
    tm, sec, secb = collections.Counter(), collections.Counter(), collections.Counter()
    ids = {}
    whole = {"総合1": [1, 2, 3, 4, 5, 6, 7, 9, 10], "総合2": [3, 6, 7, 8, 9, 10]}
    for line in txt.splitlines():
        ce = [v.strip() for v in line.strip().strip("|").split("|")]
        if re.match(r"^(基本|標準|発展|総合)\d+$", ce[0]):
            check(f"表 {ce[0]} の列の数", len(ce) == 7)
            ids[ce[0]] = int(re.match(r"\d+", ce[4]).group())
            tm[ce[0][:2]] += ids[ce[0]]
            for v in whole.get(ce[0], [int(w) for w in re.findall(r"\d+", ce[2])]):
                sec[v] += 1
                secb[v] += ce[0][:2] in ("基本", "標準")
    check("表 26問、基本150・標準295・発展360・総合210、合計1015分", len(ids) == 26 and [tm[v] for v in ("基本", "標準", "発展", "総合")] == [150, 295, 360, 210] and sum(tm.values()) == 1015)
    check("表 節ごとの数 5,7,13,5,7,5,8,6,10,5（基本か標準 3,3,7,3,5,2,3,2,6,3）", [sec[v] for v in range(1, 11)] == [5, 7, 13, 5, 7, 5, 8, 6, 10, 5] and [secb[v] for v in range(1, 11)] == [3, 3, 7, 3, 5, 2, 3, 2, 6, 3])
    check("表 時間がないときの道すじ 330分", sum(ids[v] for v in ("基本1", "基本5", "基本9", "標準2", "標準6", "標準8", "発展1", "総合1")) == 330)

print("NG の数:", ng)
sys.exit(1 if ng else 0)
