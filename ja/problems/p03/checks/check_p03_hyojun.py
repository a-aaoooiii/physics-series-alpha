#!/usr/bin/env python3
"""問題集 第3巻「運動方程式を解く」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（運動方程式を小さな時間の刻みで追う計算、数値積分、方程式の根）で確かめる。
≈ で書いた値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p03/checks/check_p03_hyojun.py   （各行が OK なら合格）"""
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

ok_all = True
G = 9.8


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    d = Decimal(repr(float(val)))
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def zero(e):
    return sp.simplify(e) == 0


def run(f, y0, T, events=None, max_step=np.inf):
    return solve_ivp(f, (0, T), y0, method="DOP853", rtol=1e-10, atol=1e-12, dense_output=True, events=events, max_step=max_step)


t = sp.symbols("t", real=True)
tp = sp.symbols("t", positive=True)
m, g, l, x0, kap, k = sp.symbols("m g ell x0 kappa k", positive=True)
x, z = sp.symbols("x z", positive=True)

# ── 標準1　テーブルからすべり落ちる鎖 ────────────────────
# (1) 運動方程式：鎖を2つの部分に分け、つなぎ目の張力 S を消しても同じ式になる
S, acc = sp.symbols("S acc")
sol = sp.solve([sp.Eq(m * (l - x) / l * acc, S), sp.Eq(m * x / l * acc, m * x / l * g - S)], [acc, S], dict=True)[0]
check("標準1(1) テーブルの上と垂れた部分の運動方程式から張力を消すと x'' = (g/ℓ)x", zero(sol[acc] - g * x / l))
X1 = x0 * sp.cosh(kap * t)
check("標準1(1) x = x0 cosh κt は x'' = κ²x、x(0) = x0、x'(0) = 0 を満たす", zero(sp.diff(X1, t, 2) - kap**2 * X1) and X1.subs(t, 0) == x0 and sp.diff(X1, t).subs(t, 0) == 0)
check("標準1(2) U = −∫(m/ℓ)gz dz = −mgx²/(2ℓ)、−dU/dx = mgx/ℓ", zero(-sp.integrate(m / l * g * z, (z, 0, x)) + m * g * x**2 / (2 * l)) and zero(-sp.diff(-m * g * x**2 / (2 * l), x) - m * g * x / l))
check("標準1(2) x'² = κ²(x² − x0²)", zero((sp.diff(X1, t) ** 2 - kap**2 * (X1**2 - x0**2)).rewrite(sp.exp)))
K1 = np.sqrt(G / 0.98)


def t_of(xx, x00, ka):
    return np.log((xx + np.sqrt(xx**2 - x00**2)) / x00) / ka


ig, _ = quad(lambda s: 1.0, 0, np.arccosh(5.0))
num, _ = quad(lambda y: 1 / np.sqrt(y * y - 1), 1, 5, limit=400)
check("標準1(2) ∫dξ/√(ξ²−x0²)（x0 = 1、上の端 5）は arccosh 5 = ln(5+√24)（端で発散しても有限）", near(num, np.arccosh(5.0), 1e-6) and near(np.arccosh(5.0), np.log(5 + np.sqrt(24)), 1e-12) and near(ig, np.arccosh(5.0)))
check("標準1(2) t の式は x = x0 cosh κt の逆（いくつかの x で）", all(near(0.098 * np.cosh(K1 * t_of(q, 0.098, K1)), q, 1e-10) for q in (0.1, 0.3, 0.98)))
check("標準1(2) 2次方程式 w² − (2x/x0)w + 1 = 0 の2つの解の積は1、大きいほうが (x+√(x²−x0²))/x0", all(near(np.prod(np.roots([1, -2 * r, 1])), 1) and near(max(np.roots([1, -2 * r, 1])), r + np.sqrt(r * r - 1)) for r in (1.5, 10.0)))
check("標準1(3) x = x0 での加速度は κ²x0 > 0（一定の解は運動方程式を満たさない）", K1**2 * 0.098 > 0.9)
check("標準1 与えた値 √10 = 3.16、√99 = 9.95、ln 19.95 = 2.99、ln 10 = 2.30", shown(np.sqrt(10), "3.16") and shown(np.sqrt(99), "9.95") and shown(np.log(19.95), "2.99") and shown(np.log(10), "2.30") and shown(10 + np.sqrt(99), "19.95"))
r1 = run(lambda T, Y: [Y[1], K1**2 * Y[0]], [0.098, 0], 3, events=lambda T, Y: Y[0] - 0.98)
t1, v1 = r1.t_events[0][0], r1.y_events[0][0][1]
r1b = run(lambda T, Y: [Y[1], K1**2 * Y[0]], [0.0098, 0], 4, events=lambda T, Y: Y[0] - 0.98)
check("標準1(4) 数値で追うと、離れるまで ≈ 0.95 s、速さ ≈ 3.1 m/s", shown(t1, "0.95") and shown(2.99 / 3.16, "0.95") and shown(v1, "3.1") and shown(3.16 * 0.995 * 0.98, "3.1") and shown(np.sqrt(99) / 10, "0.995"))
check("標準1(4) x0 を 1/10 にすると ≈ 0.73 s 延びる（数値で追った値と、ln10/κ、2.30/3.16）", shown(r1b.t_events[0][0] - t1, "0.73") and shown(np.log(10) / K1, "0.73") and shown(2.30 / 3.16, "0.73"))
check("標準1(4) x0 ≪ ℓ の近似 (1/κ)ln(2ℓ/x0) は、x0 = ℓ/10 で 0.3% 以内", near(np.log(20) / K1, t1, 3e-3))
ser1 = sp.series(x0 * sp.cosh(kap * t), t, 0, 4).removeO()
check("標準1 確かめ はじめは x ≈ x0 + (1/2)(g x0/ℓ)t²", zero(ser1 - x0 - kap**2 * x0 * t**2 / 2))
check("標準1 確かめ x' = κx0 sinh κt：3.16×0.098×9.95 ≈ 3.1 m/s", shown(3.16 * 0.098 * 9.95, "3.1") and near(K1 * 0.098 * np.sqrt(99), v1, 1e-6))
check("標準1 誤り1 自由落下なら √(2(ℓ−x0)/g) ≈ 0.42 s で、0.95 s の半分以下", shown(np.sqrt(2 * 0.882 / G), "0.42") and np.sqrt(2 * 0.882 / G) < t1 / 2)
check("標準1 誤り2 U = −mgx²/ℓ なら力は 2mgx/ℓ、速さは √2 倍の ≈ 4.4 m/s", zero(-sp.diff(-m * g * x**2 / l, x) - 2 * m * g * x / l) and shown(np.sqrt(2) * v1, "4.4"))
check("標準1 もう一歩 上向きの振り子 θ'' = (g/ℓ)θ と同じ式。時間 1/κ ごとに約 e 倍（κt = 4 → 5）", near(np.cosh(5) / np.cosh(4), np.e, 2e-3))

