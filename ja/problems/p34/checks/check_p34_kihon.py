#!/usr/bin/env python3
"""問題集 第34巻「確率と統計」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、SymPy（式）、数え上げ、数値積分、乱数で確かめる。
≈ の値は、丸める前の値を同じけた数で四捨五入して比べる（shown）。各行が OK か NG で始まる。
使い方: python3 -B ja/problems/p34/checks/check_p34_kihon.py"""
import itertools
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq

ok_all = True
pi = math.pi
rng = np.random.default_rng(34)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, tol=1e-9):
    return bool(np.all(np.abs(np.asarray(a, float) - np.asarray(b, float)) <= tol * np.maximum(1.0, np.abs(np.asarray(b, float)))))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか（"1.4e-6" の形も可）"""
    t = Decimal(text)
    v = Decimal(repr(float(exact)))
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


# ───────── 基本1：2台の検出器
nA, nB, nAB = 720, 600, 540
PA, PB = Fr(nAB, nB), Fr(nAB, nA)
check("基本1(1) P(A|B) = 540/600 = 0.90、P(B|A) = 540/720 = 0.75", PA == Fr(9, 10) and PB == Fr(3, 4))
check("基本1(2) N = 720/0.90 = 600/0.75 = 800", nA / PA == 800 and nB / PB == 800)
check("基本1(2) 少なくとも一方 780、どちらも知らせない 20（引き算）と 800×0.10×0.25 = 20", nA + nB - nAB == 780 and 800 - 780 == 20 and 800 * (1 - PA) * (1 - PB) == 20)
kinds = [(400, Fr(9, 10)), (400, Fr(3, 10))]
a1 = [n * e for n, e in kinds]
ab1 = [n * e * e for n, e in kinds]
check("基本1(3) 表：360・120・480、両方 324・36・360", a1 == [360, 120] and sum(a1) == 480 and ab1 == [324, 36] and sum(ab1) == 360)
eff = Fr(sum(ab1), sum(a1))
check("基本1(3) 方法の答え 0.75 と 640 個、本当は 0.60 と 800 個", eff == Fr(3, 4) and sum(a1) / eff == 640 and Fr(sum(a1), 800) == Fr(3, 5))
check("基本1(4) B が知らせた 480 個のうち種類1は 360 個 = 3/4、3/4×0.90 + 1/4×0.30 = 0.75", Fr(a1[0], sum(a1)) == Fr(3, 4) and Fr(3, 4) * Fr(9, 10) + Fr(1, 4) * Fr(3, 10) == Fr(3, 4))
check("基本1 確かめ（極限）種類2も 0.90 なら 720・720・648 で 0.90、800 個", 800 * Fr(9, 10) == 720 and 800 * Fr(81, 100) == 648 and Fr(648, 720) == Fr(9, 10) and 720 / Fr(9, 10) == 800)
check("基本1 確かめ（数値）800 個から 720・600・540", 800 * PA == 720 and 800 * PB == 600 and 800 * PA * PB == 540)
check("基本1 誤り1：取りちがえると 720/0.75 = 960、600/0.90 ≈ 667", nA / PB == 960 and shown(float(nB / PA), "667"))
check("基本1 誤り2：780 個なら 720/780 ≈ 0.92", shown(720 / 780, "0.92"))
check("基本1 誤り3：800×0.60² = 288 < 324", 800 * Fr(36, 100) == 288 and 288 < 324)
# もう一歩：つかまりやすさがまちまちなら、印の割合から出した数は少なめ（乱数）
eff_v = rng.choice([0.6, 0.1], size=400000)
c1, c2 = rng.random(400000) < eff_v, rng.random(400000) < eff_v
check("基本1 もう一歩：つかまりやすさが違うと、数の見積もりは本当より少ない（乱数）", c1.sum() * c2.sum() / (c1 & c2).sum() < 0.8 * 400000)

# ───────── 基本2：2つの出口と1つの寿命
t = sp.symbols("t", positive=True)
lA, lB = sp.Rational(1, 3), sp.Rational(1, 6)
ta = 1 / (lA + lB)
check("基本2(1) 1/3 + 1/6 = 1/2 → τ = 2.0 h", ta == 2)
check("基本2(2) ∫(1/τA)e^{−t/τ}dt = τ/τA = 2/3", sp.integrate(lA * sp.exp(-t / ta), (t, 0, sp.oo)) == sp.Rational(2, 3) and ta * lA == sp.Rational(2, 3))
check("基本2(3) 比は t によらず 2/3、起こりやすさの比 2 対 1", zero(lA * sp.exp(-t / ta) / ((lA + lB) * sp.exp(-t / ta)) - sp.Rational(2, 3)) and lA / lB == 2)
cond = lA * sp.exp(-t / ta) / (ta * lA)
check("基本2(4) 道 A の時刻の密度は (1/τ)e^{−t/τ}、平均 2.0 h", zero(cond - sp.exp(-t / ta) / ta) and sp.integrate(t * cond, (t, 0, sp.oo)) == 2)
TA, TB = rng.exponential(3.0, 1000000), rng.exponential(6.0, 1000000)
fst = np.minimum(TA, TB)
viaA = TA < TB
check("基本2 乱数：早いほうが起こるとして、平均 2.0 h、A の割合 2/3、A だけの平均 2.0 h", abs(fst.mean() - 2) < .01 and abs(viaA.mean() - 2 / 3) < .003 and abs(fst[viaA].mean() - 2) < .01)
check("基本2 乱数：早い組（t < 0.5 h）でも遅い組（t > 4 h）でも A の割合は 2/3", abs(viaA[fst < .5].mean() - 2 / 3) < .006 and abs(viaA[fst > 4].mean() - 2 / 3) < .006)
sA, sB = sp.symbols("sA sB", positive=True)
tg = 1 / (1 / sA + 1 / sB)
check("基本2 確かめ（極限）τB → ∞ で τ → τA、割合 → 1", sp.limit(tg, sB, sp.oo) == sA and sp.limit(tg / sA, sB, sp.oo) == 1)
check("基本2 確かめ（数値）道 B は 2.0/6.0 = 1/3、足して1", ta * lB == sp.Rational(1, 3) and ta * lA + ta * lB == 1)
check("基本2 誤り：4.5 h（> 3.0 h）、1/3、3.0×2/3 + 6.0×1/3 = 4.0 h", (3 + 6) / 2 == 4.5 and Fr(3, 9) == Fr(1, 3) and 3 * Fr(2, 3) + 6 * Fr(1, 3) == 4)
check("基本2 もう一歩：τA = τ/(2/3) = 3.0 h", ta / sp.Rational(2, 3) == 3)

# ───────── 基本3：ばらつきと慣性モーメント
x, c, mu, L, M, m1, m2, d = sp.symbols("x c mu L M m1 m2 d", positive=True)
EX, EX2 = sp.symbols("EX EX2")
check("基本3(1) ⟨(X−c)²⟩ = σ² + (μ−c)²", zero((EX2 - 2 * c * EX + c**2) - ((EX2 - EX**2) + (EX - c) ** 2)))
Iax = lambda cc: sp.integrate((x - cc) ** 2 * M / L, (x, 0, L))
check("基本3(2) 分散 L²/12、中心 ML²/12、端 ML²/3（直接の積分でも）", zero(sp.integrate((x - L / 2) ** 2 / L, (x, 0, L)) - L**2 / 12) and zero(Iax(L / 2) - M * L**2 / 12) and zero(Iax(0) - M * L**2 / 3) and zero(L**2 / 12 + L**2 / 4 - L**2 / 3))
check("基本3(1) c = μ で最小（棒の I_c の微分）", sp.solve(sp.diff(Iax(c), c), c) == [L / 2])
p_ = m2 / (m1 + m2)
var3 = p_ * d**2 - (p_ * d) ** 2
check("基本3(3) 分散 p(1−p)d² = m1m2d²/(m1+m2)²", zero(var3 - p_ * (1 - p_) * d**2) and zero(var3 - m1 * m2 * d**2 / (m1 + m2) ** 2))
Idir = m1 * (p_ * d) ** 2 + m2 * (d - p_ * d) ** 2
check("基本3(3) 慣性モーメント m1m2d²/(m1+m2)（2つの球から直接）", zero(Idir - (m1 + m2) * var3) and zero(Idir - m1 * m2 / (m1 + m2) * d**2))
check("基本3(4) M(σ²) は、全部の質量を距離 σ に置いたときの値", zero(M * sp.sqrt(L**2 / 12) ** 2 - Iax(L / 2)))
check("基本3 確かめ：m1 → ∞ で m2d²、m1 = m2 で md²/2", sp.limit(Idir, m1, sp.oo) == m2 * d**2 and zero(Idir.subs(m1, m2) - m2 * d**2 / 2) and zero(2 * m2 * (d / 2) ** 2 - m2 * d**2 / 2))
check("基本3 誤り1：(σ + L/2)² = 0.62 L²", shown((1 / math.sqrt(12) + .5) ** 2, "0.62"))
check("基本3 誤り2：1/3 + 1/4 = 7/12（端より大きい）", Fr(1, 3) + Fr(1, 4) == Fr(7, 12) and Fr(7, 12) > Fr(1, 3))
check("基本3 誤り3：p と 1−p を入れかえても分散は同じ、重心は重い球から遠くなる", zero(var3 - var3.subs({m1: m2, m2: m1}, simultaneous=True)) and (m1 / (m1 + m2) * d).subs({m1: 3, m2: 1, d: 1}) > (p_ * d).subs({m1: 3, m2: 1, d: 1}))
# もう一歩：慣性テンソルは分散と共分散だけで決まる（重心を通る勝手な向きの軸）
pts = rng.normal(size=(7, 3)); ms = rng.random(7)
pts -= (ms[:, None] * pts).sum(0) / ms.sum()
C3 = (ms[:, None] * pts).T @ pts / ms.sum()
u = rng.normal(size=3); u /= np.linalg.norm(u)
I_dir = (ms * ((pts**2).sum(1) - (pts @ u) ** 2)).sum()
I3 = sum(m_ * ((q_ @ q_) * np.eye(3) - np.outer(q_, q_)) for m_, q_ in zip(ms, pts))
check("基本3 もう一歩：x 方向の軸は M(σ_y² + σ_z²)、慣性テンソルは M(tr C − C) で、M C そのものではない", close(I3[0, 0], ms.sum() * (C3[1, 1] + C3[2, 2])) and close(I3, ms.sum() * (np.trace(C3) * np.eye(3) - C3)) and not np.allclose(I3, ms.sum() * C3))
check("基本3 もう一歩：重心を通る軸 u のまわりは M(tr C − u·Cu)", close(I_dir, ms.sum() * (np.trace(C3) - u @ C3 @ u)))

# ───────── 基本4：多数決
p = sp.symbols("p")
maj = lambda n, q: sum(sp.binomial(n, k) * q**k * (1 - q) ** (n - k) for k in range((n + 1) // 2, n + 1))
f3 = 3 * p**2 - 2 * p**3
tenth = sp.Rational(1, 10)
check("基本4(1) 3回：3p²(1−p) + p³ = 3p² − 2p³、p = 0.10 で 0.028 < 0.10/3", zero(maj(3, p) - f3) and f3.subs(p, tenth) == sp.Rational(28, 1000) and 0.028 < .1 / 3)
check("基本4(1) 3回の並びを全部数えても 0.028", close(sum(.1 ** sum(w) * .9 ** (3 - sum(w)) for w in itertools.product((0, 1), repeat=3) if sum(w) >= 2), .028))
terms = [10 * tenth**3 * sp.Rational(81, 100), 5 * tenth**4 * sp.Rational(9, 10), tenth**5]
check("基本4(2) 5回：0.0081 + 0.00045 + 0.00001 = 0.00856 ≈ 0.0086、3回の3分の1以下", terms == [sp.Rational(81, 10000), sp.Rational(45, 100000), sp.Rational(1, 100000)] and sum(terms) == maj(5, tenth) == sp.Rational(856, 100000) and shown(sum(terms), "0.0086") and .00856 < .028 / 3)
check("基本4(3) f − p = p(1−p)(2p−1)、交点 0, 1/2, 1", zero(f3 - p - p * (1 - p) * (2 * p - 1)) and sorted(sp.solve(f3 - p, p)) == [0, sp.Rational(1, 2), 1])
check("基本4(3) p < 1/2 で f < p、p > 1/2 で f > p", all((3 * q * q - 2 * q**3 < q) == (q < .5) for q in np.linspace(.01, .99, 98) if abs(q - .5) > 1e-9))
check("基本4(4) N = 25、p = 0.10：平均 2.5、標準偏差 1.5、へだたり 10 → 6.7 倍（式でも）", close(25 * .1, 2.5) and close(math.sqrt(25 * .1 * .9), 1.5) and close(12.5 - 2.5, 10) and shown(10 / 1.5, "6.7") and close(5 * .4 / .3, 10 / 1.5))
mj = lambda n, q: float(sum(math.comb(n, k) * q**k * (1 - q) ** (n - k) for k in range((n + 1) // 2, n + 1)))
check("基本4(4) p = 0.40 は N とともに0へ、0.60 は1へ、0.50 はいつも 1/2", mj(501, .4) < 1e-5 and mj(501, .6) > 1 - 1e-5 and all(close(mj(n, .5), .5) for n in (3, 25, 101)))
check("基本4(4) まちがえる確率は 1/k² 以下（k = √N(1/2−p)/√(p(1−p))）", all(mj(n, q) <= q * (1 - q) / (n * (.5 - q) ** 2) for n in (3, 25, 101) for q in (.05, .1, .3, .45)))
check("基本4 確かめ：f/p² → 3、f(1) = 1、f(0.90) = 0.972、f(p) + f(1−p) = 1", sp.limit(f3 / p**2, p, 0) == 3 and f3.subs(p, 1) == 1 and f3.subs(p, sp.Rational(9, 10)) == sp.Rational(972, 1000) and zero(f3 + f3.subs(p, 1 - p) - 1))
check("基本4 誤り：3p² + p³ は p = 1 で4、0.10 で 0.031。ちょうど3回だけなら 0.0081", 3 + 1 == 4 and close(3 * .01 + .001, .031) and terms[0] == sp.Rational(81, 10000))
check("基本4 もう一歩：p > 1/2 なら 1 − f(p) < 1/2", all(1 - (3 * q * q - 2 * q**3) < .5 for q in np.linspace(.51, .99, 49)))

# ───────── 基本5：いちばん近い隣
r_, ns = sp.symbols("r n", positive=True)
surv = sp.exp(-sp.pi * ns * r_**2)
pr = 2 * sp.pi * ns * r_ * sp.exp(-sp.pi * ns * r_**2)
check("基本5(1) p(r) = −dP(R>r)/dr、積分は1", zero(-sp.diff(surv, r_) - pr) and zero(sp.integrate(pr, (r_, 0, sp.oo)) - 1))
check("基本5(2) dp/dr = 2πn e^{−πnr²}(1 − 2πnr²)、最大は 1/√(2πn)", zero(sp.diff(pr, r_) - 2 * sp.pi * ns * surv * (1 - 2 * sp.pi * ns * r_**2)) and zero(sp.solve(1 - 2 * sp.pi * ns * r_**2, r_)[0] - 1 / sp.sqrt(2 * sp.pi * ns)))
check("基本5(3) ⟨R⟩ = ∫P(R>r)dr = ∫r p dr = 1/(2√n)、rP(R>r) → 0", zero(sp.integrate(surv, (r_, 0, sp.oo)) - 1 / (2 * sp.sqrt(ns))) and zero(sp.integrate(r_ * pr, (r_, 0, sp.oo)) - 1 / (2 * sp.sqrt(ns))) and sp.limit(r_ * surv.subs(ns, 1), r_, sp.oo) == 0)
rm = 100 / math.sqrt(2 * pi * 400)
check("基本5(4) 1/√(2π) ≈ 0.40、2.0 cm、2.5 cm、碁盤の目 5.0 cm", shown(1 / math.sqrt(2 * pi), "0.40") and shown(rm, "2.0") and close(100 / (2 * 20), 2.5) and close(100 / 20, 5.0))
# 乱数：端のない（向かい合う辺をつないだ）正方形に点をまき、いちばん近い隣を測る
from scipy.spatial import cKDTree
Lb = 20.0
P5 = rng.random((rng.poisson(400 * Lb * Lb), 2)) * Lb
dn = cKDTree(P5, boxsize=Lb).query(P5, k=2)[0][:, 1] * 100
check("基本5 乱数：平均 2.5 cm、5.0 cm より遠い割合 ≈ 0.043", abs(dn.mean() - 2.5) < .02 and abs((dn > 5).mean() - math.exp(-pi)) < .003)
hist = np.histogram(dn, bins=np.arange(0, 7.01, .5))[0]
check("基本5 乱数：いちばん多い区間は 2.0 cm のとなり（1.5〜2.5 cm）", hist.argmax() in (3, 4))
check("基本5 確かめ：e^{−π} ≈ 0.043、n → 4n で半分", shown(math.exp(-pi), "0.043") and close(1 / (2 * math.sqrt(4 * 400)), .5 / (2 * math.sqrt(400))))
check("基本5 誤り：1 − πnr² は 1/√(πn) ≈ 2.8 cm で0", shown(100 / math.sqrt(pi * 400), "2.8"))
check("基本5 もう一歩：直線 1/(2n)、空間 0.55 n^{−1/3}（等間隔の約半分）", close(quad(lambda q: math.exp(-2 * q), 0, np.inf)[0], .5) and shown(quad(lambda q: math.exp(-4 * pi / 3 * q**3), 0, np.inf)[0], "0.55"))
check("基本5 図1：p の最大の高さは 0.30 /cm（目盛り 0.3 のあたり）", shown(2 * pi * .04 * rm * math.exp(-pi * .04 * rm * rm), "0.30"))

# ───────── 基本6：2つの山（長さは σ を単位）
s, D = sp.symbols("sigma d", positive=True)
X = sp.symbols("x", real=True)
g = lambda v: sp.exp(-v**2 / (2 * s**2)) / (sp.sqrt(2 * sp.pi) * s)
mix = (g(X - D) + g(X + D)) / 2
check("基本6(1) 平均0、分散 σ² + d²", zero(sp.integrate((X + D) ** 2 * g(X), (X, -sp.oo, sp.oo)) - (s**2 + D**2)) and zero(mix - mix.subs(X, -X)))
check("基本6(2) p = g(x) e^{−d²/2σ²} cosh(xd/σ²)", zero((mix / (g(X) * sp.exp(-D**2 / (2 * s**2))) - sp.cosh(X * D / s**2)).rewrite(sp.exp)))
dl = sp.diff(mix, X) / mix - (D * sp.tanh(X * D / s**2) - X) / s**2
check("基本6(2) p' = (p/σ²)(d tanh(xd/σ²) − x)", all(abs(complex(dl.subs({X: a, D: b, s: e}).evalf())) < 1e-12 for a, b, e in ((.7, 1.3, .9), (-1.1, .4, 1.2), (2.5, 2, 1))))


def crossings(dd):
    v = np.linspace(-6, 6, 120000)       # 0 を含まない格子
    h = dd * np.tanh(v * dd) - v
    return int((np.sign(h[1:]) != np.sign(h[:-1])).sum())


mixn = lambda v, dd: (np.exp(-(v - dd) ** 2 / 2) + np.exp(-(v + dd) ** 2 / 2)) / 2
check("基本6(2) 交点の数：d = 0.5・0.7・0.95・1 は1個、1.05・1.5・2 は3個", [crossings(q) for q in (.5, .7, .95, 1)] == [1] * 4 and [crossings(q) for q in (1.05, 1.5, 2)] == [3] * 3)


def peaks(dd):
    v = np.linspace(-6, 6, 60001)
    h = mixn(v, dd)
    return int(((h[1:-1] > h[:-2]) & (h[1:-1] > h[2:])).sum())


check("基本6(2) p(x) の山の数を直接数えても、d <= σ で1つ、d > σ で2つ", [peaks(q) for q in (.5, .9, 1.1, 2)] == [1, 1, 2, 2])
top = brentq(lambda v: v - 2 * math.tanh(2 * v), 1, 3)
check("基本6(3) x = 0 の高さ 0.88・0.61・0.14 倍、d = 2σ の山 x ≈ 2.0σ で 0.50 倍", shown(mixn(0, .5), "0.88") and shown(mixn(0, 1), "0.61") and shown(mixn(0, 2), "0.14") and shown(top, "2.0") and shown(mixn(top, 2), "0.50"))
check("基本6(3) d = σ の頂上は平ら（2階微分が0）", zero(sp.diff(mix, X, 2).subs({X: 0, D: s})))
S6 = rng.normal(3, 1, 400000) + rng.normal(-3, 1, 400000)
check("基本6(4) 和は平均0、分散 2σ²（d = 3σ の乱数でも。d によらない）", abs(S6.mean()) < .01 and abs(S6.var() - 2) < .02)
check("基本6 確かめ：d = 2σ、x = 2σ で 2σ tanh4 ≈ 1.999σ、d ≫ σ で x0 ≈ d", shown(2 * math.tanh(4), "1.999") and abs(brentq(lambda v: v - 6 * math.tanh(6 * v), 1, 7) - 6) < 1e-6)
check("基本6 誤り：d = 0.5σ の x = 0.5σ は 0.80 倍（0.88 より低い）、d = 2σ の標準偏差 √5σ ≈ 2.2σ", shown(mixn(.5, .5), "0.80") and shown(math.sqrt(5), "2.2"))

# ───────── 基本7：装置のぼけ
k = sp.symbols("k", real=True)
check("基本7(1) e^{−25k²/2}/e^{−9k²/2} = e^{−16k²/2} → 4.0 GHz", zero(sp.exp(-25 * k**2 / 2) / sp.exp(-9 * k**2 / 2) - sp.exp(-16 * k**2 / 2)) and math.sqrt(25 - 9) == 4)
check("基本7(2) e^{−5|k|}/e^{−3|k|} = e^{−2|k|} → 2.0 GHz", zero(sp.exp(-5 * sp.Abs(k)) / sp.exp(-3 * sp.Abs(k)) - sp.exp(-2 * sp.Abs(k))))
G = lambda v, w: math.exp(-v * v / (2 * w * w)) / math.sqrt(2 * pi) / w
Lz = lambda v, b: b / pi / (v * v + b * b)
check("基本7 畳み込みで確かめ：ガウス 4 と 3 → 5、ローレンツ 2 と 3 → 5", all(close(quad(lambda q: G(q, 4) * G(v - q, 3), -60, 60, limit=200)[0], G(v, 5), 1e-8) and close(quad(lambda q: Lz(q, 2) * Lz(v - q, 3), -np.inf, np.inf, limit=400)[0], Lz(v, 5), 1e-7) for v in (0, 1.7, 6)))
sX, sE = sp.symbols("s_X s_E", positive=True)
q7 = sp.expand((1 - sX**2 * k**2 / 2) * (1 - sE**2 * k**2 / 2))
check("基本7(3) k² の係数 −(σ_X² + σ_E²)/2", zero(q7.coeff(k, 2) + (sX**2 + sE**2) / 2))
un, ex = rng.uniform(-2, 2, 600000), rng.exponential(1.0, 600000) * rng.choice([-1, 1], 600000)
check("基本7(3) 乱数：ガウス分布でなくても（一様と、両側の指数分布）分散は引き算できる", abs((un + ex).var() - ex.var() - un.var()) < .02)
bX, bE, kp = sp.symbols("b_X b_E kp", positive=True)
check("基本7(4) k > 0 で e^{−bk} の1次の項は −bk、積の1次の係数は −(b_X + b_E)", sp.series(sp.exp(-bX * kp) * sp.exp(-bE * kp), kp, 0, 2).removeO().expand().coeff(kp, 1) == -bX - bE)
check("基本7 b は最大の半分になる位置", close(Lz(3, 3), Lz(0, 3) / 2))
check("基本7 確かめ・誤り：√(16+9) = 5、2+3 = 5、√(4+9) ≈ 3.6、4+3 = 7", math.sqrt(25) == 5 and shown(math.sqrt(13), "3.6") and 4 + 3 == 7)

# ───────── 基本8：からまった鎖
N8, b8 = 10**4, 0.60
check("基本8(1) 60 nm、伸ばすと 6.0 μm、100分の1", close(math.sqrt(N8) * b8, 60) and close(N8 * b8 / 1000, 6.0) and close(60 / (N8 * b8), .01))
v8 = rng.normal(size=(20000, 200, 3)); v8 /= np.linalg.norm(v8, axis=2, keepdims=True)
R8 = v8.sum(1)
check("基本8 乱数（N = 200、b = 1）：⟨R²⟩ = N、1成分の分散 N/3", abs((R8**2).sum(1).mean() / 200 - 1) < .02 and abs(R8[:, 0].var() / (200 / 3) - 1) < .03)
v9 = rng.normal(size=(2000000, 3)); v9 /= np.linalg.norm(v9, axis=1, keepdims=True)
check("基本8 1つの部品の成分：平均0、2乗の平均 1/3", abs(v9[:, 0].mean()) < .002 and abs((v9[:, 0] ** 2).mean() - 1 / 3) < .002)
Nn, bb = sp.symbols("N b", positive=True)
pr8 = (3 / (2 * sp.pi * Nn * bb**2)) ** sp.Rational(3, 2) * 4 * sp.pi / 3 * bb**3
check("基本8(2) (3/(2πNb²))^{3/2}·(4π/3)b³ = √(6/π)N^{−3/2}、2乗すると 27/(8π³)·16π²/9 = 6/π", zero(pr8**2 - 6 / sp.pi / Nn**3) and zero(sp.Rational(27, 8) / sp.pi**3 * 16 * sp.pi**2 / 9 - 6 / sp.pi))
val8 = math.sqrt(6 / pi) * N8**-1.5
check("基本8(2) √(6/π) ≈ 1.38、確率 1.38×10⁻⁶ ≈ 1.4×10⁻⁶（約100万分の1）", shown(math.sqrt(6 / pi), "1.38") and shown(val8, "1.4e-6") and shown(val8, "1.38e-6"))
ex8 = quad(lambda q: 4 * pi * q * q * (3 / (2 * pi * N8)) ** 1.5 * math.exp(-1.5 * q * q / N8), 0, 1)[0]
check("基本8(2) 球の中の確率密度をちゃんと積分しても 0.1% 以内で同じ", close(ex8 / val8, 1, 1e-3))
# 本当の鎖（N = 30、b = 1）でも、両端が b 以内の確率が見積もり √(6/π)N^{−3/2} に近い
w8 = np.zeros((1500000, 3))
for _ in range(30):
    q = rng.normal(size=w8.shape); q /= np.linalg.norm(q, axis=1, keepdims=True); w8 += q
check("基本8(2) 乱数（N = 30）：両端が b 以下の確率は見積もりの 5% 以内", abs(((w8**2).sum(1) <= 1).mean() / (math.sqrt(6 / pi) * 30**-1.5) - 1) < .05)
check("基本8(3) N/4 で大きさ 30 nm（1/2 倍）、詰まりぐあい2倍", close(math.sqrt(N8 / 4) * b8, 30) and close((.25 / .25**1.5), 2))


def saw(n):
    """立方格子の上の n 歩の道をすべて数え、同じ点を通らないものだけの ⟨R²⟩ と、全部の ⟨R²⟩ を返す"""
    steps = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
    a = [0, 0]; b = [0, 0]

    def go(pos, seen, k, good):
        if k == n:
            r2 = sum(q * q for q in pos)
            b[0] += 1; b[1] += r2
            if good: a[0] += 1; a[1] += r2
            return
        for s3 in steps:
            q = (pos[0] + s3[0], pos[1] + s3[1], pos[2] + s3[2])
            go(q, seen | {q}, k + 1, good and q not in seen)

    go((0, 0, 0), {(0, 0, 0)}, 0, True)
    return a[1] / a[0], b[1] / b[0]


sw = [saw(n) for n in (3, 5, 6)]
check("基本8(4) 立方格子の道を全部数えると、重なりのない道だけの ⟨R²⟩ は N より大きい（N = 3・5・6）", all(a > b for a, b in sw) and close([b for _, b in sw], [3, 5, 6]))
check("基本8 確かめ：3成分の分散の和 = Nb²、向きがそろえば N²b²", close(3 * N8 * b8**2 / 3, N8 * b8**2) and close(math.sqrt(N8**2 * b8**2), N8 * b8))
check("基本8 誤り：1成分を Nb² とすると 2.7×10⁻⁷（5分の1ほど）、長さに比例なら16倍", shown(val8 / 3**1.5, "2.7e-7") and abs(1 / 3**1.5 - .2) < .01 and close(.25 / .25**3, 16))
check("基本8 もう一歩：平面なら確率は 1/N（1成分の分散 Nb²/2）", zero(1 / (2 * sp.pi * Nn * bb**2 / 2) * sp.pi * bb**2 - 1 / Nn))

# ───────── 基本9：天びん
sg = 2.0


def weigh(design):
    """design（2×2 の ±1・0）で測ったとき、m = design⁻¹·読み の共分散行列（σ = 1）"""
    inv = np.linalg.inv(np.array(design, float))
    return inv @ inv.T


CA, CI, CU = weigh([[1, 0], [0, 1]]), weigh([[1, 1], [1, -1]]), weigh([[1, 0], [1, 1]])
check("基本9(1) 50.002 g、30.001 g", close((80.003 + 20.001) / 2, 50.002) and close((80.003 - 20.001) / 2, 30.001))
check("基本9(2) (ア) σ・σ、(イ) σ/√2・σ/√2、共分散0。σ/√2 ≈ 1.4 mg", close(CA, np.eye(2)) and close(CI, np.eye(2) / 2) and shown(sg / math.sqrt(2), "1.4"))
check("基本9(3) (ウ) σ・√2σ、共分散 −σ²、相関係数 −1/√2 ≈ −0.71、√2σ ≈ 2.8 mg", close(CU, [[1, -1], [-1, 2]]) and shown(math.sqrt(2) * sg, "2.8") and close(CU[0, 1] / math.sqrt(CU[0, 0] * CU[1, 1]), -1 / math.sqrt(2)) and shown(-1 / math.sqrt(2), "-0.71"))
n9 = rng.normal(0, 2, (2, 500000))
mA, mB = n9[0], n9[1] - n9[0]
check("基本9 乱数：(ウ) のばらつき 2.0・2.8 mg、相関係数 −0.71", abs(mA.std() - 2) < .02 and abs(mB.std() - 2.828) < .02 and abs(np.corrcoef(mA, mB)[0, 1] + .7071) < .005)
check("基本9 確かめ：m_A + m_B の分散は (イ) も (ウ) も σ²", close(CI.sum(), 1) and close(CU.sum(), 1))
check("基本9 誤り：(2+2)/2 = 2.0、√2σ ≈ 2.8、√3σ ≈ 3.5 mg", (2 + 2) / 2 == 2 and shown(math.sqrt(3) * sg, "3.5"))
H4 = [[1, 1, 1, 1], [1, -1, 1, -1], [1, 1, -1, -1], [1, -1, -1, 1]]
check("基本9 もう一歩：4つのおもりを4回とも全部のせると σ/2、共分散0", close(weigh(H4), np.eye(4) / 4))
best = min(max(np.diag(weigh(q))) for q in ([[a, b], [e, f]] for a, b, e, f in itertools.product((-1, 0, 1), repeat=4) if a * f - b * e != 0))
check("基本9(4) 2回ののせ方をすべて試しても、悪いほうのばらつきは σ/√2 より良くならない", close(best, .5))

# ───────── 基本10：どこで測るか
xa, xb = np.array([0, 2, 4, 6.0]), np.array([0, 0, 6, 6.0])
Q = lambda v: ((v - v.mean()) ** 2).sum()
check("基本10(1) 2乗の和 20 と 36、0.22σ・0.17σ、比 √5/3 ≈ 0.75、√5 ≈ 2.24", close(Q(xa), 20) and close(Q(xb), 36) and shown(1 / math.sqrt(20), "0.22") and shown(1 / 6, "0.17") and shown(math.sqrt(5) / 3, "0.75") and shown(math.sqrt(5), "2.24") and close(2 * math.sqrt(5) / 6, math.sqrt(20) / 6))
yy = rng.normal(size=4)
fit = np.polyfit(xb, yy, 1)
check("基本10(2) (イ) の直線は (0, 左の平均) と (6, 右の平均) を結ぶ", close(fit, [(yy[2:].mean() - yy[:2].mean()) / 6, yy[:2].mean()]))
F10 = lambda v: 1 + v**2 / 4
fa, fb = np.polyfit(xa, F10(xa), 1), np.polyfit(xb, F10(xb), 1)
ra, rb = F10(xa) - np.polyval(fa, xa), F10(xb) - np.polyval(fb, xb)
check("基本10(3) (ア) y = 1, 2, 5, 10、平均 4.5、分子 10.5 + 2.5 + 0.5 + 16.5 = 30、y = 1.5x、残差 1, −1, −1, 1", close(F10(xa), [1, 2, 5, 10]) and close((xa - 3) * (F10(xa) - 4.5), [10.5, 2.5, .5, 16.5]) and close(fa, [1.5, 0]) and close(ra, [1, -1, -1, 1]))
check("基本10(3) (イ) y = 1.5x + 1、残差 0、x = 2・4 の直線の値 4・7 は本当の 2・5 より2大きい", close(fb, [1.5, 1]) and close(rb, 0) and close(np.polyval(fb, [2, 4]) - F10(np.array([2, 4.0])), [2, 2]))
check("基本10 確かめ：残差の和 0、x をかけた和 0 − 2 − 4 + 6 = 0", close(ra.sum(), 0) and close((xa * ra), [0, -2, -4, 6]) and close((xa * ra).sum(), 0))
check("基本10 確かめ（極限）範囲を k 倍で σ_a は 1/k", close(Q(3 * xa), 9 * Q(xa)))
check("基本10 誤り2：まん中の2点は 20 のうち 2、端なら 18", close(((xa[1:3] - 3) ** 2).sum(), 2) and close(2 * 9, 18))
grid = np.linspace(0, 6, 13)
check("基本10 もう一歩：平均からのずれの2乗の和 ≤ 3からのずれの2乗の和 ≤ 36", all(Q(np.array(w)) <= ((np.array(w) - 3) ** 2).sum() + 1e-9 <= 36 + 2e-9 for w in itertools.combinations_with_replacement(grid, 4)))
check("基本10 もう一歩：4回の配り方をすべて試しても 36 をこえない", close(max(Q(np.array(w)) for w in itertools.combinations_with_replacement(grid, 4)), 36))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
