#!/usr/bin/env python3
"""問題集 第4巻「空間へ」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩の数値・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（数値積分、運動方程式を追う計算、最小化）で確かめる。
使い方: python3 -B ja/problems/p04/checks/check_p04_hyojun.py   （各行が OK なら合格）"""
import math
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize, minimize_scalar

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand_trig(sp.expand(a - b))) == 0


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt（文字列）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    d = Decimal(repr(float(val))) if not isinstance(val, sp.Basic) else Decimal(str(sp.N(val, 30)))
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def line(F, r, a, b):
    """線積分（数値）。r(t) の差分で接線をとる"""
    def f(t):
        h = 1e-6 * (b - a)
        dr = (r(t + h) - r(t - h)) / (2 * h)
        return float(np.dot(F(r(t), dr), dr))
    return quad(f, a, b, epsabs=1e-9, epsrel=1e-9)[0]


g = 9.8
t = sp.symbols("t", real=True)

# ── 標準1　風上へ進むヨット ──────────────────────────
al, ga = sp.symbols("alpha gamma", real=True)
check("標準1(1) cos α cos(γ−α) = {cos γ + cos(2α−γ)}/2", eq(sp.cos(al) * sp.cos(ga - al), (sp.cos(ga) + sp.cos(2 * al - ga)) / 2))
check("標準1(1) (1 + cos γ)/2 = cos²(γ/2)", sp.simplify((1 + sp.cos(ga)) / 2 - sp.cos(ga / 2) ** 2) == 0)


def forward(gam, alp):
    """帆の力 k(w·n)n の e の向きの成分（k = w = 1。角は度）を、ベクトルのまま計算"""
    w_ = np.array([1.0, 0.0])
    n_ = np.array([math.cos(math.radians(alp)), math.sin(math.radians(alp))])
    e_ = np.array([math.cos(math.radians(gam)), math.sin(math.radians(gam))])
    return float(np.dot(np.dot(w_, n_) * n_, e_))


best = []
for G in (0, 30, 60, 90, 120, 150, 170):
    vals = [(forward(G, a / 10), a / 10) for a in range(-900, 901)]
    best.append(max(vals) + (G,))
check("標準1(1) −90°〜90° のすべての帆の向きで、最大は α = γ/2 で cos²(γ/2)", all(abs(a - G / 2) < 0.051 and close(v, math.cos(math.radians(G / 2)) ** 2, 1e-6) for v, a, G in best))
check("標準1(2) γ = 180° では、どの帆の向きでも前向きの力は 0 以下", max(forward(180, a) for a in range(-90, 91)) < 1e-12)
check("標準1(2) γ < 180° では cos²(γ/2) > 0", all(math.cos(math.radians(q / 2)) ** 2 > 0 for q in range(0, 180)))
check("標準1(2) γ = 120°：帆の力 kw/2、前向き kw/4、直交する部分 (√3/4)kw ≈ 0.43kw", close(math.cos(math.radians(60)), 0.5) and close(forward(120, 60), 0.25) and shown(0.5 * math.sin(math.radians(60)), "0.43"))
c_ = sp.symbols("c", real=True)
check("標準1(3) −(c + c²)/2 = {1/4 − (c + 1/2)²}/2、最大は c = −1/2 で 1/8", eq(-(c_ + c_**2) / 2, (sp.Rational(1, 4) - (c_ + sp.Rational(1, 2)) ** 2) / 2) and (-(c_ + c_**2) / 2).subs(c_, -sp.Rational(1, 2)) == sp.Rational(1, 8))
up = lambda q: -math.cos(math.radians(q)) * max(forward(q, q / 2), 0) * 2.0  # noqa: E731  kw/b = 2.0 m/s
m_ = max((up(q / 10), q / 10) for q in range(0, 1801))
check("標準1(3)(4) 風上へ近づく速さは γ = 120° で最大の 0.25 m/s、船の速さ 0.50 m/s", close(m_[0], 0.25) and m_[1] == 120 and close(2.0 * forward(120, 60), 0.5))
check("標準1(4) 900/0.25 = 3600 s = 1時間、道のり 1800 m = 900/cos 60°、風下 450 s、8倍", 900 / 0.25 == 3600 and 0.5 * 3600 == 1800 and close(900 / math.cos(math.radians(60)), 1800) and 900 / 2.0 == 450 and 3600 / 450 == 8)
check("標準1 確かめ 90° で 0、135° で 0.21、150° で 0.12 m/s", close(up(90), 0) and shown(up(135), "0.21") and shown(up(150), "0.12"))
check("標準1 誤り1 kw cos γ：γ = 120° で −1/2、γ = 0° で 1（気づけない）、90° で 0（正しくは 1/2）", close(math.cos(math.radians(120)), -0.5) and close(forward(0, 0), 1) and close(forward(90, 45), 0.5))
check("標準1 誤り2 γ = 150°：船の速さ 0.13 m/s、900 m に約 7800 s、120° の2倍をこえる", shown(2.0 * forward(150, 75), "0.13") and round(900 / up(150), -2) == 7800 and 900 / up(150) > 2 * 3600)
check("標準1 誤り3 900/0.50 = 1800 s", 900 / 0.5 == 1800)


def app(q):
    """船から見た風 w − v e を入れたときの船の速さ（w = 10、k/b = 0.20。帆の向きは最善に）"""
    e_ = np.array([math.cos(math.radians(q)), math.sin(math.radians(q))])

    def f(v):
        wa = np.array([10.0, 0.0]) - v * e_
        b_ = max(0.2 * np.dot(wa, n) * np.dot(n, e_) for n in (np.array([math.cos(x), math.sin(x)]) for x in np.linspace(-math.pi, math.pi, 20001)) if np.dot(wa, n) >= 0)
        return b_ - v
    return brentq(f, 0.01, 5, xtol=1e-6)


check("標準1 もう一歩 船から見た風を入れると、120° で 0.48、風下で 1.7 m/s", shown(app(120), "0.48") and shown(app(0), "1.7"))

# ── 標準2　落ちる的をねらう ────────────────────────────
v0, tau, d = 20.0, 1.0, 10.0
check("標準2(3) d = √(8² + 6²) = 10", math.hypot(8, 6) == 10)


def fly(y0, T, drag, dense=False):
    return solve_ivp(lambda s, y: [y[2], y[3], *(np.array([0, -g]) + drag(np.array(y[2:])))], (0, T), y0, rtol=1e-11, atol=1e-13, dense_output=dense)


nodrag = lambda v: np.zeros(2)  # noqa: E731
lin = lambda v: -v / tau  # noqa: E731
for lab, dr, T, hz in (("抵抗なし 0.50 s、4.8 m", nodrag, 0.5, "4.8"), ("抵抗あり 0.693 s、4.1 m", lin, math.log(2), "4.1")):
    A = fly([0, 0, 16, 12], T, dr).y[:2, -1]
    B = fly([8, 6, 0, 0], T, dr).y[:2, -1]
    check(f"標準2(3) 運動を数値で追うと、球と的が同じ点（{lab}）", np.allclose(A, B, atol=1e-8) and close(A[0], 8, 1e-7) and shown(A[1], hz))