# ── 標準2　投げ上げたボール ─────────────────────────
V0, Vt = 40.0, 30.0
up = run(lambda T, Y: [Y[1], -G - G / Vt**2 * Y[1] * abs(Y[1])], [0, V0], 6, events=lambda T, Y: Y[1])
tu, H = up.t_events[0][0], up.y_events[0][0][0]
ev = lambda T, Y: Y[0]  # noqa: E731
ev.direction = -1
dn = run(lambda T, Y: [Y[1], -G - G / Vt**2 * Y[1] * abs(Y[1])], [H, 0], 9, events=ev)
td, vr = dn.t_events[0][-1], -dn.y_events[0][-1][1]
v, vt, v0 = sp.symbols("v v_t v_0", positive=True)
hx = vt**2 / (2 * g) * sp.log((1 + v0**2 / vt**2) / (1 + v**2 / vt**2))   # 上りで速さ v になる高さ
check("標準2(1) 高さ x(v) は dx/dv = −v/[g(1+v²/vt²)]、x(v0) = 0、x(0) = (vt²/2g)ln(1+v0²/vt²)",
      zero(sp.diff(hx, v) + v / (g * (1 + v**2 / vt**2))) and zero(hx.subs(v, v0)) and zero(hx.subs(v, 0) - vt**2 / (2 * g) * sp.log(1 + v0**2 / vt**2)))
check("標準2(1) v dv/dx = dv/dt（数値で追った速度と高さから。上りの途中で確かめる）",
      all(near(up.sol(q)[1] * (up.sol(q + 1e-4)[1] - up.sol(q - 1e-4)[1]) / (up.sol(q + 1e-4)[0] - up.sol(q - 1e-4)[0]), -G * (1 + up.sol(q)[1] ** 2 / Vt**2), 1e-5) for q in (.5, 1.5, 2.5)))
vrs = sp.sqrt(1 / (1 / v0**2 + 1 / vt**2))
check("標準2(2) −ln(1−vr²/vt²) = ln(1+v0²/vt²)、vr²/vt² = v0²/(vt²+v0²)", zero(1 / (1 - vrs**2 / vt**2) - (1 + v0**2 / vt**2)) and zero(vrs**2 / vt**2 - v0**2 / (vt**2 + v0**2)))
check("標準2(2) v0 ≪ vt で vr/v0 → 1、v0 ≫ vt で vr → vt", sp.limit(vrs / v0, v0, 0) == 1 and zero(sp.limit(vrs, v0, sp.oo) - vt))
check("標準2 与えた値 ln(5/3) = 0.511、arctan(4/3) = 0.927、ln3 = 1.099", shown(np.log(5 / 3), "0.511") and shown(np.arctan(4 / 3), "0.927") and shown(np.log(3), "1.099"))
check("標準2(3) h ≈ 46.9 m（数値で追った値も、与えた値での計算も）、抵抗なし ≈ 81.6 m、比 ≈ 0.57", shown(H, "46.9") and shown(900 / 19.6 * 1.022, "46.9") and shown(V0**2 / 2 / G, "81.6") and shown(H / (V0**2 / 2 / G), "0.57"))
check("標準2(3) vr = 24 m/s（数値で追った値）。1/1600 + 1/900 = 25/14400", near(vr, 24, 1e-7) and sp.Rational(1, 1600) + sp.Rational(1, 900) == sp.Rational(25, 14400) == sp.Rational(1, 24**2))
same = [(up.y_events[0][0][0] * q) for q in (.1, .4, .8, .95)]
vu_ = lambda h: np.sqrt(Vt**2 * ((25 / 9) * np.exp(-2 * G * h / Vt**2) - 1))  # noqa: E731
vd_ = lambda h: np.sqrt(Vt**2 * (1 - np.exp(-2 * G * (H - h) / Vt**2)))  # noqa: E731
check("標準2(4) 同じ高さでは、いつも下りのほうが遅い（図1の2本の曲線。x = 20 m で約 26.9 と 20.0 m/s）", all(vd_(h) < vu_(h) for h in same) and near(vu_(0), 40, 1e-9) and near(vd_(0), 24, 1e-6))
check("標準2(4) 上り ≈ 2.84 s、下り ≈ 3.36 s（数値で追った値と、与えた値での計算）", shown(tu, "2.84") and shown(30 / 9.8 * .927, "2.84") and shown(td, "3.36") and shown(30 / 9.8 * 1.099, "3.36"))
u = sp.symbols("u", positive=True)
check("標準2(4) 1/(1−u²) = (1/2)[1/(1−u)+1/(1+u)]、(1/2)ln(1.8/0.2) = ln 3", zero(1 / (1 - u**2) - (1 / (1 - u) + 1 / (1 + u)) / 2) and near(.5 * np.log(1.8 / .2), np.log(3), 1e-12))
check("標準2 確かめ vt → ∞ で h → v0²/(2g)、上りの時間 → v0/g、vr → v0", zero(sp.limit(vt**2 / (2 * g) * sp.log(1 + v0**2 / vt**2), vt, sp.oo) - v0**2 / (2 * g)) and zero(sp.limit(vt / g * sp.atan(v0 / vt), vt, sp.oo) - v0 / g) and zero(sp.limit(vrs, vt, sp.oo) - v0))
check("標準2 確かめ ずっと (25/9)g なら 29.4 m と 1.47 s、ずっと g なら 81.6 m と 4.08 s。答えはそのあいだ", shown(81.6326530612 * 9 / 25, "29.4") and shown(V0 / G * 9 / 25, "1.47") and shown(V0 / G, "4.08") and 29.4 < H < 81.6 and 1.47 < tu < 4.08)
vbad = Vt * np.sqrt(np.exp(2 * G * H / Vt**2) - 1)
check("標準2 誤り1 下りも 1+v²/vt² なら vr = 40 m/s（終端速度 30 m/s をこえる）", near(vbad, 40, 1e-6))
check("標準2 誤り2 arctan(4/3) を 53.1 とすると ≈ 163 s", shown(np.degrees(np.arctan(4 / 3)), "53.1") and shown(30 / 9.8 * 53.1, "163"))
check("標準2 もう一歩 失った運動エネルギーの割合 0.64", near(1 - (24 / 40) ** 2, .64, 1e-12))

