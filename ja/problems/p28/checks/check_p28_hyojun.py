#!/usr/bin/env python3
"""問題集 第28巻「放射」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（輪の数値積分、ポテンシャルの差分、軌道を追う計算、乱数、届く時刻の計算）で。
使い方: python3 -B ja/problems/p28/checks/check_p28_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_CEILING, ROUND_FLOOR, ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def zero(ex):
    return sp.simplify(sp.expand(ex)) == 0


def shown(val, txt, mode=ROUND_HALF_UP):
    """原稿に書いた数 txt が、丸める前の値 val をその桁で四捨五入したものか。"""
    t = Decimal(txt)
    return Decimal(repr(float(val))).quantize(t, rounding=mode) == t


# 問題文で与えた値
c0, me, e0c, re_, tau_e, sT = 3.00e8, 9.11e-31, 1.60e-19, 2.82e-15, 6.27e-24, 6.65e-29
mu, ep, c, q, a, r, t, w, p0 = sp.symbols("mu0 epsilon0 c q a r t omega p0", positive=True)
th = sp.symbols("theta", real=True)
MU = 1 / (ep * c**2)

# ══ 標準1　輪の中心の磁場 ══════════════════════════════════════════════
# b = 1, c = 1, μ0 = 1 の単位で、輪の遅延ポテンシャルを数値で積分する
PH = np.linspace(0, 2 * pi, 4001)[:-1]


def A_ring(s, tt, I):
    R = np.sqrt(1 + s * s - 2 * s * np.cos(PH))
    f = I(tt - R) / R
    d = 2 * pi / len(PH)
    return float(np.sum(f * np.cos(PH)) * d / (4 * pi)), float(np.sum(-f * np.sin(PH)) * d / (4 * pi))


kb = 0.8
I_ = lambda x: np.cos(kb * x + 0.3)  # noqa: E731
Id = lambda x: -kb * np.sin(kb * x + 0.3)  # noqa: E731
ok = True
for tt in (0.0, 1.3, 4.1):
    s = 1e-3
    Ay, Ax = A_ring(s, tt, I_)
    ok &= close(Ay, s / 4 * (I_(tt - 1) + Id(tt - 1)), 1e-4) and abs(Ax) < 1e-12
    ok &= close(2 * Ay / s, 0.5 * (I_(tt - 1) + Id(tt - 1)), 1e-4)
check("標準1(1)(2) 輪の数値積分：A_y = (μ0 s/4)[I/b + İ/c]、A_x = 0、B = 2A_y/s = (μ0/2b)[I + (b/c)İ]", ok)
Ay0, _ = A_ring(1e-4, 0, lambda x: np.ones_like(x))
check("標準1(2) 一定の電流では μ0 I/(2b)", close(2 * Ay0 / 1e-4, 0.5, 1e-6))
ramp = lambda x: np.where(x > 0, x, 0.0)  # α = 1  # noqa: E731
Bnum = lambda tt: 2 * A_ring(1e-3, tt, ramp)[0] / 1e-3  # noqa: E731
check("標準1(3) I = αt：t < b/c で 0、t > b/c で μ0αt/(2b)。とび上がった直後は μ0α/(2c)", Bnum(0.9) == 0 and close(Bnum(1.5), 0.75, 1e-4) and close(Bnum(3.0), 1.5, 1e-4) and close(Bnum(1.002), 0.5, 5e-3))
stop = lambda x: np.where(x < 0, 0.0, np.where(x < 3, x, 3.0))  # noqa: E731
check("標準1(3) t = 3 で電流を増やすのをやめても、t = 3 + b/c までは同じ直線の上を進む", close(2 * A_ring(1e-3, 3.9, stop)[0] / 1e-3, 1.95, 1e-4) and close(2 * A_ring(1e-3, 4.2, stop)[0] / 1e-3, 1.5, 1e-4))
eps, T = sp.symbols("epsilon T", positive=True)
F = sp.Function("F")
ser = sp.series(sp.exp(-eps * w) + eps * w * sp.exp(-eps * w), eps, 0, 4).removeO()  # d/dt → ω
check("標準1(4) 展開は I − (1/2)ε²Ï + (1/3)ε³I⃛（1次は消える）", zero(ser - (1 - eps**2 * w**2 / 2 + eps**3 * w**3 / 3)))
x1 = 2 * pi * 0.10 / (c0 / 30e6)
true = np.exp(1j * x1) * (1 - 1j * x1)  # e^{-iωt} の複素振幅
check("標準1(4) ωb/c ≈ 0.063、λ = 10 m。遅れた電流だけのずれ 6.3%、今の電流のずれ 0.20%、比は約30倍",
      close(c0 / 30e6, 10) and shown(x1, "0.063") and shown(100 * abs(np.exp(1j * x1) - true), "6.3") and shown(100 * abs(1 - true), "0.20") and shown(x1**2 / 2, "0.0020") and 28 < abs(np.exp(1j * x1) - true) / abs(1 - true) < 35)
check("標準1 確かめ 振れ幅 √(1 + 0.063²) = 1.0020", shown(math.sqrt(1 + 0.063**2), "1.0020") and close(abs(true), math.sqrt(1 + x1**2)))
check("標準1 誤り2 遅れた電流だけだと t = 2b/c で正しい値の半分", close((2 - 1) / 2, 0.5))
# もう一歩：1/c³ の項（I⃛ = 1）。1/R·I(t−R/c) の3次は −R²I⃛/6
s_ = np.array([0.2, 0.5, 0.9])
A3 = [float(np.sum(-(1 + s * s - 2 * s * np.cos(PH)) / 6 * np.cos(PH)) * 2 * pi / len(PH) / (4 * pi)) for s in s_]
check("標準1 もう一歩 3次の項の磁場は輪の中で一様に μ0b²I⃛/(6c³)", all(close(2 * A3[i] / s_[i], 1 / 6, 1e-9) for i in range(3)))
b, I0 = sp.symbols("b I0", positive=True)
Rrad_loop = mu * sp.pi * b**4 * w**4 / (6 * c**3)
Isin = I0 * sp.cos(w * t)
check("標準1 もう一歩 起電力 −πb²dB/dt = −(μ0πb⁴ω⁴/6c³) I で、係数は輪の放射抵抗 (8π⁵/3)μ0c(b/λ)⁴", zero(-sp.pi * b**2 * mu * b**2 / (6 * c**3) * sp.diff(Isin, t, 4) + Rrad_loop * Isin) and zero(Rrad_loop - sp.Rational(8, 3) * sp.pi**5 * mu * c * (b * w / (2 * sp.pi * c)) ** 4))

# ══ 標準2　どの球面でも、平均の電力は同じ ═════════════════════════════════
pf = sp.Function("p")
P0, P1, P2 = [sp.diff(pf(t - r / c), t, n) for n in range(3)]
phi = sp.cos(th) / (4 * sp.pi * ep) * (P0 / r**2 + P1 / (r * c))
Az = MU * P1 / (4 * sp.pi * r)
Eth = -sp.diff(phi, th) / r + sp.diff(Az, t) * sp.sin(th)
check("標準2(1) E_θ = (sinθ/4πε0)(p/r³ + ṗ/(r²c) + p̈/(rc²))", zero(Eth - sp.sin(th) / (4 * sp.pi * ep) * (P0 / r**3 + P1 / (r**2 * c) + P2 / (r * c**2))))
Bph = sp.simplify((sp.diff(r * (-Az * sp.sin(th)), r) - sp.diff(Az * sp.cos(th), th)) / r)
check("標準2 問題文の B_φ は rot A と合う", zero((Bph - MU * sp.sin(th) / (4 * sp.pi) * (P1 / r**2 + P2 / (r * c))).doit()))
cosine = lambda ex: ex.replace(pf, lambda z: p0 * sp.cos(w * z)).doit()  # noqa: E731
Pin = sp.integrate(sp.expand(cosine(Eth.doit()) * cosine(Bph.doit()) / MU * r**2) * 2 * sp.pi * sp.sin(th), (th, 0, sp.pi))
fP = sp.lambdify((t, r), Pin.subs({w: 1, c: 1, ep: 1, p0: 1}), "numpy")
tg = np.linspace(0, 2 * pi, 20001)[:-1]
avg = 1 / (12 * pi)
ok, okC = True, True
for x in (0.1, 0.5, 1.0, 3.0, 10.0):
    y = fP(tg, x) / avg
    ok &= close(np.mean(y), 1, 1e-6)
    C = math.sqrt(1 + x**-6)
    okC &= close(np.max(y), 1 + C, 1e-6) and close(np.min(y), 1 - C, 1e-6, 1e-7)
check("標準2(2) 平均は kr = 0.1〜10 のどの球面でも μ0p0²ω⁴/(12πc)", ok)
check("標準2(3) 振れ幅 C = √(1 + (kr)⁻⁶)（球面の電力を数値で追った最大と最小）", okC)
Q, X = sp.symbols("Q X", positive=True)
expr = 1 + (1 - 2 / X**2) * sp.cos(2 * Q) + (2 / X - 1 / X**3) * sp.sin(2 * Q)
fe = sp.lambdify((Q, X), expr, "numpy")
check("標準2(3) 途中の式 1 + (1−2/x²)cos2q + (2/x−1/x³)sin2q", all(np.allclose(fP(tg, x) / avg, fe(tg - x, x), rtol=1e-6, atol=1e-6) for x in (0.3, 1.0, 4.0)))
check("標準2(4) kr = 0.1：C ≈ 1000、最大 1001 倍、最小 −999 倍。kr = 1：√2 ≈ 1.41、2.41、−0.41", shown(math.sqrt(1 + 1e6), "1000") and shown(1 + math.sqrt(1 + 1e6), "1001") and shown(1 - math.sqrt(1 + 1e6), "-999") and shown(math.sqrt(2), "1.41") and shown(1 + math.sqrt(2), "2.41") and shown(1 - math.sqrt(2), "-0.41"))
check("標準2 図1 kr = 1 は 1 − cos2q + sin2q、最大は q = 3π/8、q = 7π/8 で 1 − √2", zero(expr.subs(X, 1) - (1 - sp.cos(2 * Q) + sp.sin(2 * Q))) and close(fe(3 * pi / 8, 1), 1 + math.sqrt(2)) and close(fe(7 * pi / 8, 1), 1 - math.sqrt(2)))
p_ = sp.symbols("p_", positive=True)
Er, Et = 2 * p_ * sp.cos(th) / (4 * sp.pi * ep * r**3), p_ * sp.sin(th) / (4 * sp.pi * ep * r**3)
R0 = sp.symbols("R0", positive=True)
U = sp.integrate(sp.integrate(ep / 2 * (Er**2 + Et**2) * 2 * sp.pi * r**2 * sp.sin(th), (th, 0, sp.pi)), (r, R0, sp.oo))
check("標準2 確かめ 静止した双極子の、半径 r の外の電場のエネルギーは p²/(12πε0r³)", zero(U - p_**2 / (12 * sp.pi * ep * R0**3)))
check("標準2 誤り1 ⟨pp̈⟩ = −⟨ṗ²⟩。0 とすると平均が 1 + 1/(kr)² 倍（kr = 1 で 2、0.1 で 101）", close(np.mean(np.cos(tg) * -np.cos(tg)), -np.mean(np.sin(tg) ** 2)) and close(1 + 1 / 0.1**2, 101) and close(np.mean(np.sin(tg) ** 2) / np.mean(np.cos(tg) ** 2), 1, 1e-9))
check("標準2 もう一歩 kr = 10 の最小は −5×10⁻⁷ 倍", shown((1 - math.sqrt(1 + 1e-6)) * 1e7, "-5"))
mix = lambda x: np.cos(x) + 0.4 * np.cos(2 * x + 0.7)  # noqa: E731
d1 = lambda x: -np.sin(x) - 0.8 * np.sin(2 * x + 0.7)  # noqa: E731
d2 = lambda x: -np.cos(x) - 1.6 * np.cos(2 * x + 0.7)  # noqa: E731
check("標準2 もう一歩 正弦波でない周期運動でも、平均は ⟨p̈²⟩ だけで決まる", all(close(np.mean((mix(tg) / x**3 + d1(tg) / x**2 + d2(tg) / x) * (d1(tg) / x**2 + d2(tg) / x) * x**2), np.mean(d2(tg) ** 2), 1e-7) for x in (0.2, 1.0, 5.0)))

# ══ 標準3　折れた電気力線 ═════════════════════════════════════════════
# 独立な確かめ：リエナール-ヴィーヒェルトポテンシャルを差分で微分し、殻の中の電場を求める（c = 1、q/4πε0 = 1）
vf, DT = 1e-3, 0.02
acc = vf / DT


def traj(s):
    if s < 0:
        return 0.0, 0.0
    if s < DT:
        return acc * s * s / 2, acc * s
    return acc * DT**2 / 2 + vf * (s - DT), vf


def LW(x, z, tt):
    g = lambda s: s - tt + math.hypot(x, z - traj(s)[0])  # noqa: E731
    s = brentq(g, tt - 50, tt, xtol=1e-14, rtol=8.9e-16)
    zq, vq = traj(s)
    R = math.hypot(x, z - zq)
    f = 1 / (R - (z - zq) * vq)
    return f, vq * f


def field(rr, thx, tt, h=2e-4):
    x, z = rr * math.sin(thx), rr * math.cos(thx)
    Ex = -(LW(x + h, z, tt)[0] - LW(x - h, z, tt)[0]) / (2 * h)
    Ez = -(LW(x, z + h, tt)[0] - LW(x, z - h, tt)[0]) / (2 * h) - (LW(x, z, tt + h)[1] - LW(x, z, tt - h)[1]) / (2 * h)
    return Ex * math.sin(thx) + Ez * math.cos(thx), Ex * math.cos(thx) - Ez * math.sin(thx)


tt = 40.0
rs = tt - DT / 2
ok = True
for thx in (0.5, pi / 2, 2.2):
    er, et = field(rs, thx, tt)
    ok &= close(et / er, acc * rs * math.sin(thx), 0.01) and close(er, 1 / rs**2, 0.01) and close(et, acc * math.sin(thx) / rs, 0.01)
check("標準3(2)(3) 正確なポテンシャルを微分した殻の中の電場：E_r ≈ q/4πε0r²、E_θ/E_r = ar sinθ/c²、E_θ = μ0qa sinθ/4πr", ok)
er_o, et_o = field(tt + 1, 1.0, tt)
er_i, et_i = field(20.0, 1.0, tt)
zi = traj(tt)[0]
xi, zz = 20 * math.sin(1.0), 20 * math.cos(1.0) - zi
Ri = math.hypot(xi, zz)
ei = (xi * math.sin(1.0) + zz * math.cos(1.0)) / Ri**3, (xi * math.cos(1.0) - zz * math.sin(1.0)) / Ri**3
check("標準3(1) 外側は原点から、内側は今の位置からのクーロンの電場（v/c の1次まで）", close(er_o, 1 / (tt + 1) ** 2, 1e-4) and abs(et_o) < 1e-7 and close(er_i, ei[0], 1e-4) and close(et_i, ei[1], 1e-2))
check("標準3(1) 角 θ までのふたの流束は (q/ε0)(1−cosθ)/2", zero(sp.integrate(2 * sp.pi * sp.sin(th) / (4 * sp.pi), (th, 0, a)) - (1 - sp.cos(a)) / 2))
Dl = sp.symbols("Delta", positive=True)
Eq = q * a * sp.sin(th) / (4 * sp.pi * ep * c**2 * r)
Ush = sp.integrate(ep * Eq**2 * c * Dl * r**2 * 2 * sp.pi * sp.sin(th), (th, 0, sp.pi))
check("標準3(4) 殻のエネルギー ÷ Δt = q²a²/(6πε0c³)、電場だけなら半分", zero(Ush / Dl - q**2 * a**2 / (6 * sp.pi * ep * c**3)))
check("標準3 確かめ v = 0.010c、t = 1000Δt で比は 10", close(0.010 * 1000, 10))
check("標準3 図1 折れ目の角のずれは (v/c) sinθ（v/c = 1/3、ct = 2.25、殻 0.35）", close(0.75 / 2.25, 1 / 3) and close(2.25 - 1.9, 0.35))

# ══ 標準4　電荷を静かに運ぶ ════════════════════════════════════════════
D, TT, s = sp.symbols("D T_0 s", positive=True)
al, be = sp.symbols("alpha beta", real=True)
sol = sp.solve([sp.integrate(al + be * s, (s, 0, TT)), sp.integrate((TT - s) * (al + be * s), (s, 0, TT)) - D], [al, be])
ast = sol[al] + sol[be] * s
check("標準4(2) a* = (6D/T²)(1 − 2t/T) = (12D/T³)(T−t) − 6D/T²", zero(ast - 6 * D / TT**2 * (1 - 2 * s / TT)) and zero(ast - (12 * D / TT**3 * (TT - s) - 6 * D / TT**2)))
v_ = sp.integrate(ast.subs(s, a), (a, 0, s))
check("標準4(2) その動かし方で v(T) = 0、進む距離 D、∫a*² = 12D²/T³（(1) の 3/4）", zero(v_.subs(s, TT)) and zero(sp.integrate(v_, (s, 0, TT)) - D) and zero(sp.integrate(ast**2, (s, 0, TT)) - 12 * D**2 / TT**3) and sp.Rational(12, 16) == sp.Rational(3, 4))
N = 200000
g = (np.arange(N) + 0.5) / N
two = np.where(g < 0.5, 4.0, -4.0)
sine = 2 * pi * np.sin(2 * pi * g)
dist = lambda f: np.mean((1 - g) * f)  # noqa: E731
check("標準4(1) 4D/T² の加速と減速：止まり、距離 D、∫a² = 16D²/T³", close(np.mean(two), 0) and close(dist(two), 1, 1e-6) and close(np.mean(two**2), 16))
check("標準4 確かめ sin の動かし方：条件を満たし、2π² ≈ 19.7", close(np.mean(sine), 0, abs_=1e-9) and close(dist(sine), 1, 1e-6) and close(np.mean(sine**2), 2 * pi**2, 1e-6) and shown(2 * pi**2, "19.7"))
rng = np.random.default_rng(28)
ok = True
for _ in range(30):
    f = sum(rng.normal() * np.cos(n * pi * g + rng.uniform(0, 6)) for n in range(1, 7))
    G = np.vstack([np.ones(N), 1 - g])
    co = np.linalg.solve(G @ G.T / N, np.array([0.0, 1.0]) - G @ f / N)
    f = f + co @ G  # 2つの条件を満たす動かし方
    ok &= close(np.mean(f), 0, abs_=1e-9) and close(dist(f), 1, 1e-9) and np.mean(f**2) >= 12 - 1e-6
    eta = f - 6 * (1 - 2 * g)
    ok &= close(np.mean(f**2), 12 + np.mean(eta**2), 1e-6)
check("標準4(3) 条件を満たす乱数の動かし方30通りは、どれも 12 以上で、超えた分は ∫η²", ok)
Km = sp.Rational(1, 2) * (3 * D / (2 * TT)) ** 2
check("標準4(4) 最大の速さ 3D/2T、K = 9mD²/(8T²)、W/K = (32/3)τ/T", zero(v_.subs(s, TT / 2) - 3 * D / (2 * TT)) and zero(12 * D**2 / TT**3 / Km - sp.Rational(32, 3) / TT))
check("標準4(4) 電子：6.7×10⁻¹¹、最大の速さ 1.5×10⁶ m/s = c/200、2倍の時間で W は 1/8、W/K は 1/2", shown(32 / 3 * tau_e / 1.0e-12 * 1e11, "6.7") and close(1.5 * 1.0e-6 / 1.0e-12, 1.5e6) and close(c0 / 1.5e6, 200))
check("標準4 誤り1 2D/T² とすると 4D²/T³ で最小の 12 より小さい。もう一歩 2回に分けると 48D²/T³（4倍）", 2.0**2 < 12 and close(2 * 12 * 0.25 * 8, 48) and close(48 / 12, 4))

# ══ 標準5　2つの粒子の衝突 ════════════════════════════════════════════
M = 1836.0
f5 = lambda q1, m1, q2, m2: q1 / m1 - q2 / m2  # noqa: E731
check("標準5(2) (ア)(ウ) は 0、(イ) は −1837 e/M、(エ) は 0.5 e/M、電力の比 1.35×10⁷", f5(1, M, 1, M) == 0 and f5(1, 2 * M, 2, 4 * M) == 0 and close(f5(-1, 1, 1, M) * M, -1837) and close(f5(1, M, 1, 2 * M) * M, 0.5) and shown((f5(-1, 1, 1, M) / f5(1, M, 1, 2 * M)) ** 2 / 1e7, "1.35"))
# 2つの粒子の運動を数値で追って、p̈ が (q1/m1 − q2/m2)F であることを見る（力は適当な中心力）
m1, m2, q1, q2 = 1.0, 3.0, -1.0, 2.0


def two_body(_, y):
    d = y[:2] - y[2:4]
    Fv = -d / np.linalg.norm(d) ** 3
    return np.concatenate([y[4:8], Fv / m1, -Fv / m2])


so = solve_ivp(two_body, (0, 2), [2, 0.5, 0, 0, -0.3, 0.2, 0, 0.1], rtol=1e-11, atol=1e-12, dense_output=True)
pv = lambda x: q1 * so.sol(x)[:2] + q2 * so.sol(x)[2:4]  # noqa: E731
h = 2e-3
pdd = (pv(1 + h) - 2 * pv(1) + pv(1 - h)) / h**2
dv = so.sol(1)[:2] - so.sol(1)[2:4]
check("標準5(1) 運動を追って求めた p̈ = (q1/m1 − q2/m2)F", np.allclose(pdd, (q1 / m1 - q2 / m2) * (-dv / np.linalg.norm(dv) ** 3), rtol=1e-4))
v5, b5 = 1.0e7, 1.0e-10
check("標準5(3) ∫dx/(1+x²)² = π/2、∫dx/(1+x²)^{3/2} = 2", close(quad(lambda x: (1 + x * x) ** -2, -np.inf, np.inf)[0], pi / 2, 1e-8) and close(quad(lambda x: (1 + x * x) ** -1.5, -np.inf, np.inf)[0], 2, 1e-8))
re, m_ = sp.symbols("r_e m", positive=True)
bb, vv = sp.symbols("b_5 v_5", positive=True)
W5 = 2 * m_ * re / (3 * c) * (re * c**2) ** 2 * sp.pi / (2 * vv * bb**3)
check("標準5(3) W = πm r_e³c³/(3vb³)、W/K = (2π/3)(r_e c/bv)³。e²/(6πε0c³) = 2m r_e/(3c)", zero(W5 - sp.pi * m_ * re**3 * c**3 / (3 * vv * bb**3)) and zero(W5 / (m_ * vv**2 / 2) - 2 * sp.pi / 3 * (re * c / (bb * vv)) ** 3) and zero((4 * sp.pi * ep * m_ * c**2 * re) / (6 * sp.pi * ep * c**3) - 2 * m_ * re / (3 * c)))
xx = re_ * c0 / (b5 * v5)
WK = 2 * pi / 3 * xx**3
K5 = me * v5**2 / 2
check("標準5(4) かっこ 8.46×10⁻⁴、W/K 1.3×10⁻⁹、K 4.56×10⁻¹⁷ J、W 5.8×10⁻²⁶ J", shown(xx * 1e4, "8.46") and shown(WK * 1e9, "1.3") and shown(K5 * 1e17, "4.56") and shown(WK * K5 * 1e26, "5.8"))
ang = 2 * re_ * c0**2 / (b5 * v5**2)
check("標準5(4) 曲がる角 0.051 rad（約3度）、b = 1.0×10⁻¹¹ m では 0.51 rad", shown(ang, "0.051") and shown(math.degrees(ang), "3") and shown(10 * ang, "0.51"))
# クーロン力で曲がる本当の軌道を追う（長さ b、速さ v の単位）
kq = re_ * c0**2 / (b5 * v5**2)
orb = lambda _, y: [y[2], y[3], -kq * y[0] / math.hypot(y[0], y[1]) ** 3, -kq * y[1] / math.hypot(y[0], y[1]) ** 3, kq**2 / math.hypot(y[0], y[1]) ** 4]  # noqa: E731
so5 = solve_ivp(orb, (0, 2000), [-1000, 1, 1, 0, 0], rtol=1e-10, atol=1e-13)
check(f"標準5(4) 本当の軌道を追うと、曲がる角 {abs(math.atan2(so5.y[3, -1], so5.y[2, -1])):.4f} rad、∫a²dt は式の値の {so5.y[4, -1] / (kq**2 * pi / 2):.3f} 倍", close(abs(math.atan2(so5.y[3, -1], so5.y[2, -1])), ang, 0.02) and close(so5.y[4, -1], kq**2 * pi / 2, 0.15))
check("標準5 確かめ 2 ÷ (π/2) ≈ 1.3、π/2 ≈ 1.57", shown(2 / (pi / 2), "1.3") and shown(pi / 2, "1.57"))
check("標準5 誤り1 (1835/1.5)² ≈ 1.5×10⁶、正しい値の約9分の1", shown((1835 / 1.5) ** 2 / 1e6, "1.5") and shown((1837 / 0.5) ** 2 / (1835 / 1.5) ** 2, "9"))
check("標準5 誤り3 ∫dt/(b²+v²t²) = π/(bv)", close(quad(lambda x: 1 / (1 + x * x), -np.inf, np.inf)[0], pi, 1e-8))

# ══ 標準6　光の減り方から、空気の分子を数える ══════════════════════════════
alp, NN, E0, n1, hh, kk, lam = sp.symbols("alpha_ N E0 n1 h k lambda_", positive=True)
Prad = MU * (alp * E0) ** 2 * (c * kk) ** 4 / (12 * sp.pi * c)
sig = Prad / (c * ep * E0**2 / 2)
check("標準6(1) σ = k⁴α²/(6πε0²)", zero(sig - kk**4 * alp**2 / (6 * sp.pi * ep**2)))
check("標準6(2) √(1+Nα/ε0) の1次は 1 + Nα/(2ε0)。1/h = Nσ から N = 2k⁴(n−1)²h/(3π) = 32π³(n−1)²h/(3λ⁴)", zero(sp.series(sp.sqrt(1 + X), X, 0, 2).removeO() - 1 - X / 2) and zero(1 / (NN * sig.subs(alp, 2 * ep * n1 / NN)) - 3 * sp.pi * NN / (2 * kk**4 * n1**2)) and zero(2 * (2 * sp.pi / lam) ** 4 / (3 * sp.pi) - 32 * sp.pi**3 / (3 * lam**4)))
n6, h6, l6 = 2.8e-4, 8.9e4, 550e-9
N6 = 2 * (2 * pi / l6) ** 4 * n6**2 * h6 / (3 * pi)
check("標準6(3) N ≈ 2.5×10²⁵（π³ ≈ 31、5.5⁴ ≈ 915 の手計算でも）", shown(N6 / 1e25, "2.5") and shown(32 * 31 * n6**2 * h6 / (3 * 915e-28) / 1e25, "2.5") and shown(pi**3, "31") and shown(5.5**4, "915"))
Vd = 4 * pi / 3 * (1.0e-8) ** 3
Nd = Vd * 3.3e28
check("標準6(4) 体積 4.19×10⁻²⁴ m³、N_d ≈ 1.4×10⁵、λ/2π ≈ 88 nm", shown(Vd * 1e24, "4.19") and shown(Nd / 1e5, "1.4") and shown(550 / (2 * pi), "88"))
# 位相を足す計算：半径 10 nm の球の中の点と、でたらめに広がった点（真横への散乱）
k6 = 2 * pi / l6


def intensity(pts):
    dq = k6 * np.array([1.0, 0.0, -1.0])
    return abs(np.sum(np.exp(1j * pts @ dq))) ** 2


nmol = 400
u = rng.normal(size=(nmol, 3))
ball = 1.0e-8 * u / np.linalg.norm(u, axis=1)[:, None] * rng.uniform(size=(nmol, 1)) ** (1 / 3)
gas = np.mean([intensity(rng.uniform(-1e-4, 1e-4, size=(nmol, 3))) for _ in range(3000)])
check(f"標準6(4) 位相の足し算：10 nm の球では {intensity(ball) / nmol**2:.3f}·N²、でたらめな位置では平均 {gas / nmol:.2f}·N", intensity(ball) > 0.98 * nmol**2 and close(gas, nmol, 0.08))
ff6 = lambda nm: (lambda x: 3 * (math.sin(x) - x * math.cos(x)) / x**3)(math.sqrt(2) * 2 * pi * 10 / nm) ** 2  # 真横への散乱での位相のずれの分  # noqa: E731
check("標準6 もう一歩 半径 10 nm の水滴では、青（450 nm）が赤（700 nm）の5倍より強く散乱される", (700 / 450) ** 4 * ff6(450) / ff6(700) > 5)
check("標準6 確かめ 状態方程式の数密度 2.5×10²⁵", shown(1.013e5 * 6.02e23 / (8.31 * 293) / 1e25, "2.5"))
check("標準6 誤り1 平方根を忘れると 1/4 で 6.3×10²⁴。誤り2 (2π)⁴ ≈ 1.56×10³、1.6×10²²", shown(N6 / 4 / 1e24, "6.3") and shown((2 * pi) ** 4 / 1e3, "1.56") and shown(N6 / (2 * pi) ** 4 / 1e22, "1.6"))

# ══ 標準7　どの向きにも円偏光を出す、小さな巻き線 ════════════════════════════
d_, b7, l7 = sp.symbols("d b_7 lambda_7", positive=True)
Icur = I0 * sp.cos(w * t)
Eth7 = MU * sp.diff(Icur * d_, t) * sp.sin(th) / (4 * sp.pi * r)
Eph7 = -MU * sp.diff(Icur * sp.pi * b7**2, t, 2) * sp.sin(th) / (4 * sp.pi * r * c)
check("標準7(1) E_θ = −(μ0I0ωd sinθ/4πr) sinωt、E_φ = +(μ0I0πb²ω² sinθ/4πrc) cosωt", zero(Eth7 + MU * I0 * w * d_ * sp.sin(th) / (4 * sp.pi * r) * sp.sin(w * t)) and zero(Eph7 - MU * I0 * sp.pi * b7**2 * w**2 * sp.sin(th) / (4 * sp.pi * r * c) * sp.cos(w * t)))
d7 = sp.pi * b7**2 * w / c
tot = (Eth7**2 + Eph7**2).subs(d_, d7)
check("標準7(2) d = πb²ω/c = 2π²b²/λ なら、どの θ でも E² が時刻によらない", zero(sp.diff(tot, t)) and zero(d7.subs(w, 2 * sp.pi * c / l7) - 2 * sp.pi**2 * b7**2 / l7))
dn = 2 * pi**2 * 0.10**2 / 6.0
check("標準7(2) d ≈ 0.033 m（3.3 cm）、2 × 9.87 × 0.10²/6.0", shown(dn, "0.033") and shown(pi**2, "9.87"))
# 巻き線の遅延ポテンシャルを直接積分（らせん導線の電流。b, d ≪ λ）して、回る向きと振れ幅を見る
nu = np.linspace(0, 2 * pi, 2001)
b_n, lam_n = 0.02, 6.0  # b/λ を小さくして、展開の次の項を抑える
d_n = 2 * pi**2 * b_n**2 / lam_n


def far(thx, phx, hand=1):
    k = 2 * pi / lam_n
    rh = np.array([math.sin(thx) * math.cos(phx), math.sin(thx) * math.sin(phx), math.cos(thx)])
    thh = np.array([math.cos(thx) * math.cos(phx), math.cos(thx) * math.sin(phx), -math.sin(thx)])
    phh = np.array([-math.sin(phx), math.cos(phx), 0])
    pos = np.stack([b_n * np.cos(nu), hand * b_n * np.sin(nu), d_n * (nu / (2 * pi) - 0.5)], axis=1)
    dl = np.stack([-b_n * np.sin(nu), hand * b_n * np.cos(nu), np.full_like(nu, d_n / (2 * pi))], axis=1)
    ph = np.exp(-1j * k * pos @ rh)[:, None]
    A = np.trapezoid(ph * dl, nu, axis=0)  # e^{-iωt} の複素振幅
    E = 1j * k * A  # E = −∂A/∂t の横成分
    return complex(E @ thh), complex(E @ phh)


ok, okh = True, True
for thx in (0.4, 1.0, pi / 2, 2.5):
    for phx in (0.0, 1.7):
        for hand in (1, -1):
            et, ef = far(thx, phx, hand)
            ratio = ef / et  # 円偏光なら ±i。Re[E e^{-iωt}] で θ̂→φ̂（反時計回り）に回るのは +i
            ok &= abs(abs(ratio) - 1) < 0.06
            okh &= abs(ratio - 1j * hand) < 0.1
check("標準7(2) らせんの導線を直接積分しても、4つの θ で |E_φ/E_θ| ≈ 1", ok)
check("標準7(3) 右ねじでは E_φ = +iE_θ（θ̂ から φ̂ へ、受ける側から見て反時計回り）、逆のねじでは −i", okh)
f7 = [sp.lambdify(t, z.subs(d_, d7).subs({w: 1, c: 1, ep: 1, r: 1, th: 1, I0: 1, b7: 1})) for z in (Eth7, Eph7)]
check("標準7(3) 図2 ωt = 0 で +φ̂、π/2 で −θ̂、π で −φ̂", f7[1](0) > 0 and abs(f7[0](0)) < 1e-12 and f7[0](pi / 2) < 0 and abs(f7[1](pi / 2)) < 1e-12 and f7[1](pi) < 0)
turn = lambda x, dx: math.copysign(1, f7[0](x) * f7[1](x + dx) - f7[1](x) * f7[0](x + dx))  # +1 なら θ̂ から φ̂ へ  # noqa: E731
check("標準7 もう一歩 場所を止めると反時計回り（右ねじの向き）、時刻を止めて r を増やすと逆回り（左ねじの形）", all(turn(x, 0.01) == 1 and turn(x, -0.01) == -1 for x in (0.3, 2.0, 4.5)))
Ra, Rl = 789 * (dn / 6.0) ** 2, 3.07e5 * (0.10 / 6.0) ** 4
check("標準7(4)・確かめ 放射抵抗はどちらも 0.024 Ω（合計は2倍）、d = 0.0329 m", shown(Ra, "0.024") and shown(Rl, "0.024") and close(Ra, Rl, 0.01) and shown(dn, "0.0329"))

# ══ 標準8　光が電子を前へ押すしくみ ════════════════════════════════════════
es, ms, ts = sp.symbols("e m_e tau", positive=True)
v0 = -es * E0 / (ms * w) * sp.sin(w * t)
v1 = -es * E0 * ts / ms * sp.cos(w * t)
Ex = E0 * sp.cos(w * t)
av = lambda z: sp.simplify(sp.integrate(sp.expand(z), (t, 0, 2 * sp.pi / w)) * w / (2 * sp.pi))  # noqa: E731
check("標準8(1) 反作用なし：運動方程式を満たし、仕事率は (e²E0²/2mω) sin2ωt、平均 0", zero(ms * sp.diff(v0, t) + es * Ex) and zero(sp.expand_trig(-es * Ex * v0 - es**2 * E0**2 / (2 * ms * w) * sp.sin(2 * w * t))) and av(-es * Ex * v0) == 0)
vt = v0 + v1
resid = sp.expand(ms * sp.diff(vt, t) + es * Ex - ms * ts * sp.diff(vt, t, 2))
check("標準8(2) 反作用を入れた運動方程式を τ の1次まで満たす", zero(resid.coeff(ts, 0)) and zero(resid.coeff(ts, 1)))
rs8 = es**2 / (4 * sp.pi * ep * ms * c**2)
sT8 = sp.Rational(8, 3) * sp.pi * rs8**2
check("標準8(2) 仕事率の平均 e²E0²τ/(2m) = σ_T I（τ = 2r_e/3c）", zero(av(-es * Ex * vt) - es**2 * E0**2 * ts / (2 * ms)) and zero((es**2 * E0**2 * ts / (2 * ms)).subs(ts, 2 * rs8 / (3 * c)) - sT8 * c * ep * E0**2 / 2))
# 反作用を小さな補正とせずに解いた定常振動（複素振幅）と、磁場の力を時間で直接平均
wt_ = 1e-4
Vc = -1 / (-1j + wt_)  # m = e = E0 = ω = 1、−iv = −1 − τv
vtn = np.real(Vc * np.exp(-1j * tg))
check("標準8(3) 直接解いた速度で、−e v_x B_y の平均 = 仕事率の平均 ÷ c = σ_T I/c", close(np.mean(-vtn * np.cos(tg)), wt_ / 2, 1e-6) and zero(sp.integrate(sp.sin(th) * sp.cos(th) * (1 + sp.cos(th) ** 2), (th, 0, sp.pi))))
F8 = sT * 1.0e18 / c0
check("標準8(4) 力 2.2×10⁻¹⁹ N、加速度 2.4×10¹¹、横の加速度 4.7×10²¹、比 5×10⁻¹¹", shown(F8 * 1e19, "2.2") and shown(F8 / me / 1e11, "2.4") and shown(e0c * 2.7e10 / me / 1e21, "4.7") and shown(F8 / me / (e0c * 2.7e10 / me) * 1e11, "5"))
check("標準8 問題文の E0 = 2.7×10¹⁰ V/m は強度 1.0×10¹⁸ W/m² と合う", shown(math.sqrt(2 * 1.0e18 / (c0 * 8.85e-12)) / 1e10, "2.7"))
w8 = 2 * pi * c0 / 1.0e-6
check("標準8 確かめ ω ≈ 1.9×10¹⁵、速さの振れ幅 2.5×10⁶ m/s（c の1%未満）、ωτ ≈ 1.2×10⁻⁸", shown(w8 / 1e15, "1.9") and shown(e0c * 2.7e10 / (me * w8) / 1e6, "2.5") and e0c * 2.7e10 / (me * w8) < 0.01 * c0 and shown(w8 * tau_e * 1e8, "1.2"))
Fz8 = -vtn * np.cos(tg)  # 磁場の力の z 成分（e = E0 = 1、c で割る前）
check("標準8(4) 磁場の力の z 成分は、瞬間には前にもうしろにも向き（振れ幅は平均よりずっと大きい）、平均は前向き", Fz8.min() < -0.49 and Fz8.max() > 0.49 and np.mean(Fz8) > 0 and Fz8.max() > 1e3 * np.mean(Fz8))
check("標準8 誤り2 2σ_T I/c = 4.4×10⁻¹⁹ N", shown(2 * F8 * 1e19, "4.4"))
check("標準8 誤り3 符号を逆にすると仕事率の平均は −σ_T I", zero(av(-es * Ex * (v0 - v1)) + es**2 * E0**2 * ts / (2 * ms)))

# ══ 標準9　1本の線が散らす光の総量 ═════════════════════════════════════════
w0, gm = sp.symbols("omega_0 gamma", positive=True)
Sig = sp.pi * sT8 * w0**2 / (2 * w0**2 * (2 * rs8 / (3 * c)))
check("標準9(1) Σ = πσ_T/(2τ) = 2π²r_e c（ω0 が消える）", zero(Sig - 2 * sp.pi**2 * rs8 * c))
ok = True
for g9 in (1e-3, 1e-4):
    f = lambda y: y**4 / ((1 - y * y) ** 2 + (g9 * y) ** 2)  # noqa: E731, B023
    W_ = 400 * g9
    val = quad(f, 1 - W_, 1 + W_, points=[1 - 3 * g9, 1, 1 + 3 * g9], limit=800)[0]
    ok &= close(val, pi / (2 * g9), 0.01)
check("標準9(1) もとの断面積を線のまわりで数値積分しても πω0²/(2γ)·σ_T と1%以内で合う", ok)
check("標準9(2) (e²𝒜²/2m) ÷ (cε0𝒜²/π) = πe²/(2ε0mc) = 2π²r_e c、e²/(ε0m) = 4πr_e c²", zero((es**2 / (2 * ms)) / (c * ep / sp.pi) - 2 * sp.pi**2 * rs8 * c) and zero(es**2 / (ep * ms) - 4 * sp.pi * rs8 * c**2))
# 短いパルス（ガウス形、面積 1）でたたいた振動子のエネルギー（m = e = ω0 = 1、減衰は無視）と、パーセバルの等式
sg = 0.02
E9 = lambda x: math.exp(-(x**2) / (2 * sg**2)) / (sg * math.sqrt(2 * pi))  # noqa: E731
s9 = solve_ivp(lambda x, y: [y[1], -y[0] - E9(x)], (-0.3, 0.3), [0, 0], rtol=1e-10, atol=1e-12, max_step=0.005)
en = (s9.y[1, -1] ** 2 + s9.y[0, -1] ** 2) / 2
lhs = quad(lambda x: E9(x) ** 2, -0.4, 0.4, points=[0])[0]
rhs = quad(lambda x: math.exp(-((sg * x) ** 2)) / pi, 0, 600)[0]
check("標準9(2) 短いパルスでたたいた振動子のエネルギーは 𝒜²/2（数値）。∫f² = ∫₀^∞|f̃|²dω/π も数値で合う", close(en, 0.5, 1e-3) and close(lhs, rhs, 1e-5))
check("標準9(3) 2ω0 では高さ 1/4、幅 4 倍。高さ × 幅は同じ", close((1 / 2) ** 2, 0.25) and close(2**2, 4) and close(0.25 * 4, 1))
curA = quad(lambda x: 1 / (1 + 4 * x * x), -np.inf, np.inf)[0]
curB = quad(lambda x: 0.25 / (1 + x * x / 4), -np.inf, np.inf)[0]
check("標準9 図1 2つの曲線の下の面積は同じ、半分の高さの幅は 1 と 4", close(curA, curB, 1e-8) and close(1 / (1 + 4 * 0.25), 0.5) and close(1 / (1 + 4 / 4), 0.5))
S9 = 2 * pi**2 * re_ * c0
check("標準9(4) Σ ≈ 1.67×10⁻⁵、電力 5.5×10⁻¹⁸ W", shown(S9 * 1e5, "1.67") and shown(S9 * 3.3e-13 * 1e18, "5.5"))
pk = 3 * (589e-9) ** 2 / (2 * pi)
g5 = (2 * pi * c0 / 589e-9) ** 2 * tau_e
check("標準9 確かめ 山の高さ 1.7×10⁻¹³ m²、γ ≈ 6.4×10⁷、積 1.1×10⁻⁵、Σ の 0.64 倍（2/π）", shown(pk * 1e13, "1.7") and shown(g5 / 1e7, "6.4") and shown(pk * g5 * 1e5, "1.1") and shown(pk * g5 / S9, "0.64") and shown(2 / pi, "0.64"))
check("標準9 確かめ σ_T/(ω0τ)² = 3λ0²/(2π)", zero(sT8 / (w0 * 2 * rs8 / (3 * c)) ** 2 - 3 * (2 * sp.pi * c / w0) ** 2 / (2 * sp.pi)))
check("標準9 誤り1 半分の π²r_e c ≈ 8.3×10⁻⁶。誤り2 2倍の 4π²r_e c", shown(S9 / 2 * 1e6, "8.3") and close(2 * S9, 4 * pi**2 * re_ * c0))
G10 = 10.0  # 全体の減衰が γ の10倍：散乱 ∝ γ/Γ、取り出す総量は一定
f10 = lambda y, G_: 0.25 / (y * y + G_**2 / 4)  # noqa: E731
sc1, sc10 = [quad(lambda y: f10(y, G_), -np.inf, np.inf)[0] for G_ in (1.0, G10)]
check("標準9 もう一歩 減衰が10倍：高さ 1/100、幅10倍、散乱 1/10、全部（散乱 × Γ/γ）は同じ", close(f10(0, G10) / f10(0, 1.0), 0.01) and close(sc10 / sc1, 0.1, 1e-6) and close(sc10 * G10, sc1, 1e-6))

# ══ 標準10　光より速く見える、明るいかたまり ═════════════════════════════════
Dn = 1.0e6
arrive = lambda x, bt, ca: x + math.hypot(Dn - bt * x * ca, bt * x * math.sqrt(1 - ca * ca)) - Dn  # noqa: E731
ok = all(close(arrive(1.0, bt, ca), 1 - bt * ca, 1e-5, 1e-6) for bt, ca in ((0.8, 0.8), (0.5, -0.3), (0.98, 0.98)))
check("標準10(1) 遠くの観測者に届く時刻の差 Δt/T = 1 − (v/c)cosα（道のりから数値で）", ok)
va = lambda A, B: B * math.sin(A) / (1 - B * math.cos(A))  # noqa: E731
check("標準10(2) 0.48/0.36 ≈ 1.33", shown(0.48 / 0.36, "1.33") and close(va(math.acos(0.8), 0.8), 4 / 3))
A_, B_ = sp.symbols("alpha10 beta10", positive=True)
fa = B_ * sp.sin(A_) / (1 - B_ * sp.cos(A_))
check("標準10(3) 微分の分子は cosα − v/c（に正の因子）", zero(sp.diff(fa, A_) * (1 - B_ * sp.cos(A_)) ** 2 - B_ * (sp.cos(A_) - B_)))
ok = True
for B in (0.3, 0.8, 0.98):
    rr = minimize_scalar(lambda A: -va(A, B), bounds=(1e-6, pi - 1e-6), method="bounded", options={"xatol": 1e-10})
    ok &= close(math.cos(rr.x), B, 1e-6) and close(-rr.fun, B / math.sqrt(1 - B * B), 1e-9)
check("標準10(3) 最大は cosα = v/c のとき v/√(1 − v²/c²)（数値の最大化）", ok)
vobs = 4.8e23 * 1.0e-7 / 3.2e7
bmin = 5 / math.sqrt(26)
check("標準10(4) 1.5×10⁹ m/s = 5.0c、下限 5/√26 ≈ 0.98（切り捨てても）", close(vobs, 1.5e9) and close(vobs / 3.0e8, 5.0) and shown(bmin, "0.98", ROUND_FLOOR) and shown(bmin, "0.98"))
check("標準10(4) 下限より遅いと、どの向きでも 5.0c に届かない。Δt/T = 1/26", max(va(A, bmin - 1e-3) for A in np.linspace(0, pi, 20001)) < 5.0 and close(1 - bmin**2, 1 / 26))
check("標準10 確かめ v = 0.981c、sinα = 0.196、26 × 0.981 × 0.196 ≈ 5.0", shown(bmin, "0.981") and shown(1 / math.sqrt(26), "0.196") and shown(26 * 0.981 * 0.196, "5.0"))
check("標準10 誤り1 0.48c。誤り2・もう一歩 0.48/1.64 ≈ 0.29。誤り3 真横では 0.80c", close(0.8 * 0.6, 0.48) and shown(0.48 / 1.64, "0.29") and close(va(pi / 2, 0.8), 0.8) and close(va(pi - math.acos(0.8), 0.8), 0.48 / 1.64))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