check("標準2(1) 速さ 5, 14, 30 m/s でも、抵抗なしなら t = d/v0 に当たる", all(np.allclose(fly([0, 0, 0.8 * q, 0.6 * q], d / q, nodrag).y[:2, -1], fly([8, 6, 0, 0], d / q, nodrag).y[:2, -1], atol=1e-7) for q in (5, 14, 30)))
D_, V_, T_ = sp.symbols("d v_0 tau", positive=True)
sol = D_ - V_ * T_ * (1 - sp.exp(-t / T_))
check("標準2(2) s = d − v0τ(1 − e^{−t/τ}) は s″ = −s′/τ、s(0) = d、s′(0) = −v0", sp.simplify(sol.diff(t, 2) + sol.diff(t) / T_) == 0 and sol.subs(t, 0) == D_ and sp.simplify(sol.diff(t).subs(t, 0) + V_) == 0)
hit = -T_ * sp.log(1 - D_ / (V_ * T_))
check("標準2(2) t = −τ ln{1 − d/(v0τ)} で s = 0", sp.simplify(sol.subs(t, hit)) == 0)
check("標準2(3) 4.775 → 4.8、ln 2 = 0.693 → 0.69 s", close(6 - 4.9 * 0.25, 4.775) and shown(math.log(2), "0.693") and shown(math.log(2), "0.69"))
check("標準2(3) z = 6.0 − 9.8×0.693 + 9.8×0.50 ≈ 4.1", shown(6 - 9.8 * math.log(2) + 4.9, "4.1") and shown(6 - 9.8 * 0.693 + 4.9, "4.1"))
S = fly([0, 0, 6.4, 4.8], 30, lin, True)
R = fly([8, 6, 0, 0], 30, lin, True)
gap = [np.linalg.norm(R.sol(q)[:2] - S.sol(q)[:2]) for q in np.linspace(0, 30, 301)]
check("標準2(3) v0 = 8.0 m/s では、差は減り続けて 2.0 m に近づき、それより短くならない", min(gap) > 2.0 - 1e-6 and close(gap[-1], 2.0, 1e-5) and all(a >= b - 1e-9 for a, b in zip(gap, gap[1:])))
u_ = sp.symbols("u", positive=True)
check("標準2(4) 差は同じ u で、かっこの中は u² と 3u²", (u_ * u_ - 0) == u_**2 and sp.expand(abs(2 * u_) * 2 * u_ - u_ * u_) == 3 * u_**2)
sq = lambda v: -(g / 9.8**2) * np.linalg.norm(v) * v  # noqa: E731  終端速度 9.8 m/s
ev = lambda s, y: y[0] - 8  # noqa: E731
ev.terminal = True
Q = solve_ivp(lambda s, y: [y[2], y[3], *(np.array([0, -g]) + sq(np.array(y[2:])))], (0, 5), [0, 0, 16, 12], rtol=1e-11, atol=1e-13, events=ev)
mt = fly([8, 6, 0, 0], Q.t[-1], sq).y[:2, -1]
check("標準2 もう一歩 2乗の抵抗（終端速度 9.8 m/s）：x = 8.0 m で球は的より約 0.5 m 高い", close(Q.y[0, -1], 8, 1e-8) and shown(Q.y[1, -1] - mt[1], "0.5"))
Sq = fly([0, 0, 16, 12], 0.4, sq).y[:2, -1]
Mq = fly([8, 6, 0, 0], 0.4, sq).y[:2, -1]
dv = Mq - Sq
check("標準2(4) 途中で差は (0.8, 0.6) に平行でなくなる", abs(dv[0] * 0.6 - dv[1] * 0.8) > 1e-2)
check("標準2 確かめ 球：x = 16×0.50 = 8.0、z = 21.8×0.50 − 9.8×0.693 ≈ 4.1", 16 * 0.5 == 8 and shown(21.8 * 0.5 - 9.8 * 0.693, "4.1"))
check("標準2 確かめ τ → ∞ で d/v0", sp.limit(hit, T_, sp.oo) == D_ / V_)
check("標準2 誤り1 的の落下 1.225 ≈ 1.2 m。1.2 m 上をねらうと、的の 1.2 m 上を通る", shown(0.5 * g * 0.25, "1.2"))
dd = math.hypot(8, 7.2)
Ta = dd / v0
A = fly([0, 0, v0 * 8 / dd, v0 * 7.2 / dd], Ta, nodrag).y[:2, -1]
B = fly([8, 6, 0, 0], Ta, nodrag).y[:2, -1]
check("標準2 誤り1 （数値で追って、差は (0, 1.2) m）", np.allclose(A - B, [0, 1.2], atol=1e-7))
check("標準2 誤り3 0.50 s では e^{−0.50} ≈ 0.61、差は約 2.1 m", shown(math.exp(-0.5), "0.61") and shown(10 - 20 * (1 - math.exp(-0.5)), "2.1"))

# ── 標準3　弱い空気の抵抗で、飛距離はどれだけ縮むか ──────────────
ep, s = sp.symbols("epsilon s", positive=True)
c1 = sp.symbols("c1")
full = (1 + ep) * (1 - sp.exp(-s)) - s
ser = sp.series(full.subs(s, 2 * ep + c1 * ep**2), ep, 0, 4).removeO()
check("標準3(1) s = 2ε + c₁ε² を入れると c₁ = −2/3（s = 2ε(1 − ε/3)）", sp.expand(ser).coeff(ep, 1) == 0 and sp.expand(ser).coeff(ep, 2) == 0 and sp.solve(sp.expand(ser).coeff(ep, 3), c1) == [-sp.Rational(2, 3)])
v, a_, gg, tt = sp.symbols("v0 a g tau", positive=True)
z = (v * sp.sin(a_) + gg * tt) * tt * (1 - sp.exp(-s)) - gg * tt * (s * tt)
check("標準3(1) z/(v_t τ) = (1 + ε)(1 − e^{−s}) − s", sp.simplify(z / (gg * tt * tt) - ((1 + v * sp.sin(a_) / (gg * tt)) * (1 - sp.exp(-s)) - s)) == 0)
sa = 2 * ep * (1 - ep / 3)
check("標準3(2) s/(1 + ε) = 2ε(1 − 4ε/3) + …、係数 4/3", sp.expand(sp.series(sa / (1 + ep), ep, 0, 3).removeO() - 2 * ep * (1 - sp.Rational(4, 3) * ep)) == 0)
check("標準3(2) 2 v0 τ ε cos α = R0", sp.simplify(2 * v * tt * (v * sp.sin(a_) / (gg * tt)) * sp.cos(a_) - v**2 * sp.sin(2 * a_) / gg) == 0)
s2 = 2 * ep * (1 - ep)
check("標準3(2) s² までで止めると s = 2ε(1−ε)、係数 2", sp.expand(sp.series(2 * ep / (1 + ep), ep, 0, 3).removeO() - s2) == 0 and sp.expand(sp.series(s2 - s2**2 / 2, ep, 0, 3).removeO() - 2 * ep * (1 - 2 * ep)) == 0)
check("標準3(2) s = 2ε での項：εs = 2ε²、−s²/2 = −2ε²、−εs²/2 = −2ε³、s³/6 = 4ε³/3", [sp.expand(q.subs(s, 2 * ep)) for q in (ep * s, -s**2 / 2, -ep * s**2 / 2, s**3 / 6)] == [2 * ep**2, -2 * ep**2, -2 * ep**3, sp.Rational(4, 3) * ep**3])
check("標準3(2) 3次までの式から s を引いた残りは εs − s²/2 − εs²/2 + s³/6 + εs³/6", sp.expand((1 + ep) * (s - s**2 / 2 + s**3 / 6) - s - (ep * s - s**2 / 2 - ep * s**2 / 2 + s**3 / 6 + ep * s**3 / 6)) == 0)