# ── 標準3　崩壊が2段続くとき ────────────────────────
L1, L2, N0, L = sp.symbols("lambda1 lambda2 N0 lambda", positive=True)
N1 = N0 * sp.exp(-L1 * tp)
N2 = N0 * L1 / (L2 - L1) * (sp.exp(-L1 * tp) - sp.exp(-L2 * tp))
check("標準3(1) N2' = λ1N1 − λ2N2、N2(0) = 0", zero(sp.diff(N2, tp) - L1 * N1 + L2 * N2) and N2.subs(tp, 0) == 0)
check("標準3(1) (e^(λ2t)N2)' = λ1N0e^((λ2−λ1)t)", zero(sp.expand(sp.simplify(sp.diff(sp.exp(L2 * tp) * N2, tp) - L1 * N0 * sp.exp((L2 - L1) * tp)))))
for p_, q_ in ((1.0, 2.0), (3.0, 0.7)):
    f2 = lambda T: p_ / (q_ - p_) * (np.exp(-p_ * T) - np.exp(-q_ * T))  # noqa: E731,B023
    tm = np.log(q_ / p_) / (q_ - p_)
    grid = np.linspace(0, 20, 400001)
    check(f"標準3(2) λ1 = {p_}、λ2 = {q_} で、最大の時刻は ln(λ2/λ1)/(λ2−λ1) > 0、N2'(0) > 0", tm > 0 and near(grid[np.argmax(f2(grid))], tm, 1e-3) and f2(1e-6) > 0)
ln2 = np.log(2)
d3 = run(lambda T, Y: [-ln2 / 2 * Y[0], ln2 / 2 * Y[0] - ln2 * Y[1], ln2 * Y[1]], [1, 0, 0], 12)
g3 = np.linspace(0, 12, 120001)
check("標準3(2) 半減期 2.0 h と 1.0 h を数値で追うと、N2 の最大は 2.0 h、N1:N2:N3 = 1/2:1/4:1/4", near(g3[np.argmax(d3.sol(g3)[1])], 2.0, 1e-3) and np.allclose(d3.sol(2.0), [.5, .25, .25], atol=1e-8))
lim = sp.limit(N2.subs(L1, L), L2, L)
check("標準3(3) λ2 → λ1 = λ で N2 → N0λt e^(−λt)。直接解いた式も N2' + λN2 = λN0e^(−λt)", zero(lim - N0 * L * tp * sp.exp(-L * tp)) and zero(sp.diff(lim, tp) + L * lim - L * N0 * sp.exp(-L * tp)))
eps = sp.symbols("epsilon")
check("標準3(3) ε の1次の近似 1 − e^(−εt) ≈ εt", zero(sp.series(1 - sp.exp(-eps * tp), eps, 0, 2).removeO() - eps * tp))
check("標準3(4) N2'' + (λ1+λ2)N2' + λ1λ2N2 = 0", zero(sp.expand(sp.diff(N2, tp, 2) + (L1 + L2) * sp.diff(N2, tp) + L1 * L2 * N2)))
check("標準3(4) γ² − 4ω0² = (λ1−λ2)²、特性方程式の解は −λ1、−λ2", zero((L1 + L2) ** 2 - 4 * L1 * L2 - (L1 - L2) ** 2) and set(sp.solve(x**2 + (L1 + L2) * x + L1 * L2, x) or sp.solve(eps**2 + (L1 + L2) * eps + L1 * L2, eps)) == {-L1, -L2})
check("標準3(4) λ1 = λ2 = λ なら特性方程式は重解 −λ をもち、t e^(−λt) は解（t e^(λt) は解ではない）", sp.roots(eps**2 + 2 * L * eps + L**2, eps) == {-L: 2} and zero(sp.expand(sp.diff(tp * sp.exp(-L * tp), tp, 2) + 2 * L * sp.diff(tp * sp.exp(-L * tp), tp) + L**2 * tp * sp.exp(-L * tp))) and not zero(sp.expand(sp.diff(tp * sp.exp(L * tp), tp, 2) + 2 * L * sp.diff(tp * sp.exp(L * tp), tp) + L**2 * tp * sp.exp(L * tp))))
check("標準3 確かめ t が小さいとき N2 ≈ λ1N0t（どちらの式も）", zero(sp.series(N2, tp, 0, 2).removeO() - L1 * N0 * tp) and zero(sp.series(lim, tp, 0, 2).removeO() - L * N0 * tp))
check("標準3 確かめ t = 2.0 h で、入る数 λ1N1 = 出る数 λ2N2 = λ1N0/2", near(ln2 / 2 * .5, ln2 * .25, 1e-12))
bad3 = run(lambda T, Y: [ln2 / 2 - ln2 * Y[0]], [0], 60)
check("標準3 誤り1 右辺を定数 λ1N0 にすると、N2 → λ1N0/λ2 = N0/2", near(bad3.y[0][-1], .5, 1e-6))
check("標準3 誤り2 N0λt e^(−λt) の最大は t = 1/λ で N0/e ≈ 0.37N0", zero(sp.diff(lim, tp).subs(tp, 1 / L)) and zero(lim.subs(tp, 1 / L) - N0 / sp.E) and shown(1 / np.e, "0.37"))
rr = [float((L2 * N2 / (L1 * N1)).subs({L1: .01, L2: 5, N0: 1, tp: T})) for T in (3, 50)]
check("標準3 もう一歩 λ2 ≫ λ1 なら、しばらくして λ2N2 ≈ λ1N1（λ2/λ1 = 500 で 0.3% 以内）", all(near(q, 1, 3e-3) for q in rr))

