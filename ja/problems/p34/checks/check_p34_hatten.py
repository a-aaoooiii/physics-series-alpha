#!/usr/bin/env python3
"""問題集 第34巻「確率と統計」発展1〜5・総合1〜2 の検算（丙）。
答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」、図のデータの数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（数値積分、格子の連立方程式、分布の直接の和、行列での分散、乱数の抜き取り）で。
使い方: python3 -B ja/problems/p34/checks/check_p34_hatten.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad
from scipy.optimize import minimize_scalar
from scipy.sparse import lil_matrix
from scipy.sparse.linalg import spsolve
from scipy.stats import binom, norm, poisson

ok_all = True
rng = np.random.default_rng(20261226)
pi, ln, sqrt, exp = math.pi, math.log, math.sqrt, math.exp
inf = np.inf
HERE = pathlib.Path(__file__).resolve().parent.parent


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(u, v, rel=1e-6, abs_=0.0):
    return abs(u - v) <= max(abs_, rel * abs(v))


def rnd(x, s):
    """丸める前の値 x を四捨五入すると、本文に書いた値 s（文字列。書いた桁まで）に一致するか。"""
    m, _, e = s.lower().partition("e")
    e = int(e) if e else 0
    nd = len(m.split(".")[1]) if "." in m else 0
    return abs(math.floor(abs(x) / 10.0**e * 10**nd + 0.5 + 1e-9) / 10**nd - abs(float(m))) < 1e-9 and (x < 0) == (float(m) < 0)


def zero(x):
    return sp.simplify(x) == 0


def typ_array(fname, name):
    t = (HERE / fname).read_text()
    m = re.search(r"#let " + name + r" = \(([^)]*)\)", t)
    return np.array([float(v) for v in m[1].split(",")])


def typ_num(fname, name):
    return float(re.search(r"#let " + name + r" = (-?[\d.]+)", (HERE / fname).read_text())[1])


# ═════════ 発展1　平均では決まらない場所を、どう決めるか ═════════
r, h, y = sp.symbols("r h y", positive=True)
th = sp.symbols("theta", positive=True)
check("発展1 (1) 角 θ 以内の帯の面積 2π(1−cosθ)", zero(sp.integrate(2 * sp.pi * sp.sin(y), (y, 0, th)) - 2 * sp.pi * (1 - sp.cos(th))))
q = h / (2 * sp.pi * (r**2 + h**2)**sp.Rational(3, 2))
check("発展1 (1) d/dr[1 − h/√(r²+h²)] = 2πr q(r)", zero(sp.diff(1 - h / sp.sqrt(r**2 + h**2), r) - 2 * sp.pi * r * q))
check("発展1 (1) q の全平面での積分は1、q(0) = 1/(2πh²)", near(quad(lambda s: 2 * pi * s * 1 / (2 * pi * (s * s + 1)**1.5), 0, inf)[0], 1) and zero(q.subs(r, 0) - 1 / (2 * sp.pi * h**2)))
qf = lambda u, v, hh: hh / (2 * pi * (u * u + v * v + hh * hh)**1.5)
lor = lambda u, b: b / (pi * (u * u + b * b))
check("発展1 (1) y で積分すると (1/π)h/(u²+h²)（h = 1.7、いくつかの u）", all(near(quad(lambda v: qf(u, v, 1.7), -inf, inf)[0], lor(u, 1.7), 1e-7) for u in (0, 0.4, 1.7, 5)))
s_ = sp.symbols("s", positive=True)
check("発展1 (1) ∫dy/(y²+s²)^{3/2} = 2/s²", near(quad(lambda v: (v * v + 1.3**2)**-1.5, -inf, inf)[0], 2 / 1.3**2))
# 乱数：でたらめな向き → 跡の x 座標
v3 = rng.normal(size=(400000, 3))
v3 = v3[v3[:, 2] < 0]
u = -v3[:, 0] / v3[:, 2]
check("発展1 (1) 乱数の向きから作った跡：±h 以内に 1/2、±3h 以内に (2/π)arctan 3", near((abs(u) < 1).mean(), .5, .01) and near((abs(u) < 3).mean(), 2 / pi * math.atan(3), .01))
bet = np.arctan2(v3[:, 0], -v3[:, 2])
check("発展1 確かめ：x-z 面に写した角 β は −π/2〜π/2 で一様（10 区間の数がそろう）", (np.histogram(bet, 10, (-pi / 2, pi / 2))[0] / len(bet)).std() < .002)
check("発展1 (2) 平均の特性関数：(e^{−h|k|/N})^N = e^{−h|k|}", near(exp(-1.7 * .8 / 37)**37, exp(-1.7 * .8), 1e-12))
check("発展1 (2) ローレンツ型の特性関数は e^{−h|k|}（数値積分、h = 1、k = 1.5）", near(2 * quad(lambda w: lor(w, 1), 0, inf, weight="cos", wvar=1.5)[0], exp(-1.5), 1e-6))
check("発展1 (2) h より大きく外れる確率 1/2（N = 1、10、300 の平均）", all(near((abs(np.tan(pi * (rng.random((6000, n)) - .5)).mean(axis=1)) > 1).mean(), .5, .05) for n in (1, 10, 300)))
check("発展1 (2) L より遠い確率 ≈ 2h/(πL)（L = 100h で 0.1% 以内）", near(1 - 2 / pi * math.atan(100), 2 / (pi * 100), 1e-3))
check("発展1 (2) (1 − 2/(πN))^N → e^{−2/π} = 0.53、少なくとも1個 0.47", rnd(exp(-2 / pi), "0.53") and rnd(1 - exp(-2 / pi), "0.47") and near((2 / pi * math.atan(1000))**1000, exp(-2 / pi), 1e-3))
check("発展1 (3) N p(x₀)δ = Δn、√N/2 → πh/(2√N)", near(1 / (400 * lor(0, 1)) * sqrt(400) / 2, pi / (2 * sqrt(400)), 1e-12))
check("発展1 (3) 1 mm：√N = 5π、N = 25π² ≈ 247（およそ 250）", rnd(25 * pi**2, "247") and near((pi / (2 * .1))**2, 25 * pi**2) and rnd(pi**2, "9.87"))
med = np.median(rng.standard_cauchy((6000, 247)), axis=1)
check("発展1 (3) 乱数：247 個で決めた位置の標準偏差は 0.10h", near(med.std(), .1, .04))
check("発展1 (3) あいだの数のばらつき √Δn は Δn より小さい（N = 10⁶ で 3%）", sqrt(1000) / 1000 < .04)
g1 = np.random.default_rng(1)
x1 = np.tan(pi * (g1.random(1000) - .5))
m1, d1 = typ_array("hatten01-ans.typ", "mean-data"), typ_array("hatten01-ans.typ", "half-data")
check("発展1 図2 のデータ：同じ乱数から作り直した平均と、左右の数が等しい位置", np.allclose(m1, [x1[:n].mean() for n in range(10, 1001, 10)], atol=.0051) and np.allclose(d1, [np.median(x1[:n]) for n in range(10, 1001, 10)], atol=.0051))
far = np.where(abs(x1) > 300)[0] + 1
check("発展1 図2 の説明：300h より遠い跡は 187 個目と 933 個目だけで、平均は N = 190 と 940 で跳ねる", list(far) == [187, 933] and m1[18] - m1[17] > 1.4 and m1[93] - m1[92] > .4)
check("発展1 誤り1：θ が一様なら 45° 以内 0.50、正しくは 1−1/√2 = 0.29", rnd(1 - 1 / sqrt(2), "0.29"))
check("発展1 誤り2：h/√100 = 1 mm、u²p → h/π", near(10 / sqrt(100), 1) and near(1e8 * lor(1e4, 1), 1 / pi, 1e-6))
check("発展1 誤り3：πh/√N なら 100π² ≈ 990 個", rnd(100 * pi**2 / 10, "99") and near((pi / .1)**2, 100 * pi**2))
check("発展1 もう一歩：ガウス分布では √(π/2) = 1.25 倍", rnd(sqrt(pi / 2), "1.25") and near(1 / (2 * norm.pdf(0)), sqrt(pi / 2)) and near(np.median(rng.normal(size=(8000, 401)), axis=1).std() * sqrt(401), 1.2533, .03))
# 鏡像法の面電荷：q/(2π) h/(r²+h²)^{3/2}
zz = sp.symbols("z", real=True)
pot = 1 / sp.sqrt(r**2 + (zz - h)**2) - 1 / sp.sqrt(r**2 + (zz + h)**2)
check("発展1 もう一歩：鏡像法の面電荷密度（q = 1）の大きさは q(r) と同じ形", zero(sp.diff(pot, zz).subs(zz, 0) / (4 * sp.pi) - q))

# ═════════ 発展2　先に着くのはどちらか ═════════
A, B, D, a, tau = sp.symbols("A B D a tau", positive=True)
h3 = (1 / r - 1 / B) / (1 / A - 1 / B)
lap3 = lambda f: sp.diff(r**2 * sp.diff(f, r), r) / r**2
lap2 = lambda f: sp.diff(r * sp.diff(f, r), r) / r
check("発展2 (1) h は ∇²h = 0、h(A) = 1、h(B) = 0", zero(lap3(h3)) and zero(h3.subs(r, A) - 1) and zero(h3.subs(r, B)))
X, Y, Z = sp.symbols("x y z", real=True)
f = sp.Function("f")
ex = sp.series(sp.exp(X * a) + sp.exp(-X * a), a, 0, 4).removeO()
check("発展2 (1) f(x+a) + f(x−a) = 2f + a²f''（指数関数で係数を確かめる）", zero(ex - (2 + X**2 * a**2)))


def walk_solve(R_in, R_out, dim, rhs):
    """格子の歩みの連立方程式を直接解く。rhs = 0 なら「内側に先に着く確率」、1 なら「平均の歩数」（内側なし）。"""
    rg = range(-R_out, R_out + 1)
    import itertools
    idx = {}
    for p in itertools.product(rg, repeat=dim):
        d2 = sum(c * c for c in p)
        if d2 < R_out**2 and (R_in is None or d2 > R_in**2):
            idx[p] = len(idx)
    M = lil_matrix((len(idx), len(idx)))
    b = np.full(len(idx), float(rhs))
    for p, i in idx.items():
        M[i, i] = 1
        for k in range(dim):
            for s in (1, -1):
                p2 = p[:k] + (p[k] + s,) + p[k + 1:]
                if p2 in idx:
                    M[i, idx[p2]] -= 1 / (2 * dim)
                elif R_in is not None and sum(c * c for c in p2) <= R_in**2:
                    b[i] += 1 / (2 * dim)
    sol = spsolve(M.tocsc(), b)
    return idx, sol


idx, sol = walk_solve(4, 13, 3, 0)
val = lambda d: sol[idx[(d, 0, 0)]]
hth = lambda rr, aa, bb: (1 / rr - 1 / bb) / (1 / aa - 1 / bb)
# 格子では、止まった点の距離が A より最大1歩ぶん内側、B より最大1歩ぶん外側になる。式の値は、その端をずらした2つではさまれるはず
check("発展2 (1) 格子の歩み（A = 4a、B = 13a）を直接解いた確率が、端を1歩ずらした式の値のあいだに入る（r = 6、8、10）", all(hth(d, 3, 13) < val(d) < hth(d, 4, 14) for d in (6, 8, 10)))
check("発展2 (2) B → ∞ で A/r、r = 10A で 0.10（着かない 0.90）", zero(sp.limit(h3, B, sp.oo) - A / r))
h2 = sp.log(B / r) / sp.log(B / A)
check("発展2 (2) 平面：∇²h = 0、端の値 1 と 0", zero(lap2(h2)) and zero(h2.subs(r, A) - 1) and zero(h2.subs(r, B)))
check("発展2 (2) 平面で B → ∞ なら1", sp.limit(h2.subs({A: 1, r: 10}), B, sp.oo) == 1)
check("発展2 (2) 平面、B = 10⁶A、r = 10A で 5/6 = 0.83", near(ln(1e5) / ln(1e6), 5 / 6, 1e-12) and rnd(5 / 6, "0.83"))
idx2, sol2 = walk_solve(5, 40, 2, 0)
check("発展2 (2) 平面の格子（A = 5a、B = 40a）を直接解いた確率も、対数の式に近い", all(abs(sol2[idx2[(d, 0)]] - ln(40 / d) / ln(8)) < .03 for d in (8, 15, 25)))
T3 = (B**2 - r**2) / (6 * D)
check("発展2 (3) ∇²T = −1/D、T(B) = 0、T(0) = B²/(6D)", zero(lap3(T3) + 1 / D) and zero(T3.subs(r, B)))
check("発展2 (3) 1歩の x の2乗の期待値 a²/3 → D = a²/(6τ)、6Dτ = a²", zero(sp.solve(2 * D * tau - a**2 / 3, D)[0] - a**2 / (6 * tau)))
idx0, sol0 = walk_solve(None, 10, 3, 1)
check("発展2 (3) B = 10a：式は 100 歩、格子を直接解くと 106 歩。B = 5a より違いの割合が小さい", rnd(sol0[idx0[(0, 0, 0)]], "106") and (lambda w: w[1][w[0][(0, 0, 0)]] / 25)(walk_solve(None, 5, 3, 1)) > sol0[idx0[(0, 0, 0)]] / 100 > 1)
check("発展2 確かめ：1歩で距離の2乗の期待値は a² 増える（どの点でも）", zero(sum((X + s * a)**2 + Y**2 + Z**2 + X**2 + (Y + s * a)**2 + Z**2 + X**2 + Y**2 + (Z + s * a)**2 for s in (1, -1)) / 6 - (X**2 + Y**2 + Z**2) - a**2))
check("発展2 誤り1：(B−r)/(B−A) は B → ∞ で1、直線の上の歩みの答え", sp.limit((B - r) / (B - A), B, sp.oo) == 1)
check("発展2 誤り2：B = 10¹²A で 11/12、10¹⁰⁰A で 99/100", near(ln(1e11) / ln(1e12), 11 / 12) and near(99 * ln(10) / (100 * ln(10)), .99))
check("発展2 誤り3：D = a²/(2τ) なら 33 歩", rnd(100 / 3, "33"))
check("発展2 図1 の値：空間 r = 10A で 0.10（B = 10⁶A）", rnd(hth(10, 1, 1e6), "0.10"))

# ═════════ 発展3　最後の1個が崩壊するとき ═════════
t = sp.symbols("t", positive=True)
for n in (1, 2, 3, 5):
    pdf = sp.diff((1 - sp.exp(-t))**n, t)
    mean = sp.integrate(sp.expand(t * pdf), (t, 0, sp.oo))
    var = sp.integrate(sp.expand(t**2 * pdf), (t, 0, sp.oo)) - mean**2
    check(f"発展3 (1) N = {n}：分布から直接求めた期待値 Σ1/j と分散 Σ1/j²", zero(mean - sum(sp.Rational(1, j) for j in range(1, n + 1))) and zero(var - sum(sp.Rational(1, j * j) for j in range(1, n + 1))))
H = sum(1 / j for j in range(1, 10**6 + 1))
check("発展3 与えた値：Σ1/j − ln N → 0.577、π²/6 = 1.645、√1.645 = 1.283", rnd(H - ln(1e6), "0.577") and rnd(pi**2 / 6, "1.645") and rnd(sqrt(1.645), "1.283") and rnd(pi / sqrt(6), "1.283"))
check("発展3 (2) ln 10²⁰ = 46.06（2.303 で）、期待値 373 日、標準偏差 10 日", rnd(20 * 2.303, "46.06") and rnd(8 * (20 * ln(10) + .5772157), "373") and rnd(8 * pi / sqrt(6), "10"))
check("発展3 (2) N を 100 倍：37 日のびる", rnd(8 * ln(100), "37") and rnd(2 * 2.303, "4.606"))
gum = lambda w: exp(-w - exp(-w))
check("発展3 (3) (1 − e^{−u}/N)^N → exp(−e^{−u})（N = 10⁶、u = −1.4、0、2.6）", all(near((1 - exp(-w) / 1e6)**1e6, exp(-exp(-w)), 1e-4) for w in (-1.4, 0, 2.6)))
check("発展3 (3) 密度：積分1、期待値 0.577、分散 π²/6、頂上 u = 0", near(quad(gum, -8, 60)[0], 1, 1e-7) and rnd(quad(lambda w: w * gum(w), -8, 60)[0], "0.577") and near(quad(lambda w: (w - .5772157)**2 * gum(w), -8, 60)[0], pi**2 / 6, 1e-6) and abs(minimize_scalar(lambda w: -gum(w), bounds=(-1, 1), method="bounded").x) < 1e-4)
check("発展3 (3) 与えた値：e^{1.423} = 4.15、e^{−4.15} = 0.016、e^{−2.577} = 0.076、e^{−0.076} = 0.927", rnd(exp(1.423), "4.15") and rnd(exp(-4.15), "0.016") and rnd(exp(-2.577), "0.076") and rnd(exp(-.076), "0.927"))
pe, pl = exp(-exp(2 - .5772157)), 1 - exp(-exp(-2.5772157))
check("発展3 (3) 2τ 以上早い 0.016、遅い 0.073（数値積分でも）、比 4.6", rnd(pe, "0.016") and rnd(pl, "0.073") and near(quad(gum, -8, -1.4227843)[0], pe, 1e-5) and near(quad(gum, 2.5772157, 80)[0], pl, 1e-5) and rnd(.073 / .016, "4.6") and rnd(pl / pe, "4.6"))
smp = (-np.log(rng.random((20000, 400)))).max(axis=1)
check("発展3 (3) 乱数（N = 400）でも、早い・遅いの割合が合う", near((smp < smp.mean() - 2).mean(), pe, .25) and near((smp > smp.mean() + 2).mean(), pl, .1))
check("発展3 (3) 最後の1個で 0.61、最後の3個で 1.361/1.645 = 0.83", rnd(6 / pi**2, "0.61") and rnd(1 + 1 / 4 + 1 / 9, "1.361") and rnd((1 + 1 / 4 + 1 / 9) * 6 / pi**2, "0.83"))
check("発展3 確かめ：N = 2 の2つの項 2τ と τ/2", sp.integrate(t * 2 * sp.exp(-t), (t, 0, sp.oo)) == 2 and sp.integrate(t * 2 * sp.exp(-2 * t), (t, 0, sp.oo)) == sp.Rational(1, 2))
check("発展3 誤り1：τ ln N = 368 日、N = 1 で0", rnd(8 * 20 * ln(10), "368"))
check("発展3 誤り2：標準偏差を足すと 373 日", rnd(8 * (20 * ln(10) + .5772157), "373"))
check("発展3 誤り3：u = −2 で 0.0006、u = 2 で 0.127", rnd(exp(-exp(2)), "0.0006") and rnd(1 - exp(-exp(-2)), "0.127"))
check("発展3 もう一歩：半減期で数えて 66 回", rnd(20 * ln(10) / ln(2), "66"))
check("発展3 図1：待ち時間の期待値の和 Σ1/j（N = 6）= 2.45", near(sum(1 / j for j in range(1, 7)), 2.45, 1e-12))

# ═════════ 発展4　ぼやけた顕微鏡 ═════════
n4 = 300000
st = rng.normal(0, sqrt(.2), n4)
pos = np.cumsum(st)
rd = pos + rng.uniform(-sqrt(.3), sqrt(.3), n4)  # ぼやけは一様分布（分散 0.10）でも同じになる
dd = np.diff(rd)
check("発展4 (1) 乱数の記録（D = 1.0、ε² = 0.10）で、2乗の平均 0.40、となりの積 −0.10", near((dd**2).mean(), .4, .02) and near((dd[1:] * dd[:-1]).mean(), -.1, .05))
check("発展4 (1) ε² = 0.10、ε = 0.32、D = 1.0、ぼやけを忘れると 2.0", rnd(sqrt(.1), "0.32") and rnd(sqrt(10), "3.16") and rnd(.1 * 3.16, "0.32") and near((.40 - 2 * .10) / (2 * .1), 1.0) and near(.40 / (2 * .1), 2.0))
a_, s4, v = sp.symbols("a s v", positive=True)
I0 = sp.sqrt(sp.pi) * a_**sp.Rational(-1, 2)
check("発展4 (2) ∫s⁴e^{−as²}ds = (3/4)√π a^{−5/2}、⟨s⁴⟩ = 3v²", zero(sp.diff(I0, a_, 2) - sp.Rational(3, 4) * sp.sqrt(sp.pi) * a_**sp.Rational(-5, 2)) and zero((sp.diff(I0, a_, 2) / I0).subs(a_, 1 / (2 * v)) - 3 * v**2) and near(quad(lambda w: w**4 * norm.pdf(w), -inf, inf)[0], 3))
check("発展4 (2) 割合 √(2/N)：N = 800 で 5%（乱数でも）", near(sqrt(2 / 800), .05) and near((rng.normal(size=(5000, 800))**2).mean(axis=1).std(), .05, .04))
f4 = lambda m, N: 1 / m**2 + 2 * m / N
m1000, m8000 = (minimize_scalar(lambda m: f4(m, N), bounds=(1, 200), method="bounded", options={"xatol": 1e-9}).x for N in (1000, 8000))
check("発展4 (3) かたより ε²/(mDΔt) = 1/m、最小は N = 1000 で m = 10、8000 で m = 20", near(.10 / (1.0 * .10), 1) and near(m1000, 10, 1e-4) and near(m8000, 20, 1e-4))
check("発展4 (3) かたより 10%、ばらつき 14%、合わせて 17%（√0.03 = 0.1√3）", rnd(100 * sqrt(.02), "14") and rnd(100 * sqrt(f4(10, 1000)), "17") and near(f4(10, 1000), .03) and rnd(sqrt(3), "1.73"))
check("発展4 (3) 8倍長い記録：√0.0075 = 0.05√3 = 8.7%、ちょうど半分。ぼやけなしなら 0.35 倍", near(f4(20, 8000), .0075) and rnd(100 * sqrt(.0075), "8.7") and near(sqrt(f4(20, 8000) / f4(10, 1000)), .5) and rnd(1 / sqrt(8), "0.35"))
# 乱数：m = 10、N = 1000 の見積もり（ばらつきはぼやけの分も入るので少し大きい）
rep = []
for _ in range(3000):
    p_ = np.concatenate([[0], np.cumsum(rng.normal(0, sqrt(2.0), 100))]) + rng.normal(0, sqrt(.1), 101)
    rep.append((np.diff(p_)**2).mean() / 2.0)
rep = np.array(rep)
check("発展4 (3) 乱数：m = 10、N = 1000 でかたより 10%、合わせた誤差 17〜19%", near(rep.mean() - 1, .10, .12) and .165 < sqrt(((rep - 1)**2).mean()) < .195)
check("発展4 確かめ：m = 5 で 22%、m = 20 で 21%", rnd(100 * sqrt(f4(5, 1000)), "22") and rnd(100 * sqrt(f4(20, 1000)), "21"))
check("発展4 確かめ（極限）：(1) の比は −4、歩みとぼやけが半分ずつ", near(.40 / -.10, -4) and near(.20, .40 / 2))
check("発展4 誤り1：ぼやけを1つだけにすると D = 1.5", near((.40 - .10) / .2, 1.5))
check("発展4 誤り2：1/√N なら N = 400", near(1 / .05**2, 400))
check("発展4 誤り3：m = 100 で、かたより 1%、区間 10 個、ばらつき 45%", 1000 / 100 == 10 and rnd(100 * sqrt(.2), "45"))
Nc = 1000
Cm = 4 * np.eye(Nc) - np.diag(np.ones(Nc - 1), 1) - np.diag(np.ones(Nc - 1), -1)  # DΔt = 1 を単位にした d の共分散（ε² = DΔt）
Am = np.eye(Nc) / Nc + (np.diag(np.ones(Nc - 1), 1) + np.diag(np.ones(Nc - 1), -1)) / (Nc - 1)
AC = Am @ Cm
check("発展4 もう一歩：(1) の方法は期待値がちょうど D で、N = 1000 でばらつき 11%", near(np.trace(AC) / 2, 1, 1e-9) and rnd(100 * sqrt(2 * np.sum(AC * AC.T)) / 2, "11"))

# ═════════ 発展5　すりガラスを通した光の、明暗のつぶ ═════════
ph = sp.symbols("phi", real=True)
avg = lambda e: sp.integrate(e, (ph, 0, 2 * sp.pi)) / (2 * sp.pi)
k1, k2 = sp.symbols("k1 k2", real=True)
check("発展5 (1) ⟨cos⟩ = ⟨sin⟩ = 0、⟨cos²⟩ = ⟨sin²⟩ = 1/2、⟨cos sin⟩ = 0", [avg(e) for e in (sp.cos(ph), sp.sin(ph), sp.cos(ph)**2, sp.sin(ph)**2, sp.sin(ph) * sp.cos(ph))] == [0, 0, sp.Rational(1, 2), sp.Rational(1, 2), 0])
check("発展5 (1) ⟨(k₁cos + k₂sin)²⟩ = (k₁² + k₂²)/2", zero(avg(sp.expand((k1 * sp.cos(ph) + k2 * sp.sin(ph))**2)) - (k1**2 + k2**2) / 2))
one = lambda a1, a2: quad(lambda p: math.cos(a1 * math.cos(p) + a2 * math.sin(p)) / (2 * pi), 0, 2 * pi)[0]
check("発展5 (1) 1つの波の期待値の N 乗 → e^{−(k₁²+k₂²)/4}（N = 2000、k = (1.2, −0.7)）", near(one(1.2 / sqrt(2000), -.7 / sqrt(2000))**2000, exp(-(1.44 + .49) / 4), 1e-3))
check("発展5 (1) e^{−(x²+y²)}/π の積分1、x の分散 1/2、特性関数 e^{−k²/4}", near(quad(lambda w: exp(-w * w) / sqrt(pi), -inf, inf)[0], 1) and near(quad(lambda w: w * w * exp(-w * w) / sqrt(pi), -inf, inf)[0], .5) and near(quad(lambda w: math.cos(1.3 * w) * exp(-w * w) / sqrt(pi), -inf, inf)[0], exp(-1.69 / 4), 1e-7))
w_ = sp.symbols("w", positive=True)
check("発展5 (1) 半径 √w の外の確率 e^{−w}", zero(sp.integrate(sp.exp(-r**2) / sp.pi * 2 * sp.pi * r, (r, sp.sqrt(w_), sp.oo)) - sp.exp(-w_)))
zz5 = np.exp(1j * rng.uniform(0, 2 * pi, (60000, 60))).sum(axis=1)
I5 = abs(zz5)**2 / 60
check("発展5 (1)(2) 乱数（60 個の波）：期待値 N I₁、標準偏差も同じ、暗い 9.5%", near(I5.mean(), 1, .02) and near(I5.std(), 1, .03) and near((I5 < .1).mean(), .095, .05))
check("発展5 (2) 1 − e^{−0.1} = 0.095、e^{−5} = 0.0067", rnd(1 - exp(-.1), "0.095") and rnd(exp(-5), "0.0067") and rnd(exp(-.1), "0.905"))
check("発展5 (3) 1/√M = 0.05 → 400 枚", near(1 / .05**2, 400))
check("発展5 (3) 2枚の和の密度 s e^{−s}（畳み込み）、0.2 まで 1 − 1.2e^{−0.2} = 0.018", near(quad(lambda w: exp(-w) * exp(-(1.7 - w)), 0, 1.7)[0], 1.7 * exp(-1.7)) and rnd(quad(lambda w: w * exp(-w), 0, .2)[0], "0.018") and rnd(exp(-.2), "0.8187") and rnd(1 - 1.2 * .8187, "0.018"))
check("発展5 (3) 9.5% → 1.8% は、ほぼ5分の1", 5 < (1 - exp(-.1)) / (1 - 1.2 * exp(-.2)) < 5.6)
I2 = (I5[:30000] + I5[30000:]) / 2
check("発展5 (3) 乱数でも、2枚で 1.8%", near((I2 < .1).mean(), .0175, .12))
check("発展5 確かめ：s e^{−s} の積分1、期待値2、0.2²/2 = 0.02", near(quad(lambda w: w * exp(-w), 0, inf)[0], 1) and near(quad(lambda w: w * w * exp(-w), 0, inf)[0], 2) and near(.2**2 / 2, .02))
check("発展5 確かめ：位相がそろうと N² 倍", near(abs(np.exp(1j * np.full(60, .4)).sum())**2, 3600, 1e-9))
check("発展5 誤り1：ガウス分布なら負の強度 16%", rnd(100 * norm.cdf(-1), "16"))
check("発展5 誤り3：0.095² = 0.9%、0.15 と 0.03 の平均は 0.1 より小さい、正方形は三角形の半分", rnd(100 * (1 - exp(-.1))**2, "0.9") and (.15 + .03) / 2 < .1 and near(.1 * .1 / (.2 * .2 / 2), .5))
P5 = typ_array("hatten05-ans.typ", "phases")
check("発展5 図1：40 個の波、同じ乱数から、和の大きさは √40 ≈ 6.3 に近い 6.2", len(P5) == 40 and np.allclose(P5, np.random.default_rng(27).uniform(0, 2 * pi, 40), atol=6e-4) and rnd(abs(np.exp(1j * P5).sum()), "6.2"))
g10 = lambda w: 10**10 * w**9 * exp(-10 * w) / 362880
check("発展5 図2：4we^{−2w} と M = 10 の曲線は、積分1、平均1、分散 1/M", all(near(quad(g, 0, 30)[0], 1, 1e-7) and near(quad(lambda w: w * g(w), 0, 30)[0], 1, 1e-7) and near(quad(lambda w: w * w * g(w), 0, 30)[0] - 1, 1 / M, 1e-6) for g, M in ((lambda w: 4 * w * exp(-2 * w), 2), (g10, 10))))

# ═════════ 総合1　弱い線源の強さを、測りきる ═════════
check("総合1 (1) 1.2e−9 × 0.25 = 3.0e−10、期待値 3.0", near(1.2e-9 * .25, 3e-10) and near(1e10 * 3e-10, 3.0))
check("総合1 (1) 二項分布（10¹⁰ 回、3×10⁻¹⁰）とポアソン分布が一致（n = 0〜9）", all(near(binom.pmf(k, 10**10, 3e-10), poisson.pmf(k, 3), 1e-6) for k in range(10)))
check("総合1 (2) e^{−4} = 0.018、(3/4)⁴ = 81/256 = 0.32", rnd(exp(-4), "0.018") and near(.75**4, 81 / 256) and rnd(81 / 256, "0.32"))
check("総合1 (2) 条件付き確率 = 二項分布（n = 4、7 のすべての m）", all(near(poisson.pmf(m, 3) * poisson.pmf(n - m, 1) / poisson.pmf(n, 4), binom.pmf(m, n, .75), 1e-9) for n in (4, 7) for m in range(n + 1)))
sig = lambda t1, t2, s=3.0, b=1.0: sqrt((s + b) / t1 + b / t2)
check("総合1 (3) 5000 s ずつ 0.032（約 1.1%）、√10 = 3.16", rnd(sig(5000, 5000), "0.032") and rnd(100 * sig(5000, 5000) / 3, "1.1") and rnd(sqrt(10), "3.16"))
n1, n2 = rng.poisson(4 * 5000, 200000), rng.poisson(5000, 200000)
check("総合1 (3) 乱数：差の期待値 3.0、標準偏差 0.032", near((n1 / 5000 - n2 / 5000).mean(), 3, 1e-3) and near((n1 / 5000 - n2 / 5000).std(), sig(5000, 5000), .02))
opt = minimize_scalar(lambda w: sig(w, 1e4 - w), bounds=(100, 9900), method="bounded", options={"xatol": 1e-6}).x
check("総合1 (4) 最小は 2:1、3.0/√T、1% には 10⁴ s（およそ3時間）", near(opt / (1e4 - opt), 2, 1e-4) and near(sig(opt, 1e4 - opt), .03, 1e-6) and 2.7 < 1e4 / 3600 < 3)
opt2 = minimize_scalar(lambda w: sig(w, 1 - w, 2.3, .7), bounds=(.01, .99), method="bounded", options={"xatol": 1e-10}).x
check("総合1 (4) 一般の式（s = 2.3、b = 0.7）", near(opt2 / (1 - opt2), sqrt(3 / .7), 1e-4) and near(sig(opt2, 1 - opt2, 2.3, .7), sqrt(3) + sqrt(.7), 1e-8))
check("総合1 (4) 半分ずつとの差は 5%", rnd(100 * (1 - .03 / sig(5000, 5000)), "5"))
check("総合1 (5) 与えた確率：片側 2σ 0.023、3σ 0.0013、放射性の試料 0.99 と 0.95", rnd(norm.sf(2), "0.023") and rnd(norm.sf(3), "0.0013") and rnd(norm.sf(-30 / sqrt(150)), "0.99") and rnd(norm.sf(-20 / sqrt(150)), "0.95"))
fr = lambda pt, pf: .99 * pf / (.99 * pf + .01 * pt)
check("総合1 (5) 0.0228、0.0327、0.70／0.0013、0.0108、0.12", rnd(.99 * .023, "0.0228") and rnd(.0099 + .99 * .023, "0.0327") and rnd(fr(.99, .023), "0.70") and rnd(.99 * .0013, "0.0013") and rnd(.0095 + .99 * .0013, "0.0108") and rnd(fr(.95, .0013), "0.12"))
check("総合1 (5) 1万個で 99・1・228、95・5・13、合計 108 のうち 13", rnd(9900 * .023, "228") and rnd(9900 * .0013, "13") and 95 + 13 == 108)
check("総合1 (5) 400 s：標準偏差 20 と 24.5、480 回は 4 倍と 4.9 倍（100 s の 130 回は 3 倍と 1.6 倍）", near(sqrt(400), 20) and rnd(sqrt(600), "24.5") and near((480 - 400) / 20, 4) and rnd((600 - 480) / 24.5, "4.9") and near((130 - 100) / 10, 3) and rnd((150 - 130) / sqrt(150), "1.6"))
check("総合1 (5) ポアソン分布のまま足しても、400 s・480 回と、雑音を半分にした 100 s・75 回は、100 s・130 回よりどちらの間違いも少ない", all(poisson.sf(c_, m0) < poisson.sf(130, 100) and poisson.cdf(c_, m1) < poisson.cdf(130, 150) for c_, m0, m1 in ((480, 400, 600), (75, 50, 100))))
check("総合1 もう一歩：ポアソン分布のまま足すと 0.69 と 0.15", rnd(fr(poisson.sf(120, 150), poisson.sf(120, 100)), "0.69") and rnd(fr(poisson.sf(130, 150), poisson.sf(130, 100)), "0.15"))
Tn = rng.exponential(1 / 5.0, (20000, 400)).sum(axis=1)
check("総合1 (6) 乱数：n = 400、r = 5 で期待値 n/r、標準偏差 √n/r", near(Tn.mean(), 80, .002) and near(Tn.std(), 4, .03))
check("総合1 (6) n = 10⁴ で 1%", near(1 / sqrt(1e4), .01))
tt, yy = np.arange(5.), np.array([5.00, 4.62, 4.25, 3.86, 3.48])
sl, ic = np.polyfit(tt, yy, 1)
sa = .01 / sqrt(((tt - 2)**2).sum())
check("総合1 (7) 傾き −0.380、分子 −3.80、標準偏差 0.0032", near(sl, -.38, 1e-9) and near(((tt - 2) * yy).sum(), -3.80, 1e-9) and rnd(sa, "0.0032"))
check("総合1 (7) τ = 2.63 ± 0.02 h、半減期 1.82 ± 0.02 h、0.0032/0.380 = 0.0083", rnd(-1 / sl, "2.63") and rnd(sa / sl**2, "0.02") and rnd(-ln(2) / sl, "1.82") and rnd(ln(2) * sa / sl**2, "0.02") and rnd(sa / .38, "0.0083") and rnd(ln(2), "0.693"))
check("総合1 (7) 書いてある数だけで：0.00316、0.0083、0.022 h、0.015 h、67 s、308 s、2200 回", rnd(.010 / 3.16, "0.00316") and rnd(.00316 / .380, "0.0083") and rnd(2.63 * .0083, "0.022") and rnd(.022 * .693, "0.015") and rnd(ln(2) * sa / sl**2, "0.015") and rnd(exp(5), "148.4") and rnd(exp(3.48), "32.5") and rnd(1e4 / 148.4, "67") and rnd(1e4 / 32.5, "308") and rnd(32.5 * 67 / 100, "22"))
check("総合1 (7) はじめ 67 s、最後 308 s、67 s なら 2200 回ほどで 0.021", rnd(1e4 / exp(5), "67") and rnd(1e4 / exp(3.48), "308") and rnd(67 * exp(3.48) / 100, "22") and rnd(1 / sqrt(67 * exp(3.48)), "0.021"))
check("総合1 確かめ（数値）：直線の値 5.002、4.622、4.242、3.862、3.482、差は 0.01 以内", np.allclose(sl * tt + ic, [5.002, 4.622, 4.242, 3.862, 3.482], atol=5e-4) and abs(yy - sl * tt - ic).max() < .01 and near(yy.mean(), 4.242))
check("総合1 確かめ（極限）：b → 0 で √(s/T)、b ≫ s で 1:1", near((sqrt(3 + 1e-12) + sqrt(1e-12)) / 100, sqrt(3 / 1e4), 1e-5) and near(sqrt((3 + 1e8) / 1e8), 1, 1e-6))
check("総合1 誤り1：√(3/5000) = 0.024", rnd(sqrt(3 / 5000), "0.024"))
check("総合1 誤り3：0.8% と 0.1%、1/0.380 = 2.632", rnd(100 * .0032 / .38, "0.8") and rnd(100 * .003 / 2.632, "0.1") and rnd(1 / .38, "2.632"))

# ═════════ 総合2　ふらつく測定器 ═════════
sg, al = 1.0, .010
i_ = lambda N: np.arange(1, N + 1.)
Cw = lambda N: np.minimum.outer(i_(N), i_(N))  # w_i と w_j の共分散（a² を単位）
check("総合2 (1) √i a が 1.0 mV になるのは 10⁴ 回目", near(sqrt(1e4) * al, sg))
check("総合2 (2) w̄ の分散（共分散の行列から）= (N+1)(2N+1)/(6N)、大きな N で N/3", all(near(Cw(N).mean(), (N + 1) * (2 * N + 1) / (6 * N), 1e-12) for N in (1, 2, 5, 60)) and near(Cw(1500).mean(), 500, 2e-3))
V = lambda N: sg**2 / N + N * al**2 / 3
No = minimize_scalar(V, bounds=(10, 1e4), method="bounded", options={"xatol": 1e-6}).x
check("総合2 (3) N = 173、V = 0.0115、√V = 0.107、2つの項は等しい", rnd(No, "173") and rnd(V(No), "0.0115") and rnd(sqrt(V(No)), "0.107") and near(sg**2 / No, No * al**2 / 3, 1e-3))
check("総合2 (3) N = 10、1000、10⁴ で 0.32、0.19、0.58、N = 1 で 1.0", rnd(sqrt(V(10)), "0.32") and rnd(sqrt(V(1000)), "0.19") and rnd(sqrt(V(1e4)), "0.58") and rnd(sqrt(V(1)), "1.0"))
check("総合2 (3) 与えた平方根 √3、√0.0115、√0.100、√0.0343、√0.333", all(rnd(sqrt(p), q_) for p, q_ in ((3, "1.732"), (.0115, "0.107"), (.1, "0.32"), (.0343, "0.19"), (.333, "0.58"))))
check("総合2 (3) 書いてある数だけで：1.732×100 → 173、0.02/1.732 → 0.0115", rnd(1.732 * 100, "173") and rnd(2 * 1.0 * .010 / 1.732, "0.0115"))
exV = lambda N: sg**2 / N + (N + 1) * (2 * N + 1) / (6 * N) * al**2
check("総合2 (3) 近似しない分散でも、いちばんよい N は 165〜180", 165 < min(range(100, 300), key=exV) < 180)
N4 = 40
Ct = np.eye(N4) * sg**2 + Cw(N4) * al**2 * 1e4  # a を 1.0 mV に大きくして、組の差の共分散を行列で確かめる
L = np.zeros((N4 // 2, N4))
for k in range(N4 // 2):
    L[k, 2 * k], L[k, 2 * k + 1] = 1, -1
Cd = L @ Ct @ L.T
check("総合2 (4) 組の差の共分散は、対角が 2σ² + a²、ほかは0（a = 1.0 mV として）", np.allclose(Cd, np.eye(N4 // 2) * 3.0))
sd = sqrt((2 * sg**2 + al**2) / 5000)
check("総合2 (4) 5000 組で 0.020 mV、(3) の約5分の1、そのままの平均の約 29 分の1", rnd(sd, "0.020") and rnd(sqrt(V(No)) / sd, "5") and rnd(sqrt(V(1e4)) / sd, "29"))
check("総合2 (5) 3倍上 0.0013、ちょうど 0.50、2倍下 0.023", near(.06 / .02, 3) and rnd(norm.sf(3), "0.0013") and near(norm.cdf(0), .5) and near((.10 - .06) / .02, 2) and rnd(norm.cdf(-2), "0.023"))


def slope_stats(N):
    ii = i_(N)
    Q = ((ii - ii.mean())**2).sum()
    cc = (ii - ii.mean()) / Q
    Hm = np.eye(N) - 1 / N - np.outer(ii - ii.mean(), ii - ii.mean()) / Q
    return Q, cc, sqrt(cc @ Cw(N) @ cc), sqrt(np.trace(Hm @ Cw(N)) / (N - 2) / Q)


Q100, c100, s100, naive = slope_stats(100)
check("総合2 (6) Q = N(N+1)(N−1)/12、係数の和 (N−j+1)(j−1)/2", near(Q100, 100 * 101 * 99 / 12) and all(near((i_(100) - 50.5)[j - 1:].sum(), (100 - j + 1) * (j - 1) / 2, 1e-9, 1e-9) for j in (1, 2, 30, 100)))
qq = sp.symbols("q", positive=True)
check("総合2 (6) ∫q²(1−q)² = 1/30、36/30 = 6/5", sp.integrate(qq**2 * (1 - qq)**2, (qq, 0, 1)) == sp.Rational(1, 30) and sp.Rational(36, 30) == sp.Rational(6, 5))
check("総合2 (6) 傾きの標準偏差：N = 100 の正確な値と √(6/(5N)) = 0.11、N = 1000 でも", rnd(s100, "0.11") and rnd(sqrt(.012), "0.11") and near(s100, sqrt(.012), 1e-3) and near(slope_stats(1000)[2], sqrt(1.2 / 1000), 1e-3))
check("総合2 (7) 残差から見積もると 0.009、約 12 分の1", rnd(naive, "0.009") and rnd(s100 / naive, "12") and rnd(.11 / .009, "12"))
W = typ_array("sogo02-ans.typ", "wdata")
gs = np.random.default_rng(34).choice([-1, 1], 100)
ii = i_(100)
b, c0 = np.polyfit(ii, W, 1)
se = sqrt(((W - b * ii - c0)**2).sum() / 98 / Q100)
check("総合2 図2 のデータ：同じ乱数、傾き 0.10a、見積もり 0.009a、11 倍", np.array_equal(W, np.cumsum(gs)) and near(b, typ_num("sogo02-ans.typ", "slope"), 1e-3) and near(c0, typ_num("sogo02-ans.typ", "icpt"), 1e-3) and rnd(b, "0.10") and rnd(se, "0.009") and rnd(b / se, "11"))
check("総合2 確かめ：N = 1 で a²、N = 2 で 1.25a²", near(2 * 3 / 6, 1) and near(3 * 5 / 12, 1.25) and near(Cw(2).mean(), 1.25))
check("総合2 誤り1：独立だと思うと (N+1)/(2N)：N = 2 で 0.75、大きな N で 1/2", near((1 + 2) / 4, 3 / 4) and near(i_(5000).sum() / 5000**2, .5, 1e-3))
nb = 500
half = np.r_[np.full(nb, 1 / nb), np.full(nb, -1 / nb)]
check("総合2 誤り2：前半と後半の差のふらつきは 2n/3 → 10⁴a²/3、0.58 mV、29 倍", near(half @ Cw(2 * nb) @ half, 2 * nb / 3, .01) and rnd(sqrt(1e4 * al**2 / 3 + 2 / 5000), "0.58") and rnd(sqrt(1e4 * al**2 / 3 + 2 / 5000) / sd, "29"))
check("総合2 もう一歩：1 − 2 − 3 + 4 = 0", 1 - 2 - 3 + 4 == 0)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