def rng(alpha, v0_=20.0, tau_=20.0):
    """落ちる時刻を数値で解いた飛距離（近似なし）と ε"""
    e_ = v0_ * math.sin(alpha) / (g * tau_)
    s0 = brentq(lambda q: (1 + e_) * (1 - math.exp(-q)) - q, 0.5 * e_, 4 * e_ + 1, xtol=1e-14)
    return v0_ * math.cos(alpha) * tau_ * (1 - math.exp(-s0)), e_


Rx, e3 = rng(math.pi / 4)
land = lambda s_, y: y[1] if s_ > 0.1 else 1.0  # noqa: E731
land.terminal = True
Rn = solve_ivp(lambda s_, y: [y[2], y[3], -y[2] / 20, -g - y[3] / 20], (0, 5), [0, 0, 20 / 2**0.5, 20 / 2**0.5], rtol=1e-11, atol=1e-13, events=land).y[0, -1]
R0 = 400 / g
check("標準3(3) 運動方程式を数値で追った飛距離 37.2 m（式の値とも一致）", shown(Rn, "37.2") and close(Rn, Rx, 1e-7))
check("標準3(3) v_t = 196、20/1.41 ≈ 14.2、ε ≈ 0.072、4ε/3 ≈ 0.096、R0 ≈ 40.8", close(g * 20, 196) and shown(20 / 1.41, "14.2") and shown(e3, "0.072") and shown(4 * e3 / 3, "0.096") and shown(R0, "40.8") and shown(14.2 / 196, "0.072"))
R1 = R0 * (1 - 4 * e3 / 3)
check("標準3(3) 見積もり 36.9 m、差 0.3 m、R0 の1%より小さい、ε² ≈ 0.005", shown(R1, "36.9") and shown(Rx - R1, "0.3") and 0 < (Rx - R1) / R0 < 0.01 and shown(e3**2, "0.005"))
Rs, es = rng(math.pi / 4, 20.0, 4000.0)
check("標準3(2) 小さな ε の数値で、縮む割合/ε → 4/3", abs((1 - Rs / R0) / es - 4 / 3) < 1e-3)
de, et = sp.symbols("delta eta", positive=True)
f = sp.sin(2 * a_) - sp.Rational(4, 3) * de * sp.sin(a_) * sp.sin(2 * a_)
fp = sp.diff(f, a_)
check("標準3(4) f′ = 2cos2α − (4/3)δ(cosα sin2α + 2 sinα cos2α)", sp.simplify(fp - (2 * sp.cos(2 * a_) - sp.Rational(4, 3) * de * (sp.cos(a_) * sp.sin(2 * a_) + 2 * sp.sin(a_) * sp.cos(2 * a_)))) == 0)
k1 = sp.symbols("k1")
lead = sp.series(fp.subs(a_, sp.pi / 4 - k1 * de), de, 0, 2).removeO()
check("標準3(4) η = δ/(3√2)", sp.simplify(sp.solve(sp.simplify(lead / de), k1)[0] - 1 / (3 * sp.sqrt(2))) == 0)
opt = minimize_scalar(lambda q: -rng(q)[0], bounds=(0.6, 0.9), method="bounded", options={"xatol": 1e-11}).x
dl = 20 / 196
check("標準3(4) δ ≈ 0.102、η ≈ 0.024 rad ≈ 1.4°（√2 = 1.41、57.3 を使っても同じ）", shown(dl, "0.102") and shown(dl / (3 * 2**0.5), "0.024") and shown(math.degrees(dl / (3 * 2**0.5)), "1.4") and shown(0.102 / (3 * 1.41), "0.024") and shown(0.024 * 57.3, "1.4"))
check("標準3 確かめ 数値で解いた角 43.7°、45° より 1.3° 低い", shown(math.degrees(opt), "43.7") and shown(45 - math.degrees(opt), "1.3"))
check("標準3 確かめ 2ε − 2ε²/3 − 2ε² = 2ε(1 − 4ε/3)", sp.expand(2 * ep - 2 * ep**2 / 3 - 2 * ep**2 - 2 * ep * (1 - 4 * ep / 3)) == 0)
check("標準3 確かめ 2ετ = 2 v0 sin α/g（抵抗のないときの落ちる時刻）", sp.simplify(2 * (v * sp.sin(a_) / (gg * tt)) * tt - 2 * v * sp.sin(a_) / gg) == 0)
check("標準3 誤り1 係数 2 なら 34.9 m で、37.2 m より 2 m 以上短い", shown(R0 * (1 - 2 * e3), "34.9") and Rx - R0 * (1 - 2 * e3) > 2)
check("標準3 誤り2 係数 1 なら 37.9 m、差 0.7 m", sp.expand(sp.series(1 - sp.exp(-2 * ep), ep, 0, 3).removeO() - (2 * ep - 2 * ep**2)) == 0 and shown(R0 * (1 - e3), "37.9") and shown(R0 * (1 - e3) - Rx, "0.7"))
check("標準3 誤り2 差 0.7 m は R0 の約 1.7% で、ε²（約 0.5%）の3倍ほど", shown((R0 * (1 - e3) - Rx) / R0 * 100, "1.7") and shown(e3**2 * 100, "0.5") and round((R0 * (1 - e3) - Rx) / R0 / e3**2) == 3)
check("標準3 もう一歩 いちばんよい角にしても、伸びるのは約 4 cm", shown((rng(opt)[0] - Rx) * 100, "4"))