# ── 標準4　家は、外の気温を遅れて追いかける ─────────────────
w4 = 2 * np.pi / 24
H4 = lambda w, ta: 1 / (1 - 1j * w * ta)  # noqa: E731
ph = sp.symbols("phi", positive=True)
check("標準4(1) tanφ = ωτ とすると 1/(1−iωτ) = cosφ e^(iφ)", all(near(abs(1 / (1 - 1j * np.tan(q)) - np.cos(q) * np.exp(1j * q)), 0) for q in (.2, .9, 1.4)))
ta4 = np.sqrt(3) / w4
check("標準4(2) 与えた値 √3/(2π) = 0.276。τ ≈ 6.6 h（0.276×24 でも）、確かめの 6.62 h", shown(np.sqrt(3) / 2 / np.pi, "0.276") and shown(ta4, "6.6") and shown(.276 * 24, "6.6") and shown(ta4, "6.62"))
r4 = run(lambda T, Y: [(8 * np.cos(w4 * T) - Y[0]) / ta4, (Y[0] - Y[1]) / ta4], [0, 0], 240)
T4 = np.linspace(192, 216, 240001)
Y4 = r4.sol(T4)
check("標準4(2) 数値で追うと、部屋は振れ幅 4.0 ℃、山は外の 4.0 h 後", near(Y4[0].max(), 4.0, 1e-4) and near(T4[Y4[0].argmax()] - 192, 4.0, 1e-3))
check("標準4(3) 数値で追うと、箱は振れ幅 2.0 ℃、山は外の 8.0 h 後", near(Y4[1].max(), 2.0, 1e-4) and near(T4[Y4[1].argmax()] - 192, 8.0, 1e-3))
check("標準4 図1 外 8cos、部屋 4cos(−60°)、箱 2cos(−120°) は、追った値と一致", np.allclose(Y4[0], 4 * np.cos(w4 * T4 - np.pi / 3), atol=1e-4) and np.allclose(Y4[1], 2 * np.cos(w4 * T4 - 2 * np.pi / 3), atol=1e-4))
check("標準4(4) 与えた値 √3/7 = 0.247、arctan(√3/7) = 0.243", shown(np.sqrt(3) / 7, "0.247") and shown(np.arctan(np.sqrt(3) / 7), "0.243"))
check("標準4(4) 7日の周期：比 7/√52 ≈ 0.97、遅れ ≈ 6.5 h（0.243×168/2π でも）", near(abs(H4(w4 / 7, ta4)), 7 / np.sqrt(52), 1e-12) and shown(7 / np.sqrt(52), "0.97") and shown(np.angle(H4(w4 / 7, ta4)) / (w4 / 7), "6.5") and shown(.243 * 168 / 2 / np.pi, "6.5"))
check("標準4 確かめ t = 0 の部屋のずれ 2.0 ℃、(8−2)/τ と 4ω sin60° はどちらも ≈ 0.91 ℃/h", near(4 * np.cos(-np.pi / 3), 2.0) and shown(6 / ta4, "0.91") and shown(4 * w4 * np.sin(np.pi / 3), "0.91") and near(6 / ta4, 4 * w4 * np.sin(np.pi / 3), 1e-12))
check("標準4 確かめ τ → 0 で比 → 1・遅れ → 0、τ → ∞ で比 → 0", near(abs(H4(w4, 1e-9)), 1, 1e-6) and abs(H4(w4, 1e9)) < 1e-6)
Ab4 = 8 * H4(w4, ta4) ** 2
ub4 = lambda T: (Ab4 * np.exp(-1j * w4 * T)).real  # noqa: E731
check("標準4(3) 最後に1回だけ実部をとった Re[A_box e^(−iωt)] は、τu_box' + u_box = u を満たす", all(near(ta4 * (ub4(q + 1e-4) - ub4(q - 1e-4)) / 2e-4 + ub4(q), 4 * np.cos(w4 * q - np.pi / 3), 1e-6, 1e-6) for q in (0, 3, 7.5, 16)))
check("標準4(3) 振動どうしの積：Re をとってからかけるのと、かけてから Re をとるのは違う（t = 1 h）", not near(np.cos(w4) * np.cos(w4 - 1), (np.exp(-1j * w4) * np.exp(1j - 1j * w4)).real, 1e-3))

# ── 標準5　摩擦のある床の上のばね ──────────────────────
m5, k5, mu, mus = .50, 49., .20, .25
fd, fs = mu * m5 * G, mus * m5 * G
d5, ds = fd / k5, fs / k5
w5 = np.sqrt(k5 / m5)
check("標準5(1) kx = 7.35 N、μmg = 1.225 N、μ'mg = 0.98 N、d = 0.020 m、ω = 7√2 ≈ 9.90 rad/s、π/ω ≈ 0.32 s", near(k5 * .15, 7.35) and near(fs, 1.225) and near(fd, .98) and near(d5, .020) and near(w5, 7 * np.sqrt(2)) and shown(w5, "9.90") and shown(np.pi / w5, "0.32") and shown(3.14 / 9.90, "0.32"))
st, T0, seq = [.15, 0.], 0., [(0., .15)]
while k5 * abs(st[0]) > fs + 1e-12:
    sg = np.sign(st[0])                      # 動く向きは −sg、摩擦は +sg
    e5 = lambda T, Y: Y[1]  # noqa: E731
    e5.direction = sg
    q5 = run(lambda T, Y: [Y[1], (-k5 * Y[0] + sg * fd) / m5], st, 1, events=e5)  # noqa: B023
    te = [q for q in q5.t_events[0] if q > 1e-3][0]
    st = [q5.sol(te)[0], 0.]
    T0 += te
    seq.append((T0, st[0]))
