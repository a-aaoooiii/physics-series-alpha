#!/usr/bin/env python3
"""問題集 第33巻「熱力学Ⅱ」発展1〜5・総合1 の検算（丙）。
答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（自由エネルギーの最小の探索、少しずつ動かす計算、微分方程式、等面積則、3次方程式の根）で。
使い方: python3 -B ja/problems/p33/checks/check_p33_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

ok_all = True
pi, ln, sqrt, exp = math.pi, math.log, math.sqrt, math.exp
R = 8.314


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(u, v, rel=1e-6, abs_=0.0):
    return abs(u - v) <= max(abs_, rel * abs(v))


def rnd(x, s):
    """丸める前の値 x を四捨五入すると、本文に書いた値 s（"2.5e-5" のような文字列。書いた桁まで）に一致するか。"""
    m, _, e = s.lower().partition("e")
    e = int(e) if e else 0
    nd = len(m.split(".")[1]) if "." in m else 0
    return abs(math.floor(abs(x) / 10.0**e * 10**nd + 0.5 + 1e-9) / 10**nd - abs(float(m))) < 1e-9 and (x < 0) == (float(m) < 0)


def zero(x):
    return sp.simplify(x) == 0


# ═════════ 発展1　小さな水滴の行く末 ═════════
sg, vl, T1, Pinf = 0.073, 1.8e-5, 293.0, 2.34e3
RT1 = R * T1
r_, rp, s_, vL, dV_ = sp.symbols("r r_p sigma v_L delta_V", positive=True)
Vsym = sp.symbols("V", positive=True)
Asym = (36 * sp.pi) ** sp.Rational(1, 3) * Vsym ** sp.Rational(2, 3)
sph = sp.Rational(4, 3) * sp.pi * r_**3
check("発展1 (1) dA/dV = 2/r", zero(sp.powdenest(sp.diff(Asym, Vsym).subs(Vsym, sph), force=True) - 2 / r_))
check("発展1 (3) d²A/dV² = −1/(2πr⁴)", zero(sp.powdenest(sp.diff(Asym, Vsym, 2).subs(Vsym, sph), force=True) + 1 / (2 * sp.pi * r_**4)))

# (1) 少し縮む水（κ = 4.6e-10 /Pa）で、体積と物質量を別々に動かし、F の停留点を数値でさがす
kap = 4.6e-10
fw = lambda v: (vl / kap) * ((v / vl) * ln(v / vl) - (v / vl) + 1) - Pinf * (v - vl)  # f(v)：P = Pinf − ln(v/vl)/κ
Pw = lambda v: Pinf - ln(v / vl) / kap
muw = lambda v: fw(v) + Pw(v) * v
r0 = 1.0e-8
Pin0 = None


def eq_drop(r):
    """力と物質の条件を連立して解く（条件そのもの）。返り値：水蒸気の圧力、中の圧力"""
    g = lambda P: muw(vl * exp(-kap * (P + 2 * sg / r - Pinf))) - (muw(vl) + RT1 * ln(P / Pinf))
    P = brentq(g, Pinf, 2 * Pinf)
    return P, P + 2 * sg / r


Peq, Pin0 = eq_drop(r0)
v0 = vl * exp(-kap * (Pin0 - Pinf))
Vd0 = 4 / 3 * pi * r0**3
nd0 = Vd0 / v0
Vtot = 1.0e-21
ng0 = Peq * (Vtot - Vd0) / RT1


def Ftot(Vd, nd):
    """容器の体積と全体の物質量を一定にした F（基準：平らな面での μ を共通に）"""
    ng = ng0 + nd0 - nd
    Pg = ng * RT1 / (Vtot - Vd)
    f_g = muw(vl) + RT1 * ln(Pg / Pinf) - RT1
    return nd * fw(Vd / nd) + ng * f_g + sg * float((36 * pi) ** (1 / 3) * Vd ** (2 / 3))


hV, hn = 1e-4 * Vd0, 1e-4 * nd0
gV = (Ftot(Vd0 + hV, nd0) - Ftot(Vd0 - hV, nd0)) / (2 * hV)
gn = (Ftot(Vd0, nd0 + hn) - Ftot(Vd0, nd0 - hn)) / (2 * hn)
check("発展1 (1) 体積と物質量を別々に動かしても、F の1次の変化は0（条件の2つの式が正しい。縮む水で数値）",
      abs(gV) < 1e-4 * 2 * sg / r0 and abs(gn) < 1e-4 * RT1)
el = 2 * sg * vl / RT1
check("発展1 (2) ℓ = 1.08e-9 m、2σ/r = 1.5e7 Pa（10 nm）、ℓ/r = 0.108", rnd(el, "1.08e-9") and rnd(2 * sg / 1e-8, "1.5e7") and rnd(el / 1e-8, "0.108") and near(2 * sg, 0.146, 1e-12))
check("発展1 (2) 10 nm で 1.11 倍、1.0 μm で 1.001 倍（ℓ/r = 1.08e-3）。2次までの近似 1 + 0.108 + 0.108²/2 でも 1.11", rnd(1 + 0.108 + 0.108**2 / 2, "1.11") and rnd(exp(el / 1e-8), "1.11") and rnd(exp(el / 1e-6), "1.001") and rnd(el / 1e-6, "1.08e-3"))
full = brentq(lambda P: RT1 * ln(P / Pinf) - vl * (2 * sg / 1e-8 + P - Pinf), Pinf, 2 * Pinf)
check("発展1 (2) 小さな項を落とさずに解いても 1.11 倍。P − P∞ = 2.7e2 Pa、比は 1e-4 より小さい",
      rnd(full / Pinf, "1.11") and near(full / Pinf, exp(el / 1e-8), 1e-4) and rnd(full - Pinf, "2.7e2") and (full - Pinf) / (2 * sg / 1e-8) < 1e-4)
Gp = 4 * sp.pi * s_ * (rp**2 - 2 * rp**3 / (3 * r_))
check("発展1 (3)（ア）−n·(2σv/r) + σA = 4πσ(r'² − 2r'³/(3r))", zero(-(4 * sp.pi * rp**3 / (3 * vL)) * (2 * s_ * vL / r_) + s_ * 4 * sp.pi * rp**2 - Gp))
check("発展1 (3)（ア）1回微分 8πσr'(1 − r'/r)、2回微分は r' = r で −8πσ、ずれで −4πσ(δr)²",
      zero(sp.diff(Gp, rp) - 8 * sp.pi * s_ * rp * (1 - rp / r_)) and zero(sp.diff(Gp, rp, 2) - 8 * sp.pi * s_ * (1 - 2 * rp / r_)) and zero(sp.diff(Gp, rp, 2).subs(rp, r_) + 8 * sp.pi * s_))
P10 = Pinf * exp(el / 1e-8)
dG = lambda q: -(4 * pi * q**3 / (3 * vl)) * (RT1 * ln(P10 / Pinf)) + 4 * pi * q**2 * sg
m = minimize_scalar(lambda q: -dG(q), bounds=(2e-9, 1.4e-8), method="bounded", options={"xatol": 1e-15})
check("発展1 (3)（ア）G の最大は r = 10 nm（数値）。両側で下がる", near(m.x, 1e-8, 1e-4) and dG(9.9e-9) < dG(1e-8) > dG(1.01e-8))
area = lambda V: (36 * pi) ** (1 / 3) * V ** (2 / 3)
dv = 1e-2 * Vd0
check("発展1 (3)（イ）δV を移すと F は σ(δV)²/(2πr⁴) 減る（数値）", near(sg * (area(Vd0 + dv) + area(Vd0 - dv) - 2 * area(Vd0)), -sg * dv**2 / (2 * pi * r0**4), 1e-3))


def grow(ratio, r=1e-8, d=1e-4):
    """1つの水滴に δn の水蒸気がついたときの、水蒸気の圧力と、つり合う圧力の減る割合"""
    nl = 1.0
    ng = nl / ratio
    dn = d * nl
    return dn / ng, 1 - exp(el / (r * (1 + dn / nl) ** (1 / 3)) - el / r)


g1 = grow(1.0)
check("発展1 (3) 残った1つ：水蒸気の圧力の減り δn/n_気 は、つり合う圧力の減り (ℓ/r)δn/(3n_液) より大きい（n_液 = n_気 でも）", g1[0] > g1[1] and near(g1[1], el / 1e-8 * 1e-4 / 3, 1e-3))
check("発展1 (3) 半径 1 nm なら約 2.9 倍、0.10 μm なら ℓ/r = 0.0108 で 1.011 倍（1.1%）", rnd(exp(el / 1e-9), "2.9") and rnd(el / 1e-7, "0.0108") and rnd(exp(el / 1e-7), "1.011"))
check("発展1 確かめ（数値）：10 nm の中の圧力 1.5e7 Pa で水は 0.7% 縮む、1つになると面積は 2^(−1/3) = 0.79 倍", rnd(100 * 4.6e-10 * Pin0, "0.7") and rnd(area(2 * Vd0) / (2 * area(Vd0)), "0.79"))
check("発展1 誤り1：3σ/r なら 1.18 倍、G の最大は 2r/3", rnd(exp(1.5 * el / 1e-8), "1.18") and sp.solve(sp.diff(-(4 * sp.pi * rp**3 / (3 * vL)) * (3 * s_ * vL / r_) + 4 * sp.pi * s_ * rp**2, rp), rp)[-1] == 2 * r_ / 3)
check("発展1 誤り2：r = 5 nm なら 1.24 倍、2σ/r = 2.9e7 Pa", rnd(exp(el / 5e-9), "1.24") and rnd(2 * sg / 5e-9, "2.9e7"))


def Fpp(ratio, r=1e-8):
    """閉じた容器の1つの水滴：つり合いの点での F の2階の差分（水／水蒸気の物質量の比 ratio）"""
    nl = 4 / 3 * pi * r**3 / vl
    ng = nl / ratio
    Vt = ng * RT1 / (Pinf * exp(el / r)) + 4 / 3 * pi * r**3

    def f(q):
        n = 4 / 3 * pi * q**3 / vl
        g = nl + ng - n
        return g * RT1 * (ln(g * RT1 / (Vt - n * vl) / Pinf) - 1) - n * vl * Pinf + 4 * pi * q**2 * sg

    h = 1e-3 * r
    return f(r + h) + f(r - h) - 2 * f(r)


check("発展1 もう一歩：安定に残る条件は 比 > ℓ/(3r) = 0.036（10 nm）。0.05 では F の谷、0.025 では山", rnd(el / 3e-8, "0.036") and Fpp(0.05) > 0 and Fpp(1.0) > 0 and Fpp(0.025) < 0)

# ═════════ 発展2　霧が出る蒸気 ═════════
Lb, cg, cl, Tb = 4.07e4, 34.0, 75.0, 373.0
T, P = sp.symbols("T P", positive=True)
cP, cL, L0, T0s, Rs = sp.symbols("c_P c_L L_0 T_0 R", positive=True)
Ls = L0 + (cP - cL) * (T - T0s)
sgas = cL * sp.log(T / T0s) + Ls / T
check("発展2 (1)(2) L(T) = L0 + (c_P − c_液)(T − T0) なら、s_気 = s_液 + L/T の微分が (c_P − L/T)/T（2つの道が一致）", zero(sp.diff(sgas, T) - (cP - Ls / T) / T))
Lf = lambda t: Lb + (cg - cl) * (t - Tb)
sol = solve_ivp(lambda t, y: [Lf(t) / (R * t**2)], (Tb, 353), [0.0], rtol=1e-11, atol=1e-13, dense_output=True)
s_g = lambda t: cg * ln(t / Tb) - R * sol.sol(t)[0]
s_l = lambda t: cl * ln(t / Tb) - Lb / Tb
c1, c2 = cg - Lb / Tb, 210 - 3.2e4 / 372
check("発展2 (2) 水：L/T = 109.1、c* = −75。重い分子：86.0、+124", rnd(Lb / Tb, "109.1") and rnd(c1, "-75") and rnd(3.2e4 / 372, "86.0") and rnd(c2, "124"))


def expand(cp, L, T0, dlnP):
    """断熱で可逆に ln P を dlnP 変える。返り値：温度の変化、P と P*(T) の比の対数"""
    T2 = T0 * exp(R / cp * dlnP)
    return T2 - T0, dlnP - quad(lambda t: L / (R * t**2), T0, T2)[0]


check("発展2 (2) 1% ふくらませると、水は P > P*（霧）、重い分子は P < P*（乾く）。1% 押すと逆", expand(34, Lb, 373, -0.01)[1] > 0 > expand(34, Lb, 373, 0.01)[1] and expand(210, 3.2e4, 372, -0.01)[1] < 0 < expand(210, 3.2e4, 372, 0.01)[1])
check("発展2 (1) L(353) = 4.15e4（4.152e4）J/mol、dL/dT = −41", rnd(Lf(353), "4.15e4") and rnd(Lf(353), "4.152e4") and cg - cl == -41)
x_g = (0 - s_l(353)) / (s_g(353) - s_l(353))
check("発展2 (3) 気体と液体のエントロピーをじかにたどると、気体の割合 0.963、水滴 3.7%", rnd(x_g, "0.963") and rnd(100 * (1 - x_g), "3.7"))
xf = 353 / 4.152e4 * (109.1 + 75 * 0.0551)
check("発展2 (3) 解説の数の計算：かっこの中 113.25、x = 0.963、水滴 3.7%、ln(373/353) = 0.0551", rnd(4.07e4 / 373, "109.12") and rnd(109.12 + 75 * 0.0551, "113.25") and rnd(353 * 113.25 / 4.152e4, "0.963") and rnd(100 * (1 - 353 * 113.25 / 4.152e4), "3.7") and rnd(xf, "0.963") and rnd(ln(373 / 353), "0.0551"))
g373 = Lb / (R * 373**2)
check("発展2 (3) 1 K で P* は 3.5%（0.0352）上がり、断熱なら 3.2 K 上がる。余分な 2.2 K × 34 = 75 J", rnd(g373, "0.035") and rnd(g373, "0.0352") and rnd(R * 373 / cg * g373, "3.2") and rnd(cg * (R * 373 / cg * g373 - 1), "75") and near(cg * (1 - R * 373 / cg * g373), c1, 1e-9))
check("発展2 (3) 34 − 8.3 ≈ 26", rnd(cg - R, "26"))
check("発展2 確かめ（極限）：T → T0 で x → 1", near((0 - s_l(372.999)) / (s_g(372.999) - s_l(372.999)), 1, 1e-5))
check("発展2 確かめ（数値）：75×20/4.07e4 = 0.037", rnd(75 * 20 / Lb, "0.037"))
check("発展2 誤り1：L 一定なら水滴 1.8%、L は 20 K で 2% 増える", rnd(100 * (1 - 353 / Lb * (Lb / Tb + cl * ln(373 / 353))), "1.8") and rnd(100 * (Lf(353) / Lb - 1), "2"))
check("発展2 誤り2：h が一定なら x = 1.016", rnd((Lb + cl * 20) / Lf(353), "1.016"))
dT_, _ = expand(210, 3.2e4, 372, -0.01)
check("発展2 誤り3：1% 下げると 0.15 K 下がり、P* は 0.4% 下がる", rnd(-dT_, "0.15") and rnd(100 * 3.2e4 / (R * 372**2) * -dT_, "0.4"))
sgH = lambda t: 270 * ln(t / 372) + (3.2e4 - 60 * (t - 372)) / t
sgW = lambda t: 75 * ln(t / 373) + Lf(t) / t
tt = np.linspace(310, 420, 111)
check("発展2 図1：310〜420 K で、水の右の縁は下ほど右、重い分子は下ほど左", np.all(np.diff([sgW(t) for t in tt]) < 0) and np.all(np.diff([sgH(t) for t in tt]) > 0))

# ═════════ 発展3　液体よりエントロピーの大きい固体 ═════════
s0, T0, Dv = 5.76, 0.32, 1.3e-6
Pst = lambda t: quad(lambda y: s0 * (y / T0 - 1) / Dv, T0, t)[0]
K3 = s0 / (2 * T0 * Dv)
check("発展3 (1) 傾きの積分 = 係数 6.92e6 × (T − T0)²", rnd(K3, "6.92e6") and all(near(Pst(t), K3 * (t - T0) ** 2, 1e-9) for t in (0.05, 0.2, 0.45)))
check("発展3 (1) 0 K では 7.1e5 Pa 高い（図の目盛り 7.09）", rnd(Pst(0), "7.1e5") and rnd(Pst(0) / 1e5, "7.09"))
gdiff = lambda t, p: (-quad(lambda y: s0 * y / T0, T0, t)[0] + s0 * (t - T0)) + Dv * p  # μ_液 − μ_固（最低点で0）
check("発展3 (1) 圧力の高い側では μ_固 < μ_液（化学ポテンシャルを積分して）", all(gdiff(t, Pst(t) + 1e4) > 0 > gdiff(t, Pst(t) - 1e4) for t in (0.02, 0.1, 0.3, 0.45)))
lo, hi = brentq(lambda t: gdiff(t, 2.0e5), 0, T0), brentq(lambda t: gdiff(t, 2.0e5), T0, 1)
check("発展3 (2) 0.15 K と 0.49 K（(T−T0)² = 0.0289、平方根 0.170）", rnd(lo, "0.15") and rnd(hi, "0.49") and rnd((lo - T0) ** 2, "0.0289") and rnd(T0 - lo, "0.170"))
check("発展3 (2) 0.050 K では P* − Pmin = 5.0e5 > 2.0e5（液体）", rnd(Pst(0.05), "5.0e5") and gdiff(0.05, 2e5) < 0)
q1, q2 = lo * s0 * (1 - lo / T0), hi * s0 * (hi / T0 - 1)
check("発展3 (2) 入る熱 0.46 J と 1.5 J（0.531）", rnd(q1, "0.46") and rnd(q2, "1.5") and rnd(1 - 0.15 / 0.32, "0.531") and rnd(0.49 / 0.32 - 1, "0.531"))
so = solve_ivp(lambda y, w: [((1 - w[0]) * s0 / T0) / (s0 * y / T0 - s0)], (0.20, 0.05), [0.0], rtol=1e-11)
xs = so.y[0, -1]
check("発展3 (3) dS = 0 を少しずつたどって、固体の割合 0.56", rnd(xs, "0.56") and near(xs, 0.15 / 0.27, 1e-6))
check("発展3 (3) 圧力は 4.05e5 Pa 上がる", rnd(Pst(0.05) - Pst(0.20), "4.05e5"))
check("発展3 (3) 0 K で割合 0.63（63%）、はじめのエントロピー 3.6 J/K", rnd(0.20 / T0, "0.63") and near(s0 * 0.20 / T0, 3.6, 1e-9))
check("発展3 確かめ（数値）：傾き −2.35e6 Pa/K、TΔv·傾き = −0.46", rnd(2 * 6.92e6 * (0.15 - 0.32), "-2.35e6") and rnd(0.15 * 1.3e-6 * -2.35e6, "-0.46"))
xe = (0.20 - 0.05) / T0
check("発展3 誤り2：(1 − x) を忘れると 0.47、終わりのエントロピー 3.2 J/K", rnd(xe, "0.47") and rnd((1 - xe) * s0 * 0.05 / T0 + xe * s0, "3.2"))
check("発展3 誤り3：低い側を固体とすると、0.15 K で「融ける」熱は負", lo * (s0 * lo / T0 - s0) < 0)

# ═════════ 発展4　沸きかけの水の音 ═════════
L4, T4, v4, D4, c4, M4 = 4.07e4, 373.0, 1.9e-5, 3.0e-2, 75.0, 0.018
sl4 = L4 / (T4 * D4)
k4 = c4 / (T4 * v4 * sl4**2)
cs = 1 / sqrt(M4 / v4 * k4)
V, a, b, c = sp.symbols("V a b c", positive=True)
Pf = Rs * T / (V - b) - a / V**2
dPT, dPV = sp.diff(Pf, T), sp.diff(Pf, V)
check("発展4 (1) (∂P/∂V)_S = (∂P/∂V)_T − (T/C_V)(∂P/∂T)_V²（ファン・デル・ワールス気体の断熱線 T(V−b)^(R/c) 一定から）",
      zero(sp.diff(Pf.subs(T, sp.Symbol("k", positive=True) * (V - b) ** (-Rs / c)), V).subs(sp.Symbol("k", positive=True), T * (V - b) ** (Rs / c)) - (dPV - T / c * dPT**2)))


def two(t, s, n_l=1.0):
    """1 mol の水と水蒸気（水は縮まない）。エントロピー s から、気体の割合と体積"""
    ps = 1.013e5 * exp(-(L4 / R) * (1 / t - 1 / T4) * (R * T4 / 1.013e5) / D4)  # 傾きが L/(TΔv) になるように
    vg = v4 + D4 * (t / T4) / (ps / 1.013e5)
    y = (s - c4 * ln(t / T4)) / (L4 / t)
    return ps, v4 + y * (vg - v4), y


for phi in (1e-2, 1e-3, 1e-4):
    y0 = phi * v4 / D4
    s = y0 * L4 / T4
    h = min(5e-6, 1e-3 * phi)
    pa, va, _ = two(T4 + h, s)
    pb, vb, _ = two(T4 - h, s)
    kn = -(va - vb) / (pa - pb) / two(T4, s)[1]
    check(f"発展4 (1)(2) エントロピーを一定にした数値計算（泡 {100 * phi:g}%）の κ_S が 8.0e-4 と {2 if phi > 5e-3 else 0.3}% 以内", near(kn, k4, 0.02 if phi > 5e-3 else 0.003))
check("発展4 (2) 音の速さ 1.1 m/s（式の値と、1/√(ρκ) が一致）。0.773、√504 = 22.4", rnd(cs, "1.1") and near(cs, v4 * L4 / (D4 * sqrt(M4 * c4 * T4)), 1e-12) and rnd(v4 * L4, "0.773") and rnd(M4 * c4 * T4, "504") and rnd(sqrt(M4 * c4 * T4), "22.4"))
check("発展4 (3) 傾き 3.64e3 Pa/K、κ_S = 8.0e-4 /Pa、1.6e6 倍", rnd(sl4, "3.64e3") and rnd(k4, "8.0e-4") and rnd(k4 / 5.0e-10, "1.6e6"))
dT4 = 1 / sl4
n4 = 1 / v4
q4 = n4 * c4 * dT4
m4 = q4 / L4
check("発展4 (3) 1 m³・1 Pa：2.7e-4 K、5.3e4 mol、3.9e6 J/K、1.1e3 J、0.027 mol、8.0e-4 m³", rnd(dT4, "2.7e-4") and rnd(n4, "5.3e4") and rnd(n4 * c4, "3.9e6") and rnd(q4, "1.1e3") and rnd(m4, "0.027") and rnd(m4 * D4, "8.0e-4"))
check("発展4 (3) 水に戻ると体積は約1600分の1", rnd(D4 / v4 / 100, "16"))
check("発展4 (3) 使えるのは約 12 Pa まで（切り捨て）、1気圧の約1万分の1", math.floor(0.010 / k4) == 12 and near(0.010 / k4 / 1.013e5, 1e-4, 0.3))
check("発展4 確かめ（数値）：ρ = 947、ρκ = 0.758、速さの比 1300、2乗 1.7e6", rnd(M4 / v4, "947") and rnd(M4 / v4 * k4, "0.758") and rnd(1.5e3 / cs / 100, "13") and rnd((1.5e3 / cs) ** 2, "1.7e6"))
kw = 0.010 / 1.013e5
check("発展4 誤り1：泡を縮むだけの気体とみなすと 1e-7 /Pa、約 100 m/s", rnd(kw, "1e-7") and rnd(1 / sqrt(M4 / v4 * kw) / 100, "1"))
check("発展4 誤り3：v_液 を Δv に替えると 1.8e3 m/s（1.5e3 より速い）", rnd(D4 * L4 / (D4 * sqrt(M4 * c4 * T4)), "1.8e3"))

# ═════════ 発展5　封じた管 ═════════
vdw = lambda w, t: 8 * t / (3 * w - 1) - 3 / w**2


def coex(t):
    """等面積則を数値で解く（臨界点の値で割った量）。返り値：P*, v_液, v_気"""
    d = lambda w: -24 * t / (3 * w - 1) ** 2 + 6 / w**3
    w1, w2 = brentq(d, 0.4, 1 - 1e-9), brentq(d, 1 + 1e-9, 30)
    pmin, pmax = max(vdw(w1, t), 1e-12), vdw(w2, t)

    def ends(p):
        rt = np.roots([3 * p, -(p + 8 * t), 9, -3])
        rt = np.sort(rt[np.abs(rt.imag) < 1e-7].real)
        return rt[0], rt[-1]

    def g(p):
        l, q = ends(p)
        F = lambda w: 8 * t / 3 * ln(3 * w - 1) + 3 / w
        return F(q) - F(l) - p * (q - l)

    e = 1e-9 * (pmax - pmin)
    p = brentq(g, pmin + e, pmax - e, xtol=1e-15)
    return (p, *ends(p))


def frac(eps, t):
    _, l, g = coex(t)
    x = (g - 1 - eps) / (g - l)
    return x * l / (1 + eps)


check("発展5 与えた近似：|τ| = 1e-3 で ω の差の半分が 2√|τ|、P* = 1 + 4τ", near((coex(0.999)[2] - coex(0.999)[1]) / 2, 2 * sqrt(1e-3), 0.02) and near(1 - coex(0.999)[0], 4e-3, 0.01))
check("発展5 (1) 割合 1/2 − ε/(4√|τ|)：等面積則の数値と、|τ| と ε を小さくするほど近づく",
      all(abs(frac(e * sqrt(k), 1 - 0.01 * k) - (0.5 - e / 0.4)) < 0.08 * sqrt(k) for k in (1, 0.1, 0.01) for e in (-0.1, 0.0, 0.1)))
_q, _l, _g = coex(0.99)
check("発展5 (1) 近似しない液体の体積の割合：ε = 0、|τ| = 0.010 で 0.49", rnd((_g - 1) / (_g - _l) * _l, "0.49"))
check("発展5 (1) |τ| = 0.010 で 0.75、0.50、0.25", [round(0.5 - e / (4 * sqrt(0.01)), 6) for e in (-0.1, 0, 0.1)] == [0.75, 0.5, 0.25])
check("発展5 (1) 消えるのは √|τ| = 0.050、|τ| = 0.0025、0.76 K 下", near((0.1 / 2) ** 2, 0.0025, 1e-12) and near(304 * 0.0025, 0.76, 1e-9))
te_l = brentq(lambda t: coex(t)[1] - 0.99, 0.98, 1 - 1e-6)
te_g = brentq(lambda t: coex(t)[2] - 1.01, 0.98, 1 - 1e-6)
check("発展5 (1) 数値：ε = ∓0.01 の管が1つの相になる |τ| は ε²/4 = 2.5e-5（5% 以内）", near(1 - te_l, 2.5e-5, 0.05) and near(1 - te_g, 2.5e-5, 0.05))
ub = lambda t: -(9 / 8) * (lambda l, g: ((g - 1) / (g - l)) / l + ((1 - l) / (g - l)) / g)(*coex(t)[1:])  # −a⟨1/v⟩ を RT_c で割った値
cv = lambda tau: (ub(1 - tau + tau / 50) - ub(1 - tau - tau / 50)) / (tau / 25)
check("発展5 (2) 熱容量のとび (9/2)R ≈ 37 J/(mol·K)（等面積則の数値を τ → 0 へのばす）", near(2 * cv(1e-3) - cv(2e-3), 4.5, 0.01) and rnd(4.5 * R, "37"))
check("発展5 (2) u = cT − a/v：T(∂P/∂T)_v − P = a/v²", zero(T * dPT - Pf - a / V**2))
Tcs, Pcs, vcs = 8 * a / (27 * Rs * b), a / (27 * b**2), 3 * b
check("発展5 (2) 4a/(v_cT_c) = 9R/2", zero(4 * a / (vcs * Tcs) - sp.Rational(9, 2) * Rs))
check("発展5 (3) 両側の傾き 4P_c/T_c = R/(2b)、T_c での値は P_c", zero(4 * Pcs / Tcs - dPT.subs(V, vcs)) and zero(Pf.subs({V: vcs, T: Tcs}) - Pcs))
check("発展5 (3) 16P_cv_c = 6RT_c、P_cv_c = 3RT_c/8 = a/(9b)", zero(16 * Pcs * vcs - 6 * Rs * Tcs) and zero(Pcs * vcs - sp.Rational(3, 8) * Rs * Tcs) and zero(Pcs * vcs - a / (9 * b)))


def Lred(t):
    p, l, g = coex(t)
    return t * 8 / 3 * ln((3 * g - 1) / (3 * l - 1)) * 3 / 8  # TΔs = RT ln[(v_g−b)/(v_l−b)]（RT_c で割った値）


check("発展5 (3) 蒸発熱 RT ln[(v_気−b)/(v_液−b)] が 6RT_c√|τ| に近づく（|τ| = 1e-4 で 1% 以内）", near(Lred(1 - 1e-4), 6 * 1e-2, 0.01))
L5 = 6 * R * 304 * 0.1
check("発展5 (3) 二酸化炭素の1%下：1.5e3 J/mol。余分の熱は 1.1e2 J/mol で、L の10分の1より小さい", rnd(L5, "1.5e3") and rnd(4.5 * R * 304 * 0.01, "1.1e2") and 4.5 * R * 304 * 0.01 / L5 < 0.1)
check("発展5 (3) 数値：内部エネルギーは T_c でつながる（ub → −9/8）", near(ub(1 - 1e-6), -9 / 8, 1e-4))
_, l1, g1_ = coex(0.99)
_, l2, g2_ = coex(0.995)
check("発展5 (3) 温めると液体はふくらみ、気体は濃くなる。−a/v は、液体で増える分のほうが大きい", l2 > l1 and g2_ < g1_ and (1 / l1 - 1 / l2) > (1 / g2_ - 1 / g1_))
check("発展5 誤り1：ε = −0.10 の管は、T_c の近くで液体だけ（0.998 T_c で v_液 > 0.90）", coex(0.998)[1] > 0.90)
check("発展5 誤り3：4P_c/T_c = 9.7e4 Pa/K（二酸化炭素）", rnd(4 * 7.38e6 / 304, "9.7e4"))

# ═════════ 総合1　窒素を液体にする ═════════
aN, bN, cN, LN, PN0 = 0.137, 3.87e-5, 29.1, 5.57e3, 1.0e5
TcN, PcN = 8 * aN / (27 * R * bN), aN / (27 * bN**2)
cVN = cN - R
Pv = lambda t, v: R * t / (v - bN) - aN / v**2
hv = lambda t, v: cVN * t + R * t * v / (v - bN) - 2 * aN / v


def vgas(t, p):
    rt = np.roots([p, -(p * bN + R * t), aN, -aN * bN])
    return max(rt[np.abs(rt.imag) < 1e-10].real)


check("総合1 (1) 与えた臨界点 126 K・3.4e6 Pa は a、b と合う", rnd(TcN, "126") and rnd(PcN, "3.4e6"))
check("総合1 (1) 300 K の等温線は単調（途中で2つの相に分かれない）", all(-R * 300 / (v - bN) ** 2 + 2 * aN / v**3 < 0 for v in np.geomspace(4e-5, 1e-1, 4000)))
dh = -(cN * 223 + LN)
ds = -(cN * 1.36 + LN / 77)
check("総合1 (2) Δh = −1.21e4（6.49 + 5.57）、Δs = −112（39.6 + 72.3 = 111.9）、下限 2.15e4", rnd(dh, "-1.21e4") and rnd(-dh, "1.206e4") and rnd(cN * 223, "6.49e3") and rnd(ds, "-112") and rnd(cN * 1.36, "39.6") and rnd(LN / 77, "72.3") and rnd(-ds, "111.9") and rnd(dh - 300 * ds, "2.15e4") and rnd(ln(300 / 77), "1.36") and rnd(ln(10), "2.303"))
# 別の道：小さな可逆な冷凍機で、300 K から 77 K まで少しずつ熱をくみ上げる仕事
Wrev = quad(lambda t: cN * (300 / t - 1), 77, 300)[0] + LN * (300 / 77 - 1)
check("総合1 (2) 可逆な冷凍機で少しずつくみ上げる仕事の合計も 2.15e4 J/mol", rnd(Wrev, "2.15e4"))
vap = Rs * T / P + b - a / (Rs * T)
check("総合1 (3) v − T(∂v/∂T)_P = b − 2a/(RT)、T(∂v/∂T)_P = RT/P + a/(RT)", zero(vap - T * sp.diff(vap, T) - (b - 2 * a / (Rs * T))) and zero(T * sp.diff(vap, T) - Rs * T / P - a / (Rs * T)))
jt = 2 * aN / (R * 300) - bN
check("総合1 (3) RT0 = 2494、b − 2a/(RT0) = −7.12e-5 m³/mol", rnd(R * 300, "2494") and rnd(-jt, "-7.12e-5"))
y1 = jt * 1e7 / -dh
check("総合1 (5) 分子 7.1e2、y = 0.059", rnd(jt * 1e7, "7.1e2") and rnd(y1, "0.059"))
jt2 = 2 * aN / (R * 200) - bN
den2 = cN * 123 + LN
y2 = jt2 * 1e7 / den2
check("総合1 (5) 200 K：RT = 1663、1.26e3、9.15e3、y = 0.14、2.3倍、分子 1.8倍、分母 0.76倍", rnd(R * 200, "1663") and rnd(jt2 * 1e7, "1.26e3") and rnd(den2, "9.15e3") and rnd(y2, "0.14") and rnd(y2 / y1, "2.3") and rnd(jt2 / jt, "1.8") and rnd(den2 / -dh, "0.76"))
hsym = c * T + Rs * T * V / (V - b) - 2 * a / V
check("総合1 (6) h = u + Pv（u = cT − a/v）と与えた式が同じ、(∂h/∂v)_T = −bRT/(v−b)² + 2a/v²", zero(c * T - a / V + V * Pf - hsym) and zero(sp.diff(hsym, V) + b * Rs * T / (V - b) ** 2 - 2 * a / V**2))
mm = minimize_scalar(lambda v: hv(300, v), bounds=(5e-5, 1e-3), method="bounded", options={"xatol": 1e-13})
vo, Po = mm.x, Pv(300, mm.x)
yo = (cN * 300 - hv(300, vo)) / -dh
check("総合1 (6) h の最小を数値でさがす：v = 9.5e-5、P1 = 2.9e7 Pa、y = 0.097。平方根 0.594", rnd(vo, "9.5e-5") and rnd(Po, "2.9e7") and rnd(yo, "0.097") and rnd(sqrt(bN * R * 300 / (2 * aN)), "0.594"))
vr = 3.87e-5 / 0.406
check("総合1 (6) 解説の数：v = 9.53e-5、v − b = 5.66e-5、4.41 − 1.51 = 2.9（e7）、2875 − 1705 = 1.17e3", rnd(vr, "9.53e-5") and rnd(9.53e-5 - bN, "5.66e-5") and rnd(2494 / 5.66e-5, "4.41e7") and rnd(0.137 / 9.53e-5**2, "1.51e7") and rnd(0.274 / 9.53e-5, "2875") and rnd(3.87e-5 * 2494 / 5.66e-5, "1705") and rnd(2875 - 1705, "1.17e3") and rnd(1.17e3 / 1.206e4, "0.097"))
yy = lambda p, t=300: (cN * t - hv(t, vgas(t, p))) / (cN * (t - 77) + LN)
check("総合1 (6) y は 2.9e7 Pa まで増え、そのあとで減る（数値）。約290気圧", yy(1e7) < yy(2e7) < yy(2.9e7) > yy(4e7) > yy(6e7) and rnd(Po / 1.013e5 / 10, "29"))
JT = lambda t, p: brentq(lambda q: hv(q, vgas(q, p * 0.999)) - hv(t, vgas(t, p)), t - 5, t + 5) - t
check("総合1 (6) h を一定にして圧力を少し下げる：1.0e7 Pa では冷え、2.9e7 Pa ではほぼ変わらず、4e7 Pa では温まる", JT(300, 1e7) < 0 < JT(300, 4e7) and abs(JT(300, Po)) < 0.02 * abs(JT(300, 1e7)))
Wc = R * 300 * ln(100)
check("総合1 (7) 1.15e4 J/mol、17 mol、1.9e5 J/mol、下限の約9倍", rnd(Wc, "1.15e4") and rnd(1 / y1, "17") and rnd(Wc / y1, "1.9e5") and rnd(1.15e4 / 0.059, "1.9e5") and rnd(Wc / y1 / (dh - 300 * ds), "9"))
check("総合1 (7) エントロピーの増加 約 6e2 J/K", rnd((Wc / y1 - (dh - 300 * ds)) / 300, "6e2") and rnd((1.9 - 0.2) * 1e5 / 300, "6e2"))
yt = yy(1e7)
h3 = cN * 77 - yt * LN
T3 = brentq(lambda t: hv(t, vgas(t, 1e7)) - h3, 100, 300)
check("総合1 (8) 弁の直前の温度：h(T,1e7) = y h_液 + (1−y)h_気 から約 150 K", rnd(T3 / 10, "15"))
s_vdw = lambda t, v: cVN * ln(t) + R * ln(v - bN)
s_hi_in, s_hi_out = s_vdw(300, vgas(300, 1e7)), s_vdw(T3, vgas(T3, 1e7))
s_gas = lambda t: cVN * ln(t) + R * ln(R * t / PN0)
gen_ex = (s_hi_out - s_hi_in) + (1 - yt) * (s_gas(300) - s_gas(77))
gen_v = (1 - yt) * s_gas(77) + yt * (s_gas(77) - LN / 77) - s_hi_out
check("総合1 (7) 弁でも、すれちがう管でも、エントロピーは増える（ファン・デル・ワールスの式で数値）", gen_ex > 0 and gen_v > 0)
hap = cN * T + (b - 2 * a / (Rs * T)) * P
check("総合1 (3) 与えた h の式：(∂h/∂P)_T = b − 2a/(RT)、(∂h/∂T)_P = c_P + 2aP/(RT²)。300 K・1.0e7 Pa で 3.7 J/(mol·K)、1割あまり", zero(sp.diff(hap, P) - (b - 2 * a / (Rs * T))) and zero(sp.diff(hap, T) - cN - 2 * a * P / (Rs * T**2)) and rnd(2 * aN * 1e7 / (R * 300**2), "3.7") and 0.10 < 2 * aN * 1e7 / (R * 300**2) / cN < 0.15)
# すれちがう管：300 K の端から、青が 77 K になるまで熱を少しずつ移し、赤（近似しない式）の温度を追う
difT = []
for fr in (0.0, 0.1, 0.3, 0.5, 0.7, 0.9, 1.0):
    h_red = hv(300, vgas(300, 1e7)) - fr * (1 - yt) * cN * 223
    difT.append(brentq(lambda t: hv(t, vgas(t, 1e7)) - h_red, 100, 300.001) - (300 - 223 * fr))
check("総合1 (3) すれちがう管の温度の差は、300 K の端の0から、冷たい端へ向かって開き続ける（終わりは約 70 K）", abs(difT[0]) < 0.01 and all(p < q for p, q in zip(difT, difT[1:])) and rnd(difT[-1] / 10, "7"))
Pinv = lambda t: PcN * (24 * sqrt(3 * t / TcN) - 12 * t / TcN - 27)
mx = minimize_scalar(lambda t: -Pinv(t), bounds=(100, 800), method="bounded")
check("総合1 (8) (∂T/∂P)_H = 0 の線：頂上 378 K・3.05e7 Pa、300 K で 2.9e7 Pa、低い圧力で 852 K", rnd(mx.x, "378") and rnd(-mx.fun, "3.05e7") and rnd(Pinv(300), "2.9e7") and rnd(2 * aN / (R * bN), "852") and abs(Pinv(2 * aN / (R * bN))) < 1)
for t in (150, 250, 500, 700):
    vm = minimize_scalar(lambda v: hv(t, v), bounds=(4.2e-5, 5e-3), method="bounded", options={"xatol": 1e-13}).x
    if not near(Pv(t, vm), Pinv(t), 1e-3):
        check(f"総合1 (8) 線の式が、{t} K で h の最小の圧力と合う", False)
        break
else:
    check("総合1 (8) 線の式が、150・250・500・700 K で h の最小の圧力と合う（図3の緑の線）", True)
cocurve = lambda t: exp(ln(1e5) + ln(34) * (1 / t - 1 / 77) / (1 / 126 - 1 / 77))
check("総合1 図3：緑の線と共存曲線（図の近似）は約 96.6 K で交わる", near(brentq(lambda t: Pinv(t) - cocurve(t), 95.5, 110), 96.6, 0.003))
check("総合1 確かめ（極限）：入り口が 852 K に近いと、y が最大の圧力は0に近づく", Pinv(845) < 0.05 * Pinv(300))
check("総合1 確かめ（数値）：近似しない式で 1.0e7 Pa は 0.055、近似を 2.9e7 Pa まで使うと 0.17", rnd(yt, "0.055") and rnd(jt * 2.9e7 / -dh, "0.17") and 0 < 1 - yt / y1 < 0.10)
check("総合1 誤り1：W = |Δh| なら大気へ 2.41e4 J で、全体のエントロピーが減る", rnd(-2 * dh, "2.41e4") and -2 * dh / 300 + ds < 0)
check("総合1 誤り1：大気のエントロピーの増加は約 80 J/K", rnd(-2 * dh / 300 / 10, "8") and -2 * dh / 300 < -ds)
check("総合1 誤り2：分子 7.1e2 − 29.1×223 = −5.8e3", rnd(7.1e2 - 29.1 * 223, "-5.8e3"))
check("総合1 誤り3：近似の式では 300 K の (∂h/∂P)_T がいつも負", -jt < 0)

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