# ── 標準4　らせんのすべり台 ────────────────────────────
Rr, be, mm = sp.symbols("R beta m", positive=True)
ph = sp.Function("phi")(t)
r4 = sp.Matrix([Rr * sp.cos(ph), Rr * sp.sin(ph), -Rr * ph * sp.tan(be)])
v4, a4 = r4.diff(t), r4.diff(t, 2)
sp4 = Rr * ph.diff(t) / sp.cos(be)
vh = sp.Matrix([-sp.cos(be) * sp.sin(ph), sp.cos(be) * sp.cos(ph), -sp.sin(be)])
pp = sp.Matrix([-sp.cos(ph), -sp.sin(ph), 0])
check("標準4(1) v = Rφ′/cos β、v の向きの単位ベクトル", sp.simplify(v4 - sp4 * vh) == sp.zeros(3, 1) and sp.simplify(vh.dot(vh)) == 1)
check("標準4(1) a = (dv/dt) v̂ + (v² cos²β/R) p̂、v̂·p̂ = 0", sp.simplify(a4 - sp4.diff(t) * vh - sp4**2 * sp.cos(be) ** 2 / Rr * pp) == sp.zeros(3, 1) and sp.simplify(vh.dot(pp)) == 0)
Gv = sp.Matrix([0, 0, -mm * gg])
Gp = Gv - Gv.dot(vh) * vh
check("標準4(2) 重力の進む向きの成分 mg sin β、直交する部分の大きさ mg cos β、p̂ と直交", sp.simplify(Gv.dot(vh) - mm * gg * sp.sin(be)) == 0 and sp.simplify(Gp.dot(Gp) - (mm * gg * sp.cos(be)) ** 2) == 0 and sp.simplify(Gp.dot(pp)) == 0)
q_ = sp.symbols("q", positive=True)
Nv = mm * q_**2 * sp.cos(be) ** 2 / Rr * pp - Gp
check("標準4(2) |N|² = m²{(g cos β)² + (v² cos²β/R)²}", sp.simplify(Nv.dot(Nv) - mm**2 * ((gg * sp.cos(be)) ** 2 + (q_**2 * sp.cos(be) ** 2 / Rr) ** 2)) == 0)
N4 = lambda q: math.hypot(g * 0.8, q * q * 0.64 / 3.0)  # noqa: E731
f4 = lambda q: g * 0.6 - 0.45 * N4(q)  # noqa: E731
check("標準4(3) sin β = 3/5、cos β = 4/5、0.75/0.45 = 5/3、√(25/9 − 1) = 4/3", close(math.sin(math.atan(0.75)), 0.6) and close(math.cos(math.atan(0.75)), 0.8) and close(0.75 / 0.45, 5 / 3) and close(math.sqrt(25 / 9 - 1), 4 / 3))
check("標準4(3) f(v) = 0 の解は 7.0 m/s、v∞² = 49", close(brentq(f4, 0.1, 50), 7.0) and close(g * 3 / 0.8 * 4 / 3, 49))
check("標準4(3) f は減り続け、f(0) > 0（tan β > μ）", f4(0) > 0 and all(f4(k / 10) > f4((k + 1) / 10) for k in range(0, 300)))
mu = sp.symbols("mu", positive=True)
vinf2 = gg * Rr / sp.cos(be) * sp.sqrt(sp.tan(be) ** 2 / mu**2 - 1)
check("標準4(3) v∞ の式で (g sin β/μ)² = (g cos β)² + (v² cos²β/R)²", sp.simplify((gg * sp.sin(be) / mu) ** 2 - (gg * sp.cos(be)) ** 2 - (vinf2 * sp.cos(be) ** 2 / Rr) ** 2) == 0)


def helix(v_init, mu_):
    """3次元の運動方程式を解かずに、(速さ, 角) を追う"""
    return solve_ivp(lambda s_, y: [g * 0.6 - mu_ * N4(y[0]), y[0] * 0.8 / 3.0], (0, 40), [v_init, 0], rtol=1e-10, atol=1e-12, dense_output=True)


check("標準4(3) 初速 0 からも 15 m/s からも 7.0 m/s に近づく", all(close(helix(q, 0.45).y[0, -1], 7.0, 1e-6) for q in (0.0, 15.0)))
check("標準4(4) まっすぐな斜面 2.352 → 2.4 m/s²", close(g * (0.6 - 0.45 * 0.8), 2.352) and shown(g * (0.6 - 0.36), "2.4"))
h1 = 2 * math.pi * 3 * 0.75
fr = helix(0.0, 0.0)
t1 = brentq(lambda s_: fr.sol(s_)[1] - 2 * math.pi, 0.1, 30)
check("標準4(4) 1周で 14.1 m、摩擦なしで 16.6 m/s（運動を追っても同じ。π = 3.14 でも同じ）", shown(h1, "14.1") and shown(math.sqrt(2 * g * h1), "16.6") and close(fr.sol(t1)[0], math.sqrt(2 * g * h1), 1e-6) and close(2 * 3.14 * 3 * 0.75, 14.13) and round(2 * 9.8 * 14.13) == 277 and shown(math.sqrt(277), "16.6"))
check("標準4 確かめ v = 7.0：10.5、7.84、13.1、×μ ≈ 5.9、g sin β = 5.88", shown(49 * 0.64 / 3, "10.5") and close(g * 0.8, 7.84) and shown(N4(7), "13.1") and shown(0.45 * N4(7), "5.9") and close(g * 0.6, 5.88))
check("標準4 確かめ R → ∞ で |N| → mg cos β、v∞ → ∞", sp.limit(vinf2.subs({be: sp.atan(sp.Rational(3, 4)), mu: sp.Rational(9, 20), gg: 1}), Rr, sp.oo) == sp.oo)
check("標準4 誤り1 cos²β を落とすと 5.6 m/s", close(brentq(lambda q: g * 0.6 - 0.45 * math.hypot(g * 0.8, q * q / 3), 0.1, 50), 5.6))
check("標準4 誤り2 足し算にすると約 4.9 m/s、v = 0 では同じ", shown(brentq(lambda q: g * 0.6 - 0.45 * (g * 0.8 + q * q * 0.64 / 3), 0.1, 50), "4.9") and close(N4(0), g * 0.8))
he = helix(0.0, 0.45)
t2 = brentq(lambda s_: he.sol(s_)[1] - 2 * math.pi, 0.1, 30)
t3 = brentq(lambda s_: he.sol(s_)[1] - 4 * math.pi, 0.1, 30)
check("標準4 もう一歩 止まった状態から1周で約 6.9 m/s、2周目の終わりで 7.0 m/s", shown(he.sol(t2)[0], "6.9") and shown(he.sol(t3)[0], "7.0"))
check("標準4 もう一歩 2周目は、増える運動エネルギーが減るポテンシャルエネルギーの1%より小さい", 0 < (he.sol(t3)[0] ** 2 - he.sol(t2)[0] ** 2) / 2 / (g * h1) < 0.01)