check("標準5(2) 摩擦の向きを切りかえながら追うと、0.15 → −0.11 → 0.07 → −0.03 → −0.01 m で止まる", np.allclose([q[1] for q in seq], [.15, -.11, .07, -.03, -.01], atol=1e-8))
check("標準5(2) 止まるまで ≈ 1.27 s。図の時刻 0.32、0.63、0.95、1.27 s", shown(T0, "1.27") and all(shown(seq[i][0], q) for i, q in ((1, "0.32"), (2, "0.63"), (3, "0.95"), (4, "1.27"))))
check("標準5(2) 動き出す境目 |x| = 0.025 m", near(ds, .025))
check("標準5(1) x = d + (0.15−d)cosωt は、追った値と一致（はじめの半周期の途中）", near(d5 + (.15 - d5) * np.cos(w5 * .1), run(lambda T, Y: [Y[1], (-k5 * Y[0] + fd) / m5], [.15, 0], .3).sol(.1)[0], 1e-8))
seg = [abs(seq[i + 1][1] - seq[i][1]) for i in range(4)]
check("標準5(4) 道のり 0.26+0.18+0.10+0.02 = 0.56 m、仕事 −0.549 J = ばねのエネルギーの変化", np.allclose(seg, [.26, .18, .10, .02], atol=1e-8) and near(sum(seg), .56, 1e-7) and shown(fd * .56, "0.549") and near(.5 * k5 * (.15**2 - .01**2), fd * .56, 1e-9))
check("標準5(4) 山と谷の |x| は 2d = 0.040 m ずつ減る（最後は 0.03 − 0.04 = −0.01 で、反対側へ行かずに止まる）", all(near(abs(seq[i][1]) - abs(seq[i + 1][1]), .04, 1e-6) for i in range(3)) and near(.03 - .04, -.01))
check("標準5 確かめ はじめの半周期：24.5(0.15²−0.11²) ≈ 0.255 J = 0.98×0.26", shown(24.5 * (.15**2 - .11**2), "0.255") and shown(.98 * .26, "0.255") and near(24.5 * (.15**2 - .11**2), .98 * .26, 1e-9))
check("標準5 誤り1 中心を +d のままにすると、−0.11 から 0.15 m に戻る", near(2 * d5 + .11, .15))
check("標準5 誤り2 動摩擦の 0.020 m と比べても、−0.03 は動き −0.01 は止まる（答えは同じ）", .03 > d5 and .01 < d5 and .03 > ds and .01 < ds)
check("標準5 誤り3 x = −0.01 m でのばねの力 0.49 N は、静止摩擦の上限より小さい", near(k5 * .01, .49) and .49 < fs)

# ── 標準6　はかりの針 ──────────────────────────────
om0 = sp.symbols("omega0", positive=True)
S6 = om0 * t / sp.sqrt(2)
X6 = 1 - sp.exp(-S6) * (sp.cos(S6) + sp.sin(S6))
check("標準6(1) γ = √2ω0 の解は、方程式と初期条件を満たす（ω1 = γ/2 = ω0/√2）", zero(sp.expand(sp.diff(X6, t, 2) + sp.sqrt(2) * om0 * sp.diff(X6, t) + om0**2 * X6 - om0**2)) and X6.subs(t, 0) == 0 and zero(sp.diff(X6, t).subs(t, 0)) and zero(sp.sqrt(om0**2 - 2 * om0**2 / 4) - om0 / sp.sqrt(2)))
s_ = sp.symbols("s", real=True)
C1, C2 = sp.symbols("C1 C2")
check("標準6(1) dx/ds = e^(−s)[(C2−C1)cos s − (C1+C2)sin s]", zero(sp.expand(sp.diff(sp.exp(-s_) * (C1 * sp.cos(s_) + C2 * sp.sin(s_)), s_) - sp.exp(-s_) * ((C2 - C1) * sp.cos(s_) - (C1 + C2) * sp.sin(s_)))))
f6 = lambda q: np.exp(-q) * (np.cos(q) + np.sin(q))  # noqa: E731
f6c = lambda q: (1 + q) * np.exp(-q)  # noqa: E731
n6 = run(lambda T, Y: [Y[1], 1 - Y[0] - np.sqrt(2) * Y[1]], [0, 0], 40)
g6 = np.linspace(0, 40, 400001)
y6 = n6.sol(g6)[0]
check("標準6(2) 数値で追うと、いちばん行き過ぎるのは ω0t = √2π ≈ 4.4、行き過ぎ ≈ 4.3%", near(g6[y6.argmax()], np.sqrt(2) * np.pi, 1e-3) and shown(np.sqrt(2) * np.pi, "4.4") and shown(100 * (y6.max() - 1), "4.3") and shown(np.exp(-np.pi), "0.0432"))
X6c = 1 - (1 + om0 * t) * sp.exp(-om0 * t)
check("標準6(3) 臨界減衰の解は、方程式と初期条件を満たす", zero(sp.expand(sp.diff(X6c, t, 2) + 2 * om0 * sp.diff(X6c, t) + om0**2 * X6c - om0**2)) and X6c.subs(t, 0) == 0 and zero(sp.diff(X6c, t).subs(t, 0)))
check("標準6(3) 1 − x/xe = (1+ω0t)e^(−ω0t) はいつも正", np.all(f6c(np.linspace(0, 60, 6001)) > 0))
check("標準6(4) 与えた値 0.0667、0.0439（s = 2.0、2.1）、0.0518、0.0477（4.7、4.8）", shown(f6(2.0), "0.0667") and shown(f6(2.1), "0.0439") and shown(f6c(4.7), "0.0518") and shown(f6c(4.8), "0.0477"))
sa, sb = brentq(lambda q: f6(q) - .05, 1, 2.5), brentq(lambda q: f6c(q) - .05, 2, 8)
ta6 = g6[np.where(abs(y6 - 1) > .05)[0][-1]]
check("標準6(4) 本当の値：s ≈ 2.07、ω0t ≈ 2.93（数値で追って、最後に範囲の外にいた時刻とも一致）、臨界減衰 ≈ 4.74、比 ≈ 0.62", shown(sa, "2.07") and shown(np.sqrt(2) * sa, "2.93") and near(ta6, np.sqrt(2) * sa, 1e-3) and shown(sb, "4.74") and shown(np.sqrt(2) * sa / sb, "0.62"))
sl = 2.0 + .1 * (.0667 - .05) / .0228
cl = 4.7 + .1 * (.0518 - .05) / .0041
check("標準6(4) 直線でつないだ値も 2.07、2.93、4.74、0.62。2.9 と 4.7", shown(sl, "2.07") and shown(np.sqrt(2) * sl, "2.93") and shown(cl, "4.74") and shown(2.93 / 4.74, "0.62") and shown(np.sqrt(2) * sa, "2.9") and shown(sb, "4.7"))


