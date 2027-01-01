#!/usr/bin/env python3
"""問題集 第13巻「解析力学Ⅱ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・「よくある誤り」・もう一歩の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（運動方程式を細かく追う計算、点の集まりからの直接の和）で確かめる。各行が OK か NG で始まる。
使い方: python3 -B ja/problems/p13/checks/check_p13_kihon.py"""
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import solve_ivp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(a)), abs(float(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


t = sp.symbols("t", real=True)
m, k, g, ell, u, eps = sp.symbols("m k g ell u epsilon", positive=True)


def d(f, n=1):
    return sp.diff(f, t, n)


# ── 基本1　等高線の地図から、保存量を読む ──────────────────────
x, y = sp.symbols("x y", real=True)
al, a, U0, lam0, beta, dd = sp.symbols("alpha a U_0 lambda_0 beta d", positive=True)
pots = {
    "a": al * (3 * x + 4 * y),
    "b": k / 2 * (x**2 + 4 * y**2),
    "c": k / 2 * ((x - a) ** 2 + y**2),
    "d": U0 * sp.cos(2 * sp.pi * x / lam0),
}
c0, c1, c2 = sp.symbols("c0 c1 c2", real=True)


def killing(U):
    """平面のずらしと回転を合わせた一般の微小変換 (c0 - c2 y, c1 + c2 x) のうち、U を変えないもの"""
    e = sp.expand(sp.diff(U, x) * (c0 - c2 * y) + sp.diff(U, y) * (c1 + c2 * x))
    if e.has(sp.sin):
        pts = [(sp.Rational(i, 7) * lam0, j) for i in (1, 2, 3) for j in (0, 1)]
        eqs = [e.subs({x: p, y: q}) for p, q in pts]
    else:
        eqs = sp.Poly(e, x, y).coeffs()
    return sp.solve(eqs, [c0, c1, c2], dict=True)


s = killing(pots["a"])[0]
check("基本1(2)(a) 変えないのは (4,-3) の向きのずらしだけ（回転は使えない）", s[c2] == 0 and sp.simplify(s[c0] + sp.Rational(4, 3) * c1) == 0)
check("基本1(2)(b) ずらす・回す変換は1つもない", killing(pots["b"]) == [{c0: 0, c1: 0, c2: 0}])
s = killing(pots["c"])[0]
check("基本1(2)(c) 変えないのは点 (a,0) のまわりの回転だけ", s[c0] == 0 and zero(s[c1] + a * c2))
s = killing(pots["d"])[0]
check("基本1(2)(d) 変えないのは y の向きのずらしだけ", s.get(c0) == 0 and s.get(c2) == 0 and c1 not in s)
check("基本1(1) (a) の傾きは -3/4、(b) は横の半径が縦の2倍", zero(pots["a"].subs(y, -sp.Rational(3, 4) * x)) and zero(pots["b"].subs({x: 2 * dd, y: 0}) - pots["b"].subs({x: 0, y: dd})))
S, N = (4 * x - 3 * y) / 5, (3 * x + 4 * y) / 5
vx, vy = sp.symbols("v_x v_y", real=True)
check("基本1(2)(a) s²+n² の速さは同じ、U = 5αn", zero(S.subs({x: vx, y: vy}) ** 2 + N.subs({x: vx, y: vy}) ** 2 - vx**2 - vy**2) and zero(pots["a"] - 5 * al * N))
rot = pots["b"].subs({x: dd * sp.cos(beta), y: dd * sp.sin(beta)}, simultaneous=True)
check("基本1(2)(b) 回したあとの U = (1/2)kd²(1+3 sin²β)", zero(sp.expand_trig(rot - k * dd**2 / 2 * (1 + 3 * sp.sin(beta) ** 2)).rewrite(sp.exp)))


def rate(U, Q):
    """Q(x, y, vx, vy) の時間微分（運動方程式 m x'' = -∂U/∂x を入れる）"""
    return sp.simplify(sp.diff(Q, x) * vx + sp.diff(Q, y) * vy - sp.diff(Q, vx) * sp.diff(U, x) / m - sp.diff(Q, vy) * sp.diff(U, y) / m)


check("基本1 確かめ (a) m(4x'-3y')/5 が一定（-12α+12α）", rate(pots["a"], m * (4 * vx - 3 * vy) / 5) == 0)
check("基本1 確かめ (c) m{(x-a)y' - yx'} が一定", rate(pots["c"], m * ((x - a) * vy - y * vx)) == 0)
check("基本1(2)(d) my' が一定、(3) d(mx')/dt = (2πU0/λ0) sin(2πx/λ0)", rate(pots["d"], m * vy) == 0 and zero(rate(pots["d"], m * vx) - 2 * sp.pi * U0 / lam0 * sp.sin(2 * sp.pi * x / lam0)))
check("基本1(3) λ0 ずらしても U は同じ、頂上 x=0 と谷 x=λ0/2 で右辺は0", zero(sp.expand_trig(pots["d"].subs(x, x + lam0) - pots["d"])) and all(rate(pots["d"], m * vx).subs(x, q) == 0 for q in (0, lam0 / 2)))
check("基本1 極限 λ0→∞ で U→U0、力→0", sp.limit(pots["d"].subs(x, 1), lam0, sp.oo) == U0 and sp.limit(rate(pots["d"], m * vx).subs(x, 1), lam0, sp.oo) == 0)
check("基本1 誤り (a) m(3x'+4y')/5 の時間微分は -5α", zero(rate(pots["a"], m * (3 * vx + 4 * vy) / 5) + 5 * al))
check("基本1 誤り (c) 原点のまわりの角運動量の時間微分は -kay", zero(rate(pots["c"], m * (x * vy - y * vx)) + k * a * y))

# ── 基本2　保存量だけで、放物線を描く ─────────────────────────
X, Z = sp.Function("x")(t), sp.Function("z")(t)
Lg = m / 2 * (d(X) ** 2 + d(Z) ** 2) - m * g * Z


def dL(L, coords, xis):
    """微小変換 q → q + εξ での δL/ε（どんな動きに対しても）"""
    return sum(sp.diff(L, q) * xi + sp.diff(L, d(q)) * d(sp.sympify(xi)) for q, xi in zip(coords, xis))


table = {
    "Q1": ((1, 0), 0, m * d(X)),
    "Q2": ((t, 0), m * X, m * d(X) * t - m * X),
    "Q3": ((0, 1), -m * g * t, m * d(Z) + m * g * t),
    "Q4": ((0, t), m * Z - m * g * t**2 / 2, m * d(Z) * t - m * Z + m * g * t**2 / 2),
}
eom = {d(X, 2): 0, d(Z, 2): -g}
for nm, (xi, Lam, Q) in table.items():
    good = zero(dL(Lg, (X, Z), xi) - d(sp.sympify(Lam))) and zero(m * d(X) * xi[0] + m * d(Z) * xi[1] - Lam - Q)
    check(f"基本2 {nm}：δL = ε dΛ/dt、Q = Σpξ - Λ、運動の上で一定", good and zero(sp.expand(d(Q)).subs(eom)))
Q1, Q2, Q3, Q4 = (table[q][2] for q in ("Q1", "Q2", "Q3", "Q4"))
check("基本2(3) x = (Q1t-Q2)/m、z = (Q3t-Q4)/m - gt²/2", zero((Q1 * t - Q2) / m - X) and zero((Q3 * t - Q4) / m - g * t**2 / 2 - Z))
check("基本2 もう一歩 力学的エネルギー = (Q1²+Q3²)/(2m) - gQ4（独立な5つめではない）", zero(sp.expand((Q1**2 + Q3**2) / (2 * m) - g * Q4 - m / 2 * (d(X) ** 2 + d(Z) ** 2) - m * g * Z)))
M_, G_, T_ = sp.Rational(1, 2), sp.Rational(98, 10), 2
X_, Z_, VX, VZ = 8, 1, 3, -sp.Rational(98, 10)
q1, q2, q3, q4 = M_ * VX, M_ * VX * T_ - M_ * X_, M_ * VZ + M_ * G_ * T_, M_ * VZ * T_ - M_ * Z_ + M_ * G_ * T_**2 / 2
check("基本2(4) Q1..Q4 = 1.5, -1.0, 4.9, -0.50、mg = 4.9 N", (q1, q2, q3, q4) == (sp.Rational(3, 2), -1, sp.Rational(49, 10), -sp.Rational(1, 2)) and M_ * G_ == sp.Rational(49, 10))
check("基本2(4) 時刻0：(2.0, 1.0) m、(3.0, 9.8) m/s", (-q2 / M_, -q4 / M_, q1 / M_, q3 / M_) == (2, 1, 3, sp.Rational(98, 10)))
ttop = q3 / (M_ * G_)
check("基本2(4) 頂上は 1.0 s、10.8 - 4.9 = 5.9 m", ttop == 1 and (q3 * ttop - q4) / M_ == sp.Rational(108, 10) and (q3 * ttop - q4) / M_ - G_ * ttop**2 / 2 == sp.Rational(59, 10))
sol = solve_ivp(lambda tt, z: [z[2], z[3], 0, -9.8], (0, 2), [2, 1, 3, 9.8], rtol=1e-11, atol=1e-12)
check("基本2(4) 数値：その初期状態から 2.0 s 後に測定値にもどる", np.allclose(sol.y[:, -1], [8, 1, 3, -9.8], atol=1e-8))
bad = lambda tt, vz: M_ * vz - M_ * G_ * tt
check("基本2 誤り Q3 = mz' - mgt は 2.0 s で -14.7、時刻0で 4.9", bad(2, VZ) == -sp.Rational(147, 10) and bad(0, sp.Rational(98, 10)) == sp.Rational(49, 10))

# ── 基本3　走る電車の中の振り子 ───────────────────────────
th = sp.Function("theta")(t)
px, pz = u * t + ell * sp.sin(th), -ell * sp.cos(th)
Tk = m / 2 * (d(px) ** 2 + d(pz) ** 2)
T2, T1, T0 = m / 2 * ell**2 * d(th) ** 2, m * u * ell * d(th) * sp.cos(th), m / 2 * u**2
Up = m * g * pz
Lp = Tk - Up
h = d(th) * sp.diff(Lp, d(th)) - Lp
check("基本3(1) T = T2 + T1 + T0", zero(Tk - T2 - T1 - T0))
check("基本3(1) h = T2 - T0 + U", zero(h - (T2 - T0 + Up)))
eq3 = sp.solve(d(sp.diff(Lp, d(th))) - sp.diff(Lp, th), d(th, 2))[0]
check("基本3(1) 運動の上で dh/dt = 0", zero(d(sp.expand(h)).subs(d(th, 2), eq3)))
E3 = Tk + Up
check("基本3(2) E = h + muℓθ'cosθ + mu² = h + uP_x", zero(E3 - h - T1 - m * u**2) and zero(E3 - h - u * m * d(px)))
check("基本3(3) dE/dt = u·m·x''（= u F_x）", zero(sp.simplify((d(E3) - u * m * d(px, 2)).subs(d(th, 2), eq3))))
mn, un, ln, gn = 0.10, 20.0, 0.80, 9.8
check("基本3(2) √(gℓ) = 2.8 m/s、mu√(gℓ) = 5.6 J", close(np.sqrt(gn * ln), 2.8) and close(mn * un * 2.8, 5.6))
f3 = lambda tt, z: [z[1], -gn / ln * np.sin(z[0])]
ev = lambda tt, z: z[0]
s3 = solve_ivp(f3, (0, 4), [-np.pi / 3, 0], events=ev, rtol=1e-11, atol=1e-12)


def E_num(z):
    vx_ = un + ln * z[1] * np.cos(z[0])
    vz_ = ln * z[1] * np.sin(z[0])
    return mn / 2 * (vx_**2 + vz_**2) - mn * gn * ln * np.cos(z[0])


E0 = E_num([-np.pi / 3, 0])
check("基本3(2) 数値：1回目の最下点（前向き）で +5.6 J、2回目（後ろ向き）で -5.6 J", s3.y_events[0][0][1] > 0 and s3.y_events[0][1][1] < 0 and close(E_num(s3.y_events[0][0]) - E0, 5.6, 1e-7) and close(E_num(s3.y_events[0][1]) - E0, -5.6, 1e-7))
check("基本3(3) θ<0 では糸の力の水平成分は前向き、θ>0 では後ろ向き", all((-gn / ln * np.sin(q) * ln * np.cos(q) - ln * w * w * np.sin(q)) * (-np.sign(q)) > 0 for q in (-1.0, -0.4, 0.4, 1.0) for w in (0, 1.0, 3.0)))
check("基本3 確かめ 運動エネルギー +5.99 J、U -0.39 J、差し引き 5.6 J", shown(mn / 2 * (22.8**2 - 400), "5.99") and shown(mn * gn * ln / 2, "0.39") and close(mn / 2 * (22.8**2 - 400) - mn * gn * ln / 2, 5.6))
check("基本3 誤り はなした瞬間の E - h は mu² = 40 J（符号をまちがえた h では 0）", close(mn * un**2, 40) and zero((E3 - (T2 + T0 + Up)).subs(d(th), 0)))
A_ = sp.symbols("A", positive=True)
Lac = m / 2 * (d(A_ * t**2 / 2 + ell * sp.sin(th)) ** 2 + d(pz) ** 2) - Up
Lin = m / 2 * ell**2 * d(th) ** 2 + m * g * ell * sp.cos(th) - m * A_ * ell * sp.sin(th)
elq = lambda L_: d(sp.diff(L_, d(th))) - sp.diff(L_, th)
check("基本3 もう一歩 加速する電車：慣性力の mAℓ sinθ を入れた L が同じ運動方程式", zero(elq(Lac) - elq(Lin)))
hac = d(th) * sp.diff(Lac, d(th)) - Lac
eqa = sp.solve(elq(Lac), d(th, 2))[0]
check("基本3 もう一歩 加速する電車では、地上の h は一定でなく、作り直した h は一定", not zero(d(hac).subs(d(th, 2), eqa)) and zero(d(d(th) * sp.diff(Lin, d(th)) - Lin).subs(d(th, 2), eqa)))

# ── 基本4　座標を取りかえても、角振動数は変わらない ──────────────
lam = sp.symbols("lam")
x1, x2, s_ = sp.symbols("x1 x2 s", real=True)
Uq = x1**2 / 2 + (x2 - x1) ** 2 / 2
K1, M1 = sp.hessian(Uq, (x1, x2)), sp.eye(2)
v1, vs = sp.symbols("v1 vs", real=True)
K2 = sp.hessian(Uq.subs(x2, x1 + s_), (x1, s_))
M2 = sp.hessian(v1**2 / 2 + (v1 + vs) ** 2 / 2, (v1, vs))
P = sp.Matrix([[1, 0], [1, 1]])
check("基本4(1) K = k[[2,-1],[-1,1]]", K1 == sp.Matrix([[2, -1], [-1, 1]]))
check("基本4(2) M' = m[[2,1],[1,1]]、K' = k·単位行列", M2 == sp.Matrix([[2, 1], [1, 1]]) and K2 == sp.eye(2))
check("基本4(3) M' = PᵀMP、K' = PᵀKP、det P = 1", P.T * M1 * P == M2 and P.T * K1 * P == K2 and P.det() == 1)
r4 = sorted(sp.solve((K1 - lam * M1).det(), lam), key=float)
check("基本4(1) λ = (3∓√5)/2 ≈ 0.38, 2.62", r4 == [sp.Rational(3, 2) - sp.sqrt(5) / 2, sp.Rational(3, 2) + sp.sqrt(5) / 2] and shown(r4[0], "0.38") and shown(r4[1], "2.62") and shown(sp.sqrt(5), "2.24"))
check("基本4(2) 2組の座標の行列式は同じ λ²-3λ+1", zero((K2 - lam * M2).det() - (lam**2 - 3 * lam + 1)) and zero((K1 - lam * M1).det() - (lam**2 - 3 * lam + 1)))
check("基本4(1) 形 x2/x1 = (1±√5)/2 ≈ 1.62, -0.62", all(zero(2 - r - q) for r, q in zip(r4, ((1 + sp.sqrt(5)) / 2, (1 - sp.sqrt(5)) / 2))) and shown(2 - r4[0], "1.62") and shown(2 - r4[1], "-0.62"))
check("基本4 確かめ s/x1 = (1-2λ)/λ = x2/x1 - 1 ≈ 0.62, -1.62", all(zero((1 - 2 * r) / r - (1 - r)) for r in r4) and shown((1 - 2 * r4[0]) / r4[0], "0.62") and shown((1 - 2 * r4[1]) / r4[1], "-1.62"))
check("基本4 確かめ 0.38+2.62 = 3.00、0.38×2.62 ≈ 1.00", close(0.38 + 2.62, 3) and shown(0.38 * 2.62, "1.00"))
p11, p12, p21, p22, m11, m12, m22, k11, k12, k22 = sp.symbols("p11 p12 p21 p22 m11 m12 m22 k11 k12 k22")
Pg, Mg_, Kg = sp.Matrix([[p11, p12], [p21, p22]]), sp.Matrix([[m11, m12], [m12, m22]]), sp.Matrix([[k11, k12], [k12, k22]])
check("基本4(3) 一般の P で det(K'-λM') = (det P)² det(K-λM)", zero((Pg.T * Kg * Pg - lam * Pg.T * Mg_ * Pg).det() - Pg.det() ** 2 * (Kg - lam * Mg_).det()))
check("基本4 誤り T = m(x1'²+s'²)/2 とすると角振動数は2つとも √(k/m)", sp.roots((K2 - lam * sp.eye(2)).det(), lam) == {1: 2})
check("基本4 誤り P⁻¹KP = k[[1,-1],[-1,2]]", P.inv() * K1 * P == sp.Matrix([[1, -1], [-1, 2]]))
A4 = sp.Matrix([[1, 1], [2 - r4[0], 2 - r4[1]]])
check("基本4 もう一歩 基準振動の形を列に並べると M も K も対角になる", zero((A4.T * A4)[0, 1]) and zero((A4.T * K1 * A4)[0, 1]))
Us = k / 2 * (x1 + 2 * m * g / k) ** 2 + k / 2 * (x2 - x1 + m * g / k) ** 2 - m * g * (x1 + x2)
check("基本4 問題文 重力はつり合いの伸びと打ち消し合う（U の1次の項が消える）", zero(sp.expand(Us - k * Uq) - sp.expand(Us - k * Uq).subs({x1: 0, x2: 0})))

# ── 基本5　炭素だけを重くすると、どの振動数が変わるか ─────────────


def co2(m1, m2):
    """伸び縮みの角振動数の2乗（k=1）と形、曲がる振動の角振動数の2乗（κ/ℓ²=1）を、行列から数値で"""
    Mi = np.diag([1 / np.sqrt(m1), 1 / np.sqrt(m2), 1 / np.sqrt(m1)])
    Ks = np.array([[1, -1, 0], [-1, 2, -1], [0, -1, 1.0]])
    v = np.array([1, -2, 1.0])
    w_, V = np.linalg.eigh(Mi @ Ks @ Mi)
    wb = np.linalg.eigvalsh(Mi @ np.outer(v, v) @ Mi)[-1]
    return w_[1], w_[2], wb, (Mi @ V)


A12, A13, B18 = co2(16, 12), co2(16, 13), co2(18, 12)
check("基本5 与えた式 ω_s²=k/m1、ω_a²=(k/m1)(1+2m1/m2)、ω_b²=(2κ/m1ℓ²)(1+2m1/m2)", close(A12[0], 1 / 16) and close(A12[1], (1 + 32 / 12) / 16) and close(A12[2], 2 / 16 * (1 + 32 / 12)))
va = A12[3][:, 2] / A12[3][0, 2]
check("基本5 与えた形 a：(1, -2m1/m2, 1) = (1, -8/3, 1)", np.allclose(va, [1, -8 / 3, 1]))
ra = sp.sqrt(sp.Rational(135, 143))
check("基本5(1) s は1倍、a と b は √(135/143) ≈ 0.972 倍", close(A13[0], A12[0]) and close(np.sqrt(A13[1] / A12[1]), ra) and close(np.sqrt(A13[2] / A12[2]), ra) and shown(ra, "0.972"))
check("基本5(1) かっこの値 44/12、45/13、4/143 ≈ 0.028", sp.Rational(45, 13) / sp.Rational(44, 12) == sp.Rational(135, 143) and shown(sp.Rational(4, 143), "0.028") and shown(1 - sp.Rational(4, 143), "0.972"))
check("基本5(2) 7.04→6.84、2.00→1.94（×10^13 Hz。0.972 を使っても、平方根を使っても）", all(shown(7.04 * f, "6.84") and shown(2.00 * f, "1.94") for f in (0.972, float(ra))))
check("基本5(2) 与えた 6.85 とのずれ およそ 0.1%", shown((6.85 - 7.04 * float(ra)) / 6.85 * 100, "0.1") and shown(0.01 / 6.85 * 100, "0.1"))
check("基本5(3) O を18にすると s は √(8/9) = 2√2/3 ≈ 0.943、a は √(32/33) ≈ 0.985", close(np.sqrt(B18[0] / A12[0]), sp.sqrt(sp.Rational(8, 9))) and close(np.sqrt(B18[1] / A12[1]), sp.sqrt(sp.Rational(32, 33))) and shown(sp.sqrt(8) / 3, "0.943") and shown(2 * 1.414 / 3, "0.943") and shown(sp.sqrt(sp.Rational(32, 33)), "0.985") and shown(1 - sp.Rational(1, 66), "0.985"))
check("基本5 確かめ 0.972² ≈ 0.9448、135/143 ≈ 0.9441", shown(0.972**2, "0.9448") and shown(sp.Rational(135, 143), "0.9441"))
big = co2(16, 1e9)
check("基本5 極限 C が限りなく重いと ω_a = ω_s", close(big[1], big[0], 1e-6))
wr = 7.04 * np.sqrt(12 / 13)
check("基本5 誤り √(12/13) ≈ 0.961、6.77（与えた値と1%をこえてずれる）", shown(np.sqrt(12 / 13), "0.961") and shown(7.04 * 0.961, "6.77") and (6.85 - wr) / 6.85 > 0.01)
share = 12 * (8 / 3) ** 2 / (12 * (8 / 3) ** 2 + 2 * 16)
check("基本5 もう一歩 C の受けもつ運動エネルギーの割合 8/11、(1/2)(1/12)(8/11) ≈ 0.030", close(share, 8 / 11) and shown(sp.Rational(8, 264), "0.030"))
e_ = 1e-6
check("基本5 もう一歩 小さな変化では、下がる割合 = 質量の割合の半分 × 運動エネルギーの割合", close((1 - np.sqrt(co2(16, 12 * (1 + e_))[1] / A12[1])) / e_, share / 2, 1e-4))

# ── 基本6　2つの 90° 回転は、1つの回転にまとまる ────────────────


def Rz(q):
    return sp.Matrix([[sp.cos(q), -sp.sin(q), 0], [sp.sin(q), sp.cos(q), 0], [0, 0, 1]])


def Rx(q):
    return sp.Matrix([[1, 0, 0], [0, sp.cos(q), -sp.sin(q)], [0, sp.sin(q), sp.cos(q)]])


h90 = sp.pi / 2
RZ, RX = Rz(h90), Rx(h90)
vec = sp.Matrix(sp.symbols("x y z"))
check("基本6 規則 Rz:(x,y,z)→(-y,x,z)、Rx:(x,y,z)→(x,-z,y)", RZ * vec == sp.Matrix([-vec[1], vec[0], vec[2]]) and RX * vec == sp.Matrix([vec[0], -vec[2], vec[1]]))
B, A = RX * RZ, RZ * RX
e1, e2, e3 = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
check("基本6(1) 途中の行き先 e1→(0,1,0)→(0,0,1)、e2→(-1,0,0)→(-1,0,0)、e3→(0,0,1)→(0,-1,0)", [list(RZ * e) for e in (e1, e2, e3)] == [[0, 1, 0], [-1, 0, 0], [0, 0, 1]] and [list(B * e) for e in (e1, e2, e3)] == [[0, 0, 1], [-1, 0, 0], [0, -1, 0]])
check("基本6(1) B = [[0,-1,0],[0,0,-1],[1,0,0]]", B == sp.Matrix([[0, -1, 0], [0, 0, -1], [1, 0, 0]]))
nB, nA = sp.Matrix([1, -1, 1]), sp.Matrix([1, 1, 1])


def axis_rot(n, q):
    """単位ベクトル n のまわりに角 q（右ねじの向き）回す行列（ロドリゲスの式）"""
    n = n / n.norm()
    C = sp.Matrix([[0, -n[2], n[1]], [n[2], 0, -n[0]], [-n[1], n[0], 0]])
    return sp.simplify(sp.eye(3) + sp.sin(q) * C + (1 - sp.cos(q)) * C * C)


check("基本6(2) B は (1,-1,1) のまわりの右ねじの向きの 120° 回転そのもの", axis_rot(nB, 2 * sp.pi / 3) == B)
check("基本6(3) A は (1,1,1) のまわりの右ねじの向きの 120° 回転そのもの", axis_rot(nA, 2 * sp.pi / 3) == A)
check("基本6(2) トレースは軸によらず 1+2cosα、B と A では0", zero(axis_rot(sp.Matrix([1, 2, 2]), beta).trace() - 1 - 2 * sp.cos(beta)) and B.trace() == 0 and A.trace() == 0)
check("基本6(2) v×Bv = (1,0,0)", list(e3.cross(B * e3)) == [1, 0, 0])
check("基本6(3) A = Rz B Rzᵀ、Rz(1,-1,1) = (1,1,1)", A == RZ * B * RZ.T and RZ * nB == nA)
check("基本6(4) オイラー角 (0,90°,90°)", Rz(0) * Rx(h90) * Rz(h90) == B)
check("基本6 確かめ B³ = I、e_x→e_z→-e_y→e_x。A は x→y→z→x", B**3 == sp.eye(3) and B * e1 == e3 and B * e3 == -e2 and B * (-e2) == e1 and A * e1 == e2 and A * e2 == e3 and A * e3 == e1)
check("基本6 誤り B² e1 = (0,-1,0)（180° ではない）", list(B * B * e1) == [0, -1, 0])
Rg, Sg = Rx(sp.Rational(7, 10)) * Rz(sp.Rational(2, 5)), Rz(sp.Rational(11, 10)) * Rx(sp.Rational(3, 10))
check("基本6 もう一歩 SR = S(RS)Sᵀ、トレースは同じ", sp.N((Sg * Rg - Sg * (Rg * Sg) * Sg.T).norm()) < 1e-12 and abs(sp.N((Sg * Rg).trace() - (Rg * Sg).trace())) < 1e-12)

# ── 基本7　3つの主慣性モーメントに、何でも選べるか ──────────────
ms = sp.symbols("m1:4", positive=True)
xs = [sp.symbols(f"r{i}_1:4", real=True) for i in range(3)]
I1 = sum(mm * (r[1] ** 2 + r[2] ** 2) for mm, r in zip(ms, xs))
I2 = sum(mm * (r[2] ** 2 + r[0] ** 2) for mm, r in zip(ms, xs))
I3 = sum(mm * (r[0] ** 2 + r[1] ** 2) for mm, r in zip(ms, xs))
check("基本7(1) I1+I2-I3 = 2Σm x3²", zero(I1 + I2 - I3 - 2 * sum(mm * r[2] ** 2 for mm, r in zip(ms, xs))))


def inertia(pts):
    J = np.zeros((3, 3))
    for mm, r_ in pts:
        r_ = np.array(r_, float)
        J += mm * (r_ @ r_ * np.eye(3) - np.outer(r_, r_))
    return J


def six(a2, b2, c2, mm=1.0):
    a_, b_, c_ = np.sqrt([a2, b2, c2])
    return inertia([(mm, q) for q in ((a_, 0, 0), (-a_, 0, 0), (0, b_, 0), (0, -b_, 0), (0, 0, c_), (0, 0, -c_))])


def abc(I_, mm=1.0):
    return tuple((sum(I_) - 2 * q) / (4 * mm) for q in I_)


check("基本7(3) 5:3:1 → 2:3:4（6点の直接の和。対角でない成分は0）", np.allclose(six(5, 3, 1), 2 * np.diag([4, 6, 8])))
check("基本7(3) 逆に解いた式：2:3:4 → 5:3:1、1:2:3 → 4:2:0、1:1:3 → c² が負", np.allclose(np.array(abc((2, 3, 4))) * 4, [5, 3, 1]) and np.allclose(np.array(abc((1, 2, 3))) * 4, [4, 2, 0]) and abc((1, 1, 3))[2] < 0)
rng = np.random.default_rng(13)
good = True
for _ in range(300):
    pts = rng.normal(size=(4, 3))
    ev_ = np.linalg.eigvalsh(inertia([(w_, p) for w_, p in zip(rng.random(4), pts)]))
    q = abc(ev_)
    good &= ev_[0] + ev_[1] >= ev_[2] - 1e-12 and min(q) >= -1e-12 and np.allclose(np.diag(six(*np.maximum(q, 0))), ev_)
check("基本7(1)(3) 乱数の物体300個：条件を満たし、同じ値の6点の物体が作れる", good)
flat = np.linalg.eigvalsh(inertia([(1, (0.3, 0.2, 0)), (2, (-0.5, 0.1, 0)), (0.7, (0.2, -0.9, 0))]))
check("基本7(1) 平たい物体では、ちょうど等しい", close(flat[0] + flat[1], flat[2]))
off = inertia([(1, q) for q in ((5**0.5, 0, 0.5**0.5), (-(5**0.5), 0, 0.5**0.5), (0, 3**0.5, 0.5**0.5), (0, -(3**0.5), 0.5**0.5))])
check("基本7 問題文 原点を重心にとらないと、平たい物体（z = 1/√2 の4点）でも 2:3:4 になってしまう", np.allclose(off, 4 * np.diag([2, 3, 4])))
check("基本7 誤り a²:b²:c² = 2:3:4 → 7:6:5", np.allclose(np.diag(six(2, 3, 4)) / 2, [7, 6, 5]))
check("基本7 極限 a=b=c なら3つとも等しい", np.allclose(np.diag(six(1, 1, 1)), [4, 4, 4]))

# ── 基本8　車輪のバランス ───────────────────────────────
mu, R_, h_, w = 0.020, 0.20, 0.10, 100.0


def cm(pts):
    return sum(mm * np.array(r_, float) for mm, r_ in pts)


p1 = [(mu, (R_, 0, h_)), (mu, (-R_, 0, -h_))]
J = inertia(p1)
check("基本8(1) 重心は O、I_xz = -2μRh、I_yz = 0", np.allclose(cm(p1), 0) and close(J[0, 2], -2 * mu * R_ * h_) and J[1, 2] == 0)
om = np.array([0, 0, w])
Nq = np.cross(om, J @ om)
check("基本8(2) N = (0, -2μRhω², 0)、大きさ 8.0 N·m", np.allclose(Nq, [0, -2 * mu * R_ * h_ * w**2, 0]) and close(np.linalg.norm(Nq), 8.0))
# 数値：慣性系で2つの質量の角運動量を時刻で微分する


def Lspace(tt):
    c_, s_n = np.cos(w * tt), np.sin(w * tt)
    Rm = np.array([[c_, -s_n, 0], [s_n, c_, 0], [0, 0, 1]])
    return sum(mm * np.cross(Rm @ np.array(r_, float), np.cross(om, Rm @ np.array(r_, float))) for mm, r_ in p1)


dt = 1e-7
check("基本8(2) 数値：慣性系で dL/dt を差分で求めても 8.0 N·m", np.allclose((Lspace(dt) - Lspace(-dt)) / (2 * dt), Nq, atol=1e-5))
check("基本8 確かめ 向心力 40 N × 0.20 m = 8.0 N·m", close(mu * R_ * w**2, 40) and close(40 * 2 * h_, 8.0))
p0 = [(mu, (R_, 0, h_))]
N0 = np.cross(om, inertia(p0) @ om)
F0, F1 = (np.linalg.norm(np.cross(om, np.cross(om, cm(q)))) for q in (p0, p1))
check("基本8(2) 貼る前：力 μRω² = 40 N、I_xz = -μRh、トルク μRhω² = 4.0 N·m。(1) の車輪：力は0、トルクはその2倍", close(F0, 40) and F1 == 0 and close(inertia(p0)[0, 2], -mu * R_ * h_) and np.allclose(N0, [0, -4.0, 0]) and np.allclose(Nq, 2 * N0))
p3 = [(mu, (R_, 0, h_ / 2)), (0.75 * mu, (-R_, 0, h_)), (0.25 * mu, (-R_, 0, -h_))]
J3 = inertia(p3)
check("基本8(3) p = 3μ/4、q = μ/4 で、重心の x、y と I_xz、I_yz が0", np.allclose(cm(p3)[:2], 0) and close(J3[0, 2], 0) and close(J3[1, 2], 0))
pp, qq, mus = sp.symbols("p q mu", positive=True)
check("基本8(3) 連立方程式 p+q=μ、p-q=μ/2 の解", sp.solve([pp + qq - mus, pp - qq - mus / 2], [pp, qq]) == {pp: 3 * mus / 4, qq: mus / 4})
out = inertia([(mu, (R_, 0, h_ / 2)), (mu, (-R_, 0, h_))])[0, 2] / (mu * R_ * h_)
inn = inertia([(mu, (R_, 0, h_ / 2)), (mu, (-R_, 0, -h_))])[0, 2] / (mu * R_ * h_)
check("基本8 誤り 外側だけなら I_xz = μRh/2、内側だけなら -3μRh/2", close(out, 0.5) and close(inn, -1.5))
good = True
for _ in range(50):
    pts = [(mm, (R_ * np.cos(q), R_ * np.sin(q), z_)) for mm, q, z_ in zip(rng.random(4) * 0.02, rng.random(4) * 6.283, (rng.random(4) * 2 - 1) * h_)]
    S1, S2 = cm(pts)[:2], sum(mm * r_[2] * np.array(r_[:2]) for mm, r_ in pts)
    o_, i_ = -(S1 + S2 / h_) / 2, -(S1 - S2 / h_) / 2
    add = pts + [(np.linalg.norm(o_) / R_, (*(R_ * o_ / np.linalg.norm(o_)), h_)), (np.linalg.norm(i_) / R_, (*(R_ * i_ / np.linalg.norm(i_)), -h_))]
    Jt = inertia(add)
    good &= np.allclose(cm(add)[:2], 0, atol=1e-12) and abs(Jt[0, 2]) < 1e-12 and abs(Jt[1, 2]) < 1e-12
check("基本8 もう一歩 どんな偏りも、2つの縁の1つずつのおもりで直せる（乱数50通り）", good)
gx = np.array([-9.8, 0, 0])
check("基本8(4) 重力の車軸のまわりのトルク：貼る前は0でない向きがあり、(1) ではどの向きでも0",
      all(abs(sum(np.cross(r_, mm * (np.array([[np.cos(q), np.sin(q), 0], [-np.sin(q), np.cos(q), 0], [0, 0, 1]]) @ gx)) for mm, r_ in p1)[2]) < 1e-15 for q in np.linspace(0, 6, 13))
      and abs(np.cross(p1[0][1], p1[0][0] * np.array([0, -9.8, 0]))[2]) > 1e-3)

# ── 基本9　細長い人工衛星が、横倒しに回るまで ──────────────────
aa, bb = sp.symbols("a b", positive=True)
Il, Iy = aa**2 / 2, aa**2 / 4 + bb**2 / 12
rr, ph_, zz = sp.symbols("r phi z", real=True)
rho = 1 / (sp.pi * aa**2 * bb)
cyl = lambda f: sp.integrate(f * rho * rr, (rr, 0, aa), (ph_, 0, 2 * sp.pi), (zz, -bb / 2, bb / 2))
check("基本9 与えた慣性モーメント（円柱の積分）", zero(cyl(rr**2) - Il) and zero(cyl(rr**2 * sp.sin(ph_) ** 2 + zz**2) - Iy))
good = True
for _ in range(200):
    I_, L_ = rng.random(3) + 0.1, rng.normal(size=3)
    good &= 0.5 * np.sum(L_**2 / I_) >= L_ @ L_ / (2 * I_.max()) - 1e-12
check("基本9(1) T >= |L|²/(2 I_max)（乱数200通り。最大の軸の向きで等しい）", good and close(0.5 * 4 / 3.0, 4 / (2 * 3.0)))
rat = sp.simplify(Il / Iy)
val = rat.subs({aa: sp.Rational(1, 10), bb: 2})
check("基本9(2) ω'/ω = 6a²/(3a²+b²) = 6/403 ≈ 0.0149", zero(rat - 6 * aa**2 / (3 * aa**2 + bb**2)) and val == sp.Rational(6, 403) and shown(val, "0.0149"))
check("基本9(2) 毎分 8.9 回転、熱になる割合 98.5%（0.9851）", shown(600 * val, "8.9") and shown(600 * 0.0149, "8.9") and shown((1 - val) * 100, "98.5") and shown(1 - 0.0149, "0.9851"))
check("基本9(3) b < √3 a、√3 ≈ 1.7", zero(Il - Iy - (3 * aa**2 - bb**2) / 12) and shown(sp.sqrt(3), "1.7"))
check("基本9 極限 b = √3 a で比は1", zero(rat.subs(bb, sp.sqrt(3) * aa) - 1))
check("基本9 確かめ 403/6 ≈ 67 倍、誤り 67×0.0149² ≈ 0.0149", shown(sp.Rational(403, 6), "67") and shown(67 * 0.0149**2, "0.0149"))
be = np.linspace(0, np.pi / 2, 200)
Tb = np.cos(be) ** 2 / 0.005 + np.sin(be) ** 2 / (0.0025 + 4 / 12)
check("基本9 もう一歩 T は β = 0 から 90° まで減り続ける", np.all(np.diff(Tb) < 0))

# ── 基本10　軸が水平のこま ────────────────────────────────
Ia, Ic, D, pf, ps, w3 = sp.symbols("I_1 I_3 D p_phi p_psi omega_3", positive=True)
q, uu = sp.symbols("q u", real=True)
f_, p_ = sp.Function("phi")(t), sp.Function("psi")(t)
Lt = Ia / 2 * (d(th) ** 2 + d(f_) ** 2 * sp.sin(th) ** 2) + Ic / 2 * (d(p_) + d(f_) * sp.cos(th)) ** 2 - D * sp.cos(th)
om3 = d(p_) + d(f_) * sp.cos(th)
check("基本10 与えた θ の運動方程式", zero(d(sp.diff(Lt, d(th))) - sp.diff(Lt, th) - (Ia * d(th, 2) - Ia * d(f_) ** 2 * sp.sin(th) * sp.cos(th) + Ic * om3 * d(f_) * sp.sin(th) - D * sp.sin(th))))
check("基本10 与えた p_ψ、p_φ", zero(sp.diff(Lt, d(p_)) - Ic * om3) and zero(sp.diff(Lt, d(f_)) - (Ia * d(f_) * sp.sin(th) ** 2 + Ic * om3 * sp.cos(th))))
Ueff = (pf - ps * sp.cos(q)) ** 2 / (2 * Ia * sp.sin(q) ** 2) + D * sp.cos(q)
fd = sp.symbols("fd", real=True)
quad = Ia * sp.cos(q) * fd**2 - Ic * w3 * fd + D
check("基本10(1) θ=90° では1次方程式で φ' = Mgd/(I3ω3)", sp.solve(quad.subs(q, sp.pi / 2), fd) == [D / (Ic * w3)])
fast = (Ic * w3 + sp.sqrt(Ic**2 * w3**2 - 4 * Ia * D * sp.cos(q))) / (2 * Ia * sp.cos(q))
check("基本10(1) 速いほうの解と、θ0 → 90° で限りなく大きくなること", zero(sp.simplify(quad.subs(fd, fast))) and sp.limit(fast.subs({Ia: 1, Ic: 1, w3: 1, D: 1}), q, sp.pi / 2, "-") == sp.oo)
slow = (Ic * w3 - sp.sqrt(Ic**2 * w3**2 - 4 * Ia * D * sp.cos(q))) / (2 * Ia * sp.cos(q))
check("基本10(1) 遅いほうの解は θ0 → 90° で Mgd/(I3ω3) に近づく", zero(sp.limit(slow.subs({Ia: 2, Ic: 3, w3: 5, D: 7}), q, sp.pi / 2, "-") - sp.Rational(7, 15)))
ser = sp.series(Ueff.subs(q, sp.pi / 2 + uu), uu, 0, 3).removeO()
check("基本10(2) U_eff の展開（0次・1次・2次の係数）", zero(ser - (pf**2 / (2 * Ia) + (pf * ps / Ia - D) * uu + (pf**2 + ps**2) / (2 * Ia) * uu**2)))
M_n, d_n, I3n, I1n, w3n, g_n = 1.0, 0.10, 4.9e-3, 1.25e-2, 100.0, 9.8
Dn, psn = M_n * g_n * d_n, I3n * w3n
fdn = Dn / psn
pfn = I1n * fdn
wn = np.hypot(pfn, psn) / I1n
check("基本10(3) Mgd = 0.98、p_ψ = 0.49、φ' = 2.0、p_φ = 0.025", close(Dn, 0.98) and close(psn, 0.49) and close(fdn, 2.0) and close(pfn, 0.025))
check("基本10(3) 章動 ≈ 39 rad/s、1周に ≈ 20 回、1周は約3秒、p_φ/p_ψ ≈ 1/20", shown(wn, "39") and shown(wn / fdn, "20") and shown(39 / 2.0, "20") and shown(np.hypot(pfn, psn), "0.49") and shown(2 * np.pi / fdn, "3") and shown(psn / pfn, "20") and 350 < (psn / pfn) ** 2 < 450)
# 数値：θ = 90° から少しずらして、θ と φ の運動方程式をそのまま追う（p_φ、p_ψ は一定）


def top(tt, z):
    th_, vt = z[0], z[1]
    f1 = (pfn - psn * np.cos(th_)) / (I1n * np.sin(th_) ** 2)
    return [vt, (I1n * f1**2 * np.sin(th_) * np.cos(th_) - psn * f1 * np.sin(th_) + Dn * np.sin(th_)) / I1n, f1]


ev10 = lambda tt, z: z[0] - np.pi / 2
ev10.direction = 1
s10 = solve_ivp(top, (0, 2 * np.pi / fdn), [np.pi / 2 + 1e-3, 0, 0], events=ev10, rtol=1e-11, atol=1e-13)
per = np.diff(s10.t_events[0])
check("基本10(2)(3) 数値：小さな揺れの角振動数は √(p_φ²+p_ψ²)/I1、歳差1周に19〜20回", close(2 * np.pi / per.mean(), wn, 1e-4) and len(s10.t_events[0]) in (19, 20) and np.abs(s10.y[0] - np.pi / 2).max() < 1.01e-3)
check("基本10 極限 g=0 では p_φ=0 で I3ω3/I1", zero(sp.sqrt(ps**2) / Ia - ps / Ia))
fc = sp.symbols("f_c", positive=True)
lin = sp.series((Ia * fc**2 * sp.sin(q) * sp.cos(q) - Ic * w3 * fc * sp.sin(q) + D * sp.sin(q)).subs(q, sp.pi / 2 + uu), uu, 0, 2).removeO().subs(D, Ic * w3 * fc)
check("基本10 誤り φ' を一定とみなすと角振動数は φ' と同じ（2.0 rad/s）", zero(lin + Ia * fc**2 * uu))
# 確かめ：角運動量の水平な成分の変わる割合
check("基本10 確かめ I3ω3 φ' = Mgd（角運動量の水平な成分の変わる割合 = 重力のトルク）", close(psn * fdn, Dn))
L0 = sp.symbols("L0", positive=True)
U0f = Ueff.subs({D: 0, pf: L0, ps: L0 * sp.cos(beta)})  # 重力なし、z 軸を L の向きにとり、軸の傾きを β とする
check("基本10 もう一歩 重力がないとき、軸は L のまわりを傾き一定で |L|/I1 の速さで回る", zero(sp.diff(U0f, q).subs(q, beta)) and zero((L0 - L0 * sp.cos(beta) ** 2) / (Ia * sp.sin(beta) ** 2) - L0 / Ia))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