# ── 標準5　3隻の船の温度計 ─────────────────────────────
Tt = -0.50
grad = np.linalg.solve(np.array([[20.0, 0], [0, 20.0]]), np.array([0.10 - Tt, -1.30 - Tt]))
check("標準5(1) ∇T = (0.030, −0.040) ℃/km、大きさ 0.050", np.allclose(grad, [0.030, -0.040]) and close(np.hypot(*grad), 0.050))
X, Y = sp.symbols("x y", real=True)
xt, yt = sp.Function("xt")(t), sp.Function("yt")(t)
Tg = sp.sin(X) * Y + t**2 * X
check("標準5(1) 3変数の連鎖律（ためしの関数）", sp.simplify(sp.diff(Tg.subs({X: xt, Y: yt}), t) - (Tg.diff(X) * xt.diff(t) + Tg.diff(Y) * yt.diff(t) + Tg.diff(t)).subs({X: xt, Y: yt})) == 0)
Tm = 15 + sp.Rational(3, 100) * X - sp.Rational(4, 100) * Y - t / 2
read = lambda vx, vy: float(Tm.subs({X: vx * t, Y: vy * t}).diff(t))  # noqa: E731
check("標準5(1) 読み：止まる −0.50、東 +0.10、北 −1.30", close(read(0, 0), -0.5) and close(read(20, 0), 0.10) and close(read(0, 20), -1.30))
check("標準5(2) 向き (0.60, −0.80)、等温線 (0.80, 0.60) と直交、東から南へ約 53°", np.allclose(grad / 0.05, [0.6, -0.8]) and close(0.8 * 0.6 - 0.6 * 0.8, 0) and shown(math.degrees(math.atan2(0.8, 0.6)), "53"))
rs = minimize(lambda q: q[0] ** 2 + q[1] ** 2, [1.0, 1.0], constraints={"type": "eq", "fun": lambda q: 3 * q[0] - 4 * q[1] - 50}, options={"ftol": 1e-14})
check("標準5(3) 3v_x − 4v_y = 50 の中でいちばん遅いのは (6.0, −8.0)、10 km/h", np.allclose(rs.x, [6, -8], atol=1e-5) and close(math.hypot(6, 8), 10) and close(read(6, -8), 0))
check("標準5(3) 真東へ 50/3 ≈ 16.7 km/h", shown(50 / 3, "16.7") and close(read(50 / 3, 0), 0))
check("標準5(4) 等温線：0.60x − 0.80y = 10t の上で T = T0（1時間後、原点から 10 km）", sp.simplify(Tm.subs(X, (10 * t + sp.Rational(4, 5) * Y) / sp.Rational(3, 5)) - 15) == 0)
check("標準5(3)(4) いちばん遅い速度に等温線に沿う分を足しても読みは 0", all(close(read(6 + 0.8 * q, -8 + 0.6 * q), 0, abs_=1e-12) for q in (-30, -5, 7, 40)))
check("標準5 確かめ 0.18 + 0.32 = 0.50", close(0.030 * 6 + 0.040 * 8, 0.50) and close(0.030 * 6, 0.18) and close(0.040 * 8, 0.32))
check("標準5 誤り1 (0.005, −0.065) では東へ進む船の読みが −0.40", close(0.10 / 20, 0.005) and close(-1.30 / 20, -0.065) and close(-0.5 + 0.005 * 20, -0.40))
check("標準5 誤り2 (−6.0, 8.0) では −1.0 ℃/h", close(read(-6, 8), -1.0))
check("標準5 誤り3 (16, 12) km/h は等温線に平行で、読みは −0.50", close(16 / 12, 0.8 / 0.6) and close(read(16, 12), -0.5))
check("標準5 図 等温線の間隔 10 km が 0.50 ℃", close(0.05 * 10, 0.5))

# ── 標準6　結び目のつり合いと、いちばん短い道 ────────────────────
px, py, ax, ay = sp.symbols("p_x p_y a_x a_y", real=True)
dist = sp.sqrt((px - ax) ** 2 + (py - ay) ** 2)
check("標準6(1) ∇|r − a| = (r − a)/|r − a|", sp.simplify(dist.diff(px) - (px - ax) / dist) == 0 and sp.simplify(dist.diff(py) - (py - ay) / dist) == 0)
th = sp.symbols("theta", real=True)
check("標準6(2) 2 + 2cos θ = 1 → 120°、9 + 16 + 24cos θ = 25 → 90°", sp.solve(sp.Eq(2 + 2 * c_, 1), c_) == [-sp.Rational(1, 2)] and sp.acos(-sp.Rational(1, 2)) == 2 * sp.pi / 3 and sp.solve(sp.Eq(25 + 24 * c_, 25), c_) == [0])


def knot(ms, hs, x0):
    m6 = minimize(lambda p: sum(w * np.linalg.norm(np.array(p) - q) for w, q in zip(ms, hs)), x0, method="Nelder-Mead", options={"xatol": 1e-11, "fatol": 1e-14, "maxiter": 4000})
    us = [(m6.x - q) / np.linalg.norm(m6.x - q) for q in hs]
    return m6, us