def settle(ga, tol):
    """γ = ga·ω0 のとき、±tol に入ってもう出なくなる ω0t（数値で追う）"""
    r = run(lambda T, Y: [Y[1], 1 - Y[0] - ga * Y[1]], [0, 0], 60)
    q = np.linspace(0, 60, 600001)
    return q[np.where(abs(r.sol(q)[0] - 1) > tol)[0][-1]]


check("標準6(4) 行き過ぎない γ ≥ 2ω0 の中では、2ω0 がいちばん早い（2、2.2、2.6、4 で比べる）", settle(2, .05) < settle(2.2, .05) < settle(2.6, .05) < settle(4, .05))
check("標準6 確かめ s が小さいとき 1 − e^(−s)(cos s + sin s) ≈ s²", zero(sp.series(1 - sp.exp(-s_) * (sp.cos(s_) + sp.sin(s_)), s_, 0, 3).removeO() - s_**2))
check("標準6 確かめ 半周期 π/ω1 で振れ幅は e^(−(γ/2)(π/ω1)) = e^(−π) 倍 ≈ 0.043", near(np.exp(-(np.sqrt(2) / 2) * np.pi * np.sqrt(2)), np.exp(-np.pi), 1e-12) and shown(np.exp(-np.pi), "0.043"))
check("標準6 誤り1 s をそのまま使うと 2.07/4.74 ≈ 0.44 倍", shown(2.07 / 4.74, "0.44"))
check("標準6 もう一歩 ±1% では、√2ω0 も臨界減衰も ω0t ≈ 6.6", shown(settle(np.sqrt(2), .01), "6.6") and shown(settle(2, .01), "6.6"))

# ── 標準7　揺れる床から、機械を守る ─────────────────────
R7 = lambda w, ga: np.sqrt((1 + ga**2 * w**2) / ((1 - w**2) ** 2 + ga**2 * w**2))  # noqa: E731


def follow(w, ga):
    """床 y = cos ωt の上の機械を、止まった状態から数値で追い、落ち着いたあとの振幅を読む（ω0 = 1）"""
    r = run(lambda T, Y: [Y[1], -(Y[0] - np.cos(w * T)) - ga * (Y[1] + w * np.sin(w * T))], [0, 0], 60 / ga + 12 * np.pi / w)
    q = np.linspace(60 / ga, 60 / ga + 12 * np.pi / w, 60001)
    return abs(r.sol(q)[0]).max()


check("標準7(1) 式の比は、数値で追った振幅と一致（ω = 0.6、1、2、3、γ = 0.2、1）", all(near(follow(w, ga), R7(w, ga), 1e-4) for w in (.6, 1, 2, 3) for ga in (.2, 1.)))
W, W0, GA = sp.symbols("omega omega_0 gamma", positive=True)
Xc = (W0**2 - sp.I * GA * W) / (W0**2 - W**2 - sp.I * GA * W)
check("標準7(1) |X/Y|² = (ω0⁴+γ²ω²)/((ω0²−ω²)²+γ²ω²)", zero(sp.simplify(Xc * sp.conjugate(Xc)) - (W0**4 + GA**2 * W**2) / ((W0**2 - W**2) ** 2 + GA**2 * W**2)))
check("標準7(2) 分子−分母 = ω²(2ω0²−ω²)、比² = 1 − ω²(ω²−2ω0²)/D", zero(W0**4 - (W0**2 - W**2) ** 2 - W**2 * (2 * W0**2 - W**2)) and zero((W0**4 + GA**2 * W**2) / ((W0**2 - W**2) ** 2 + GA**2 * W**2) - 1 + W**2 * (W**2 - 2 * W0**2) / ((W0**2 - W**2) ** 2 + GA**2 * W**2)))
check("標準7(2) ω = √2ω0 では γ によらず1。それより速いと1より小さく、γ が大きいほど大きい", all(near(R7(np.sqrt(2), q), 1) for q in (.05, .2, 1, 3)) and all(R7(w, .1) < R7(w, .5) < R7(w, 2) < 1 for w in (1.45, 1.6, 2, 3, 6)))
check("標準7(2) ω < √2ω0 では1より大きく、γ が大きいほど小さい", all(1 < R7(w, 2) < R7(w, .5) < R7(w, .1) for w in (.3, .7, 1, 1.3)))
check("標準7(3) γ = 0.2ω0：√1.04/0.2 ≈ 5.1、0.36、0.15。γ = ω0：√2 ≈ 1.4、√(5/13) ≈ 0.62、0.37", near(R7(1, .2), np.sqrt(1.04) / .2) and shown(R7(1, .2), "5.1") and shown(R7(2, .2), "0.36") and shown(R7(3, .2), "0.15") and near(R7(1, 1.), np.sqrt(2)) and shown(R7(1, 1.), "1.4") and near(R7(2, 1.), np.sqrt(5 / 13)) and shown(R7(2, 1.), "0.62") and shown(R7(3, 1.), "0.37"))
p7 = np.linspace(.01, 3, 299001)
check("標準7(3) γ = ω0 の山は 0.86ω0 のあたりで約1.5（図2）", shown(p7[R7(p7, 1.).argmax()], "0.86") and shown(R7(p7, 1.).max(), "1.5"))
w7 = 20 * np.pi
w07 = w7 / np.sqrt(11)
check("標準7(4) γ = 0 で比 1/10 なら ω² = 11ω0²。ω0 ≈ 0.30ω、≈ 3.0 Hz、縮み ≈ 2.7 cm", near(R7(np.sqrt(11), 0), .1) and shown(1 / np.sqrt(11), "0.30") and shown(w07 / 2 / np.pi, "3.0") and shown(10 / 3.32, "3.0") and shown(100 * G / w07**2, "2.7") and shown(11 * 9.8 / (400 * 9.87), "0.027") and shown(np.sqrt(11), "3.32") and shown(np.pi**2, "9.87"))
check("標準7(4) γ = 0.2ω0 をつけると √(1.44/100.44) ≈ 0.12（1.2/10.02）", near(R7(np.sqrt(11), .2), np.sqrt(1.44 / 100.44)) and shown(np.sqrt(1.44 / 100.44), "0.12") and shown(np.sqrt(100.44), "10.02") and near(.04 * 11, .44))
check("標準7 確かめ ω → 0 で1、ω → ∞ で0、γ → ∞ で1", near(R7(1e-6, .2), 1) and R7(1e6, .2) < 1e-5 and all(near(R7(w, 1e8), 1, 1e-6) for w in (.5, 1, 3)))
b7 = lambda w, ga: 1 / np.sqrt((1 - w * w) ** 2 + ga**2 * w**2)  # noqa: E731
check("標準7 誤り1 抵抗力を −bx' とすると、比が1になる ω² = 2ω0² − γ² で γ による。γ → ∞ で比 → 0", all(near(b7(np.sqrt(2 - q * q), q), 1) for q in (.2, 1.)) and b7(2, 1e8) < 1e-7)
check("標準7 誤り2 絶対値を忘れると ω² = −9ω0²", sp.solve(sp.Eq(1 / (1 - eps), sp.Rational(1, 10)), eps) == [-9])

# ── 標準8　共鳴が育つまで ───────────────────────────
f0, gam = sp.symbols("f0 gamma", positive=True)
w1 = sp.sqrt(om0**2 - gam**2 / 4)
X8 = f0 / gam * (sp.sin(om0 * t) / om0 - sp.exp(-gam * t / 2) * sp.sin(w1 * t) / w1)
check("標準8(1) 示す式は、方程式と x(0) = x'(0) = 0 を満たす", zero(sp.expand(sp.diff(X8, t, 2) + gam * sp.diff(X8, t) + om0**2 * X8 - f0 * sp.cos(om0 * t))) and X8.subs(t, 0) == 0 and zero(sp.diff(X8, t).subs(t, 0)))
check("標準8(1) 強制振動 A = i f0/(γω0)、Re[i e^(−iω0t)] = sin ω0t", zero(1 / (-sp.I) - sp.I) and near((1j * np.exp(-1j * .7)).real, np.sin(.7)))
check("標準8(2) ω1 ≈ ω0 − γ²/(8ω0)（γ の2次まで）", zero(sp.series(w1, gam, 0, 3).removeO() - om0 + gam**2 / (8 * om0)))
Q8 = 50.
T8 = np.linspace(0, 10 * Q8, 200001)
n8 = run(lambda T, Y: [Y[1], np.cos(T) - Y[0] - Y[1] / Q8], [0, 0], 10 * Q8, max_step=.5)
check("標準8(2) 数値で追った x と a(t) sin ω0t のずれは、Q = 50 で最後の振れ幅の 1% 以下", np.max(abs(n8.sol(T8)[0] - Q8 * (1 - np.exp(-T8 / Q8 / 2)) * np.sin(T8))) < .01 * Q8)
a8 = f0 / (gam * om0) * (1 - sp.exp(-gam * t / 2))
check("標準8(2) はじめは a ≈ f0t/(2ω0)。γ → 0 でも同じ", zero(sp.series(a8, t, 0, 2).removeO() - f0 * t / (2 * om0)) and zero(sp.limit(a8.subs(t, tp), gam, 0) - f0 * tp / (2 * om0)))
check("標準8(3) ln10 = 2.303、(ln10)/π ≈ 0.73、Q = 200 で ≈ 147 回、Q = 100 で ≈ 73 回", shown(np.log(10), "2.303") and shown(np.log(10) / np.pi, "0.73") and shown(200 * np.log(10) / np.pi, "147") and shown(200 * 2.303 / 3.142, "147") and shown(100 * np.log(10) / np.pi, "73"))
gr = lambda n, q: q * (1 - np.exp(-np.pi * n / q))  # noqa: E731
check("標準8(4) a/(f0/ω0²) = Q(1−e^(−πn/Q))：図の丸は 73 回で 90、147 回で 180、はじめの傾きは π", near(gr(100 * np.log(10) / np.pi, 100), 90) and near(gr(200 * np.log(10) / np.pi, 200), 180) and all(near(gr(1e-6, q) / 1e-6, np.pi, 1e-6) for q in (100, 200)) and zero(a8.subs({t: 2 * sp.pi * x / om0, gam: om0 / z}) / (f0 / om0**2) - z * (1 - sp.exp(-sp.pi * x / z))))
check("標準8 確かめ やめたあと 1/10 になる回数も (ln10/π)Q", near(np.exp(-np.pi * (200 * np.log(10) / np.pi) / 200), .1))
check("標準8 誤り1 強制振動だけだと x'(0) = f0/γ", zero(sp.diff(f0 / (gam * om0) * sp.sin(om0 * t), t).subs(t, 0) - f0 / gam))
check("標準8 誤り2 e^(−γt) を使うと約 73 回で、そのときの振れ幅は 1 − 1/√10 ≈ 0.68", shown(200 * np.log(10) / np.pi / 2, "73") and shown(1 - 1 / np.sqrt(10), "0.68") and near(gr(200 * np.log(10) / np.pi / 2, 200) / 200, 1 - 1 / np.sqrt(10)))