hs = [np.array([-2.9, -1.0]), np.array([3.1, -0.6]), np.array([0.4, 2.7])]
m6, us = knot([1, 1, 1], hs, [0.1, 0.3])
check("標準6(1)(2) 同じおもり：U の最小の点で力の和は 0、どの2本も 120°（ほかの三角形でも）", np.linalg.norm(sum(us)) < 1e-4 and all(abs(math.degrees(math.acos(np.dot(us[i], us[j]))) - 120) < 0.02 for i, j in ((0, 1), (1, 2), (0, 2))))
m7, u7 = knot([3, 4, 5], [np.array([-3.0, 0]), np.array([3.0, 0]), np.array([0.5, 5.0])], [0.5, 2.0])
check("標準6(2) おもり 3:4:5：1本目と2本目は 90°", abs(math.degrees(math.acos(np.dot(u7[0], u7[1]))) - 90) < 0.02)
ss, e1, bx, by = sp.symbols("s_ e1 b_x b_y", real=True)
rr = sp.sqrt((bx + ss * sp.cos(e1)) ** 2 + (by + ss * sp.sin(e1)) ** 2)
r0 = sp.sqrt(bx**2 + by**2)
check("標準6(3) d²|r − a|/ds² = {1 − (û·ê)²}/|r − a|", sp.simplify(rr.diff(ss, 2).subs(ss, 0) - (1 - (bx * sp.cos(e1) + by * sp.sin(e1)) ** 2 / r0**2) / r0) == 0)
rg = np.random.default_rng(4)
check("標準6(3) つり合いの点の U は、乱数でとった 20000 点のどれよりも小さい", all(sum(np.linalg.norm(p - q) for q in hs) >= m6.fun - 1e-9 for p in rg.uniform(-6, 6, (20000, 2))))
check("標準6(3) 1直線上にない3つの穴では、U の2階微分はどの点・どの向きでも正（最小の点は1つ）", all(sum((1 - (np.dot(p - q, w) / np.linalg.norm(p - q)) ** 2) / np.linalg.norm(p - q) for q in hs) > 0 for p, w in ((rg.uniform(-6, 6, 2), np.array([math.cos(a), math.sin(a)])) for a in rg.uniform(0, 2 * math.pi, 5000))))
town = [np.array([-3.0, 0]), np.array([3.0, 0]), np.array([0, 4.0])]
m8, u8 = knot([1, 1, 1], town, [0.3, 1.0])
tot = lambda x_, y_: sum(np.linalg.norm(np.array([x_, y_]) - q) for q in town)  # noqa: E731
check("標準6(4) 分かれ道 (0, √3)、和 4 + 3√3 ≈ 9.2（9.20）km", np.allclose(m8.x, [0, 3**0.5], atol=1e-4) and close(m8.fun, 4 + 3 * 3**0.5, 1e-8) and shown(4 + 3 * 3**0.5, "9.2") and shown(4 + 3 * 3**0.5, "9.20") and shown(3**0.5, "1.73"))
check("標準6 確かめ (0,1) で 9.32、(0,2) で 9.21、2辺をたどると 10", shown(tot(0, 1), "9.32") and shown(tot(0, 2), "9.21") and close(tot(0, 1), 2 * 10**0.5 + 3) and close(tot(0, 2), 2 * 13**0.5 + 2) and close(tot(0, 4), 10))
M1, M2 = sp.symbols("m1 m2", positive=True)
check("標準6 確かめ m3 = m1 + m2 なら cos θ = 1", sp.simplify(((M1 + M2) ** 2 - M1**2 - M2**2) / (2 * M1 * M2)) == 1)
k159, k161 = knot([1, 1, 1.59], town, [0.2, 2.0])[0].x, knot([1, 1, 1.61], town, [0.2, 2.0])[0].x
check("標準6 確かめ (4) の町の位置の穴で m1 = m2 = 1：θ が穴3での角 2arctan(3/4) と等しくなる m3 = 1.6（2 より手前）で、結び目は穴3に着く", close(2 * math.cos(math.atan(3 / 4)), 1.6) and k159[1] < 3.95 and np.allclose(k161, [0, 4], atol=1e-3))
check("標準6 誤り1 重心 (0, 4/3) では 9.23 km", np.allclose(sum(town) / 3, [0, 4 / 3]) and shown(tot(0, 4 / 3), "9.23"))
check("標準6 誤り3 h = 3√3 ≈ 5.2 > 4", shown(3 * 3**0.5, "5.2") and 3 * 3**0.5 > 4)
check("標準6 もう一歩 角 θ の2本の力の和は 2cos(θ/2)：120° で 1、それより大きいと 1 より小さい", close(2 * math.cos(math.radians(60)), 1) and all(2 * math.cos(math.radians(q / 2)) < 1 for q in range(121, 180)))
wide = [np.array([-3.0, 0]), np.array([3.0, 0]), np.array([0, 1.0])]
m9 = minimize(lambda p: sum(np.linalg.norm(np.array(p) - q) for q in wide), [0.4, 0.3], method="Nelder-Mead", options={"xatol": 1e-10, "fatol": 1e-13})
check("標準6 もう一歩 角が 120° 以上の三角形（(±3,0)、(0,1)）では、分かれ道は (0, 1) に重なる", 2 * math.degrees(math.atan(3)) > 120 and np.allclose(m9.x, [0, 1], atol=1e-4))

# ── 標準7　風の中を1周する ────────────────────────────
b7, v7 = 2.5, 10.0


def work(path, force):
    """区間ごとの直線の道に沿った仕事"""
    P = [np.array(q, float) for q in path]
    tot_ = 0.0
    for p, q in zip(P[:-1], P[1:]):
        L_ = np.linalg.norm(q - p)
        e_ = (q - p) / L_
        tot_ += quad(lambda s_: float(np.dot(force(p + s_ * e_, v7 * e_), e_)), 0, L_)[0]
    return tot_


rect = [(0, 0), (400, 0), (400, 100), (0, 100), (0, 0)]
wf = lambda wind: (lambda p, v_: -b7 * (v_ - wind(p)))  # noqa: E731
check("標準7(1) 一定の風 (3, −2)、(0, 0)、(−7, 5) で、長方形の1周はどれも −25 kJ", all(close(work(rect, wf(lambda p, w=w: np.array(w))), -25000, 1e-9) for w in ((3.0, -2.0), (0.0, 0.0), (-7.0, 5.0))))
Rc = 1000 / (2 * math.pi)
circ = lambda q: np.array([Rc * math.cos(q), Rc * math.sin(q)])  # noqa: E731
check("標準7(1) 円い道（L = 1000 m）でも −25 kJ", close(line(lambda p, dr: -b7 * (v7 * dr / np.linalg.norm(dr) - np.array([3.0, -2.0])), circ, 0, 2 * math.pi), -25000, 1e-6))
cq, wq, Dq, vq = sp.symbols("c w D v", positive=True)
check("標準7(2) −c(v−w)²D − c(v+w)²D = −2cD(v² + w²)", sp.expand(-cq * (vq - wq) ** 2 * Dq - cq * (vq + wq) ** 2 * Dq + 2 * cq * Dq * (vq**2 + wq**2)) == 0)
sqf = lambda w: (lambda p, v_: -0.25 * np.linalg.norm(v_ - w) * (v_ - w))  # noqa: E731
trip = [(0, 0), (500, 0), (0, 0)]
check("標準7(2) 風なし −25 kJ、4.0 m/s で −29 kJ（行き −4.5、帰り −24.5 kJ）", close(work(trip, sqf(np.array([0.0, 0]))), -25000, 1e-9) and close(work(trip, sqf(np.array([4.0, 0]))), -29000, 1e-9) and close(work(trip[:2], sqf(np.array([4.0, 0]))), -4500, 1e-9) and close(work(trip[1:], sqf(np.array([4.0, 0]))), -24500, 1e-9))
check("標準7(2) 帰りに増える分 12 kJ、行きに減る分 8.0 kJ", 24.5 - 12.5 == 12 and 12.5 - 4.5 == 8)
sh = lambda p: np.array([0.040 * p[1], 0.0])  # noqa: E731
ccw, cw = work(rect, wf(sh)), work(rect[::-1], wf(sh))
check("標準7(3) 反時計回り −29 kJ、時計回り −21 kJ、差 8.0 kJ = 2bκ × 面積", close(ccw, -29000, 1e-9) and close(cw, -21000, 1e-9) and close(2 * b7 * 0.040 * 40000, cw - ccw, 1e-9))
check("標準7(3) 奥の辺の風 4.0 m/s、線積分 −1600 m²/s、×b で −4.0 kJ", close(0.040 * 100, 4) and close(-4.0 * 400, -1600) and close(b7 * -1600, -4000))
check("標準7(3) ほかの長方形（250 m × 60 m）でも差は 2bκpq", close(work([(0, 0), (250, 0), (250, 60), (0, 60), (0, 0)][::-1], wf(sh)) - work([(0, 0), (250, 0), (250, 60), (0, 60), (0, 0)], wf(sh)), 2 * b7 * 0.040 * 250 * 60, 1e-9))
bb, kap, w1, w2 = sp.symbols("b kappa w1 w2", real=True)
check("標準7(4) U = −b w·r で −∇U = b w。(bκy, 0) は ∂F_x/∂y = bκ ≠ 0 = ∂F_y/∂x", -sp.diff(-bb * (w1 * X + w2 * Y), X) == bb * w1 and -sp.diff(-bb * (w1 * X + w2 * Y), Y) == bb * w2 and sp.diff(bb * kap * Y, Y) == bb * kap)
check("標準7 確かめ 辺ごと：−10 − 14 − 2.5 − 2.5 = −29 kJ（力 25 N、35 N）", b7 * 10 == 25 and b7 * 14 == 35 and -25 * 400 - 35 * 400 - 2 * 25 * 100 == -29000)
check("標準7 確かめ b v = c v² = 25 N", b7 * v7 == 0.25 * v7**2 == 25)
check("標準7 もう一歩 ∮w·dr = −κpq、面積で割ると −κ", close(-0.040 * 100 * 400 / 40000, -0.040))
check("標準7 図 風の矢印の長さは y に比例（0.25, 0.5, 0.75, 1）", all(close(1.25 * k_, 1.25 * (100 * k_) * 0.040 / 4.0) for k_ in (0.25, 0.5, 0.75, 1)))

# ── 標準8　3本のばねで支えた物体のゆれ ──────────────────────
k8, p8, l8 = sp.symbols("k phi ell", positive=True)
nx, ny = sp.cos(p8), sp.sin(p8)
q8 = sp.sqrt((l8 * nx - X) ** 2 + (l8 * ny - Y) ** 2)
Fx, Fy = k8 * (1 - l8 / q8) * (l8 * nx - X), k8 * (1 - l8 / q8) * (l8 * ny - Y)
at0 = lambda e: sp.simplify(sp.simplify(e).subs({X: 0, Y: 0}))  # noqa: E731
check("標準8(1) 原点で F = 0、∂F_x/∂x = −k n_x²、∂F_x/∂y = ∂F_y/∂x = −k n_x n_y、∂F_y/∂y = −k n_y²", at0(Fx) == 0 and at0(Fy) == 0 and sp.simplify(at0(Fx.diff(X)) + k8 * nx**2) == 0 and sp.simplify(at0(Fx.diff(Y)) + k8 * nx * ny) == 0 and sp.simplify(at0(Fy.diff(X)) + k8 * nx * ny) == 0 and sp.simplify(at0(Fy.diff(Y)) + k8 * ny**2) == 0)
check("標準8(1) ∂q/∂x、∂q/∂y は原点で −n_x、−n_y", sp.simplify(at0(q8.diff(X)) + nx) == 0 and sp.simplify(at0(q8.diff(Y)) + ny) == 0)
check("標準8(2) F = −∇{(1/2)k(q − ℓ)²}（近似なしで保存力）", sp.simplify(Fx + sp.diff(k8 * (q8 - l8) ** 2 / 2, X)) == 0 and sp.simplify(Fy + sp.diff(k8 * (q8 - l8) ** 2 / 2, Y)) == 0)


def spr(p, degs, k=1.0, l0=1.0):
    """本当のばねの力（近似なし）"""
    F = np.zeros(2)
    for dg in degs:
        Q_ = l0 * np.array([math.cos(math.radians(dg)), math.sin(math.radians(dg))])
        dv_ = Q_ - p
        L_ = np.linalg.norm(dv_)
        F += k * (L_ - l0) * dv_ / L_
    return F


hh = 1e-5
check("標準8(2) 向きも本数もそろわない4本（10°、75°、200°、310°）でも、x にずらした F_y と y にずらした F_x が等しい", abs(spr(np.array([hh, 0]), (10, 75, 200, 310))[1] - spr(np.array([0, hh]), (10, 75, 200, 310))[0]) < 1e-4 * hh)
F1 = lambda deg: sp.Matrix([-k8 * (sp.cos(sp.rad(deg)) * X + sp.sin(sp.rad(deg)) * Y) * sp.cos(sp.rad(deg)), -k8 * (sp.cos(sp.rad(deg)) * X + sp.sin(sp.rad(deg)) * Y) * sp.sin(sp.rad(deg))])  # noqa: E731
F3 = sp.simplify(F1(0) + F1(120) + F1(240))
check("標準8(3) 3本の合力 −(3/2)k r、U = (3/4)k(x² + y²)", sp.simplify(F3 + sp.Rational(3, 2) * k8 * sp.Matrix([X, Y])) == sp.zeros(2, 1) and sp.simplify(-sp.diff(sp.Rational(3, 4) * k8 * (X**2 + Y**2), X) - F3[0]) == 0)
check("標準8(3) 途中の項 (x ∓ √3y)/4、(∓√3x + 3y)/4", sp.simplify(F1(120)[0] + k8 * (X - sp.sqrt(3) * Y) / 4) == 0 and sp.simplify(F1(240)[0] + k8 * (X + sp.sqrt(3) * Y) / 4) == 0 and sp.simplify(F1(120)[1] + k8 * (-sp.sqrt(3) * X + 3 * Y) / 4) == 0 and sp.simplify(F1(240)[1] + k8 * (sp.sqrt(3) * X + 3 * Y) / 4) == 0)
check("標準8(3) ω = 10 rad/s、周期 0.63 s（6.28/10）", close(math.sqrt(3 * 40 / (2 * 0.6)), 10) and shown(2 * math.pi / 10, "0.63") and shown(0.628, "0.63"))
p0 = 1e-4 * np.array([math.cos(1.0), math.sin(1.0)])
mv = solve_ivp(lambda s_, y: [y[2], y[3], *(spr(np.array(y[:2]), (0, 120, 240), 40.0) / 0.6)], (0, 2 * math.pi / 10), [*p0, 0, 0], rtol=1e-10, atol=1e-16)
crossmax = max(abs(mv.y[0] * p0[1] - mv.y[1] * p0[0])) / (1e-4) ** 2
check("標準8(3) 本当のばねで追っても、小さなずれならまっすぐ往復し、0.628 s で元に戻る", crossmax < 1e-3 and np.linalg.norm(mv.y[:2, -1] - p0) < 1e-3 * 1e-4)
F2 = (F1(0) + F1(60)).subs({X: 1, Y: 0})
check("標準8(4) 2本の力 −kδ(5/4, √3/4)、60° のばねの分 −(kδ/2)(1/2, √3/2)", sp.simplify(F2 + k8 * sp.Matrix([sp.Rational(5, 4), sp.sqrt(3) / 4])) == sp.zeros(2, 1) and sp.simplify(F1(60).subs({X: 1, Y: 0}) + k8 / 2 * sp.Matrix([sp.Rational(1, 2), sp.sqrt(3) / 2])) == sp.zeros(2, 1))
check("標準8(4) √3/5 ≈ 0.346、tan 19° = 0.344、角は約 19°（本当のばねでも）", shown(3**0.5 / 5, "0.346") and shown(math.tan(math.radians(19)), "0.344") and shown(math.degrees(math.atan(3**0.5 / 5)), "19") and shown(math.degrees(math.atan2(-spr(np.array([hh, 0]), (0, 60))[1], -spr(np.array([hh, 0]), (0, 60))[0])), "19"))
check("標準8 確かめ U = (5/8)kδ²、−dU/dδ = −(5/4)kδ", sp.Rational(1, 2) + sp.Rational(1, 8) == sp.Rational(5, 8) and 2 * sp.Rational(5, 8) == sp.Rational(5, 4))
check("標準8 確かめ ばねに直交するずれでは、力は1次で 0", np.linalg.norm(spr(np.array([0, hh]), (0,))) < 1e-4 * hh)
check("標準8 誤り1 −3kr なら ω = √200 ≈ 14 rad/s", close(3 * 40 / 0.6, 200) and shown(math.sqrt(200), "14"))
check("標準8 誤り3 合力の大きさ √28/4 ≈ 1.32（3/2 ではない）", shown(math.hypot(1.25, 3**0.5 / 4), "1.32") and close(math.hypot(1.25, 3**0.5 / 4), 28**0.5 / 4))
F2g = F1(0) + F1(60)
for deg, co in ((30, sp.Rational(3, 2)), (120, sp.Rational(1, 2))):
    e_ = sp.Matrix([sp.cos(sp.rad(deg)), sp.sin(sp.rad(deg))])
    check(f"標準8 もう一歩 {deg}° の向きのずれは −{co}k 倍でまっすぐ戻る", sp.simplify(F2g.subs({X: e_[0], Y: e_[1]}, simultaneous=True) + co * k8 * e_) == sp.zeros(2, 1))