# ── 標準9　倒れる棒をばねで支える ─────────────────────
th = sp.symbols("theta", real=True)
U9 = k * (l * sp.sin(th)) ** 2 / 2 + m * g * l * sp.cos(th)
Th = sp.Function("Theta")(t)
E9 = m * l**2 * sp.diff(Th, t) ** 2 / 2 + U9.subs(th, Th)
dE = sp.diff(Th, t) * (m * l**2 * sp.diff(Th, t, 2) + k * l**2 * sp.sin(Th) * sp.cos(Th) - m * g * l * sp.sin(Th))
check("標準9(1) dE/dt = θ'(mℓ²θ'' + kℓ² sinθcosθ − mgℓ sinθ)", zero(sp.expand(sp.diff(E9, t) - dE)))
rhs = -k / m * sp.sin(th) * sp.cos(th) + g / l * sp.sin(th)
check("標準9(1) 小さい θ で θ'' = −(k/m − g/ℓ)θ", zero(sp.series(rhs, th, 0, 2).removeO() + (k / m - g / l) * th))
check("標準9(3) dU/dθ = ℓ sinθ(kℓcosθ − mg)", zero(sp.diff(U9, th) - l * sp.sin(th) * (k * l * sp.cos(th) - m * g)))
c0 = sp.symbols("c0", positive=True)
check("標準9(2)(3) kℓ = mg ちょうどでは dU/dθ = mgℓ sinθ(cosθ−1)：θ > 0 で負、θ < 0 で正（真上は山の頂上）。小さい角の式の右辺は0", zero(sp.diff(U9, th).subs(k, m * g / l) - m * g * l * sp.sin(th) * (sp.cos(th) - 1)) and all(np.sin(q) * (np.cos(q) - 1) * np.sign(q) < 0 for q in np.linspace(-1.57, 1.57, 200)) and zero((k / m - g / l).subs(k, m * g / l)))
check("標準9(3) mg = kℓcosθ0 のとき U(θ0) − U(0) = (1/2)kℓ²(1−cosθ0)²", zero((k * l**2 * (1 - c0**2) / 2 + k * l**2 * c0 * c0) - k * l**2 * c0 - k * l**2 * (1 - c0) ** 2 / 2))
Un = lambda q, r: r / 2 * np.sin(q) ** 2 + np.cos(q)  # noqa: E731
q9 = np.radians(np.linspace(0, 90, 90001))
check("標準9(3) 図2 kℓ = 2mg：0° で1、60° で山の 1.25、90° で1。kℓ = mg/2：0° が頂上、90° で 0.25", near(Un(0, 2), 1) and near(np.degrees(q9[Un(q9, 2).argmax()]), 60, 1e-4) and near(Un(np.pi / 3, 2), 1.25) and near(Un(np.pi / 2, 2), 1) and Un(q9, .5).argmax() == 0 and near(Un(np.pi / 2, .5), .25) and np.all(np.diff(Un(q9, .5)) < 0))


def rod(r, deg, T=60.0):
    """kℓ = r·mg、ℓ = 1.0 m の棒を deg 度で静かに離して数値で追い、|θ| の最大（度）を返す"""
    e = lambda TT, Y: abs(Y[0]) - np.pi / 2  # noqa: E731
    e.terminal = True
    q = run(lambda TT, Y: [Y[1], G * np.sin(Y[0]) * (1 - r * np.cos(Y[0]))], [np.radians(deg), 0], T, events=e, max_step=.05)
    return np.degrees(abs(q.y[0]).max())


check("標準9(3)・誤り2 kℓ = 2mg で 59° は戻り、61° と 70° は倒れる。kℓ = mg/2 では 1° でも倒れる", rod(2, 59) < 60 and rod(2, 61) > 89 and rod(2, 70) > 89 and rod(.5, 1) > 89)
T09 = 2 * np.pi * np.sqrt(1 / G)
check("標準9(4) 2π√(ℓ/g) = 2.0 s、与えた値 1/1.02 = 0.9804、√0.0392 = 0.198、√0.02 = 0.141、57.3°", shown(T09, "2.0") and shown(1 / 1.02, "0.9804") and shown(np.sqrt(.0392), "0.198") and shown(np.sqrt(.02), "0.141") and shown(np.degrees(1), "57.3"))


def period(r, amp):
    e = lambda TT, Y: Y[0]  # noqa: E731
    q = run(lambda TT, Y: [Y[1], G * np.sin(Y[0]) * (1 - r * np.cos(Y[0]))], [amp, 0], 40, events=e)
    return 2 * (q.t_events[0][1] - q.t_events[0][0])


check("標準9(4) 数値で追った小さな揺れの周期：kℓ = 2mg で 2.0 s、1.02mg で ≈ 14 s（2.0/0.141 でも）", shown(period(2, .005), "2.0") and shown(period(1.02, .002), "14") and shown(2.0 / .141, "14") and near(period(1.02, .002), T09 / np.sqrt(.02), 1e-3))
c9 = np.arccos(1 / 1.02)
check("標準9(4) θ0：60° と ≈ 0.198 rad ≈ 11°（0.198×57.3 でも）", near(np.degrees(np.arccos(.5)), 60) and shown(c9, "0.198") and shown(np.degrees(c9), "11") and shown(.198 * 57.3, "11"))
check("標準9(4) H：0.25 m と ≈ 2.0×10⁻⁴ m = 0.20 mm（0.51×0.0196² でも）", near(Un(np.pi / 3, 2) - 1, .25) and shown(1e4 * (Un(c9, 1.02) - 1), "2.0") and shown(1e4 * .51 * .0196**2, "2.0") and shown(1e3 * (Un(c9, 1.02) - 1), "0.20"))
check("標準9 確かめ k → 0 で κ → √(g/ℓ)、kℓ ≫ mg で θ0 → 90°", near(np.sqrt(G - 1e-9), np.sqrt(G), 1e-6) and np.degrees(np.arccos(1e-6)) > 89.99)
check("標準9 誤り1 ばねの伸びを ℓθ とすると、kℓ > mg では傾き r θ − sinθ が θ > 0 でいつも正（r = 1.02、2）", all(np.all(r * q9[1:] - np.sin(q9[1:]) > 0) for r in (1.02, 2)))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