ang = [q for q in range(0, 180) if abs((lambda F, e: F[0] * e[1] - F[1] * e[0])([float(w_) for w_ in F2g.subs({k8: 1, X: math.cos(math.radians(q)), Y: math.sin(math.radians(q))})], (math.cos(math.radians(q)), math.sin(math.radians(q))))) < 1e-9]
check("標準8 もう一歩 まっすぐ戻る向きは、1° 刻みで調べて 30° と 120° だけ", ang == [30, 120])

# ── 標準9　拡大すると何倍になるか ─────────────────────────
x, y, zz = sp.symbols("x y z", positive=True)
lam, C9, al9, m9_, g9, n9 = sp.symbols("lambda C alpha m g n", positive=True)
rad = sp.sqrt(x**2 + y**2 + zz**2)
Us = {"ア": (k8 * rad**2 / 2, 2), "イ": (m9_ * g9 * zz, 1), "ウ": (C9 * rad, 1), "エ": (-al9 / rad, -1)}
for nm, (U9, nn) in Us.items():
    scaled = U9.subs({x: lam * x, y: lam * y, zz: lam * zz}, simultaneous=True)
    rF = -sum(q * U9.diff(q) for q in (x, y, zz))
    check(f"標準9(1) {nm}：U(λr) = λ^{nn} U(r)、r·F = −{nn}·U", sp.simplify(scaled - lam**nn * U9) == 0 and sp.simplify(rF + nn * U9) == 0)
check("標準9(1) 力の式 −kr、−Cr/r、−αr/r³（x 成分）", sp.simplify(-Us["ア"][0].diff(x) + k8 * x) == 0 and sp.simplify(-Us["ウ"][0].diff(x) + C9 * x / rad) == 0 and sp.simplify(-Us["エ"][0].diff(x) + al9 * x / rad**3) == 0)
for nm, dU, U_, nn, sc in (("ア", lambda q: 3 * q, lambda q: 1.5 * q * q, 2, (4, 1)), ("ウ", lambda q: 3.0, lambda q: 3 * q, 1, (2, 2)), ("エ", lambda q: 3 / q**2, lambda q: -3 / q, -1, (0.5, 8))):
    vel = lambda q, dU=dU: math.sqrt(q * dU(q) / 0.5)  # 質量 0.5 の円運動 m v²/r = dU/dr
    per = lambda q, vel=vel: 2 * math.pi * q / vel(q)
    K_ = 0.25 * vel(2.0) ** 2
    check(f"標準9(2)(3) {nm}：円運動で K = (n/2)U、E/K = 1 + 2/n、半径4倍で速さ {sc[0]} 倍・周期 {sc[1]} 倍", close(K_, nn / 2 * U_(2.0)) and close((K_ + U_(2.0)) / K_, 1 + 2 / nn) and close(vel(8.0) / vel(2.0), sc[0]) and close(per(8.0) / per(2.0), sc[1]))
    o = solve_ivp(lambda s_, w, dU=dU: [w[2], w[3], -dU(math.hypot(w[0], w[1])) * w[0] / math.hypot(w[0], w[1]) / 0.5, -dU(math.hypot(w[0], w[1])) * w[1] / math.hypot(w[0], w[1]) / 0.5], (0, per(8.0)), [8.0, 0, 0, vel(8.0)], rtol=1e-10, atol=1e-12)
    check(f"標準9(3) {nm}：運動方程式を追うと、その周期でちょうど1周する", np.allclose(o.y[:2, -1], [8, 0], atol=1e-5) and max(abs(np.hypot(o.y[0], o.y[1]) - 8)) < 1e-6)
check("標準9(2) E は K の 2倍、3倍、−1倍", [1 + sp.Rational(2, q) for q in (2, 1, -1)] == [2, 3, -1])
check("標準9(3) 周期 4/2^n = 2^(2−n)、λ^(1−n/2) は n = 2 のときだけ 1", [2 ** (2 - q) for q in (2, 1, -1)] == [1, 2, 8] and sp.solve(1 - n9 / 2, n9) == [2])
check("標準9 確かめ エ：m v²/r = α/r² から K = α/(2r) = −U/2", sp.simplify(sp.Rational(1, 2) * m9_ * (al9 / (m9_ * q_)) - al9 / (2 * q_)) == 0)
check("標準9 確かめ n → 0 で K = (n/2)U → 0", sp.limit(n9 / 2, n9, 0) == 0)
U0 = sp.symbols("U0", positive=True)
check("標準9 誤り1 アに定数 U0 を足すと λ² 倍にならない", sp.simplify((k8 * lam**2 * rad**2 / 2 + U0) - lam**2 * (k8 * rad**2 / 2 + U0)) != 0)
check("標準9 もう一歩 8² = 4³（周期の2乗 ∝ 半径の3乗）", 8**2 == 4**3)

print("ALL OK" if ok_all else "SOME NG")
