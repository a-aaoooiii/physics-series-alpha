#!/usr/bin/env python3
"""第18巻「静電場Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v18/checks/check_v18.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import warnings

import numpy as np
import sympy as sp
from scipy.integrate import quad, dblquad, IntegrationWarning

warnings.simplefilter("ignore", IntegrationWarning)

x, y, z = sp.symbols("x y z", real=True)
r, s, th = sp.symbols("r s theta", positive=True)
a, b, c_, d, R, L, q, Q, Q1, Q2, sig, eps0, E0, A = sp.symbols("a b c d R L q Q Q_1 Q_2 sigma epsilon_0 E_0 A", positive=True)
Rat = sp.Rational
pi = sp.pi
ok_all = True
K = 8.99e9
EPS0 = 8.85e-12


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(u, v, tol):
    return abs(float(u) - float(v)) <= tol


def rel(u, v, tol):
    return abs(float(u) - float(v)) <= tol * abs(float(v))


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


# ── 第1節 ─────────────────────────────────────────
print("第1節")
check("定理の確かめ：導体球 σ/ε0 = Q/(4πε0R²)", zz((Q / (4 * pi * R**2)) / eps0 - Q / (4 * pi * eps0 * R**2)))
R1_, R2_ = sp.symbols("R_1 R_2", positive=True)
Q1s, Q2s = sp.symbols("Q1s Q2s", positive=True)
sol = sp.solve([sp.Eq(Q1s / R1_, Q2s / R2_)], [Q1s])
check("例題 2つの球：Q1/Q2 = R1/R2、σ1/σ2 = R2/R1", zz(sol[Q1s] / Q2s - R1_ / R2_) and zz(((R1_ / R2_) * Q2s / R1_**2) / (Q2s / R2_**2) - R2_ / R1_))
phi2 = (Q1 + Q2) / (4 * pi * eps0 * c_)
phi1 = phi2 + sp.integrate(Q1 / (4 * pi * eps0 * r**2), (r, a, b))
check("1.1 (3)：φ1 = φ2 + (Q1/4πε0)(1/a − 1/b)", zz(phi1 - phi2 - Q1 / (4 * pi * eps0) * (1 / a - 1 / b)))
_Q1, _Q2 = sp.symbols("Q_1 Q_2")
_s12 = sp.solve([sp.Eq(_Q1 / 1, _Q2 / 10), sp.Eq(_Q1 + _Q2, 11)], [_Q1, _Q2])
check("1.2 (1)：Q1/R1 = Q2/R2、Q1 + Q2 = 11 nC を解いて 1.0 nC と 10 nC", zz(_s12[_Q1] - 1) and zz(_s12[_Q2] - 10))
E1v = K * 1.0e-9 / 0.010**2
E2v = K * 10e-9 / 0.10**2
check("1.2 (2)：9.0e4 V/m と 9.0e3 V/m、比 10", close(E1v / 1e4, 8.99, 0.01) and close(E2v / 1e3, 8.99, 0.01) and close(E1v / E2v, 10, 1e-9))

# ── 第2節 ─────────────────────────────────────────
print("第2節")
check("ステップ2：地球 4πε0R ≈ 7.1e-4 F", close(4 * math.pi * EPS0 * 6.37e6 / 1e-4, 7.08, 0.02))
check("例題 平行板：8.9e-11 F", close(EPS0 * 0.010 / 0.0010 / 1e-11, 8.85, 0.01))
Vs = sp.integrate(Q / (4 * pi * eps0 * r**2), (r, a, b))
check("例題 同心球：C = 4πε0ab/(b−a)、b→∞ で 4πε0a", zz(Q / Vs - 4 * pi * eps0 * a * b / (b - a)) and zz(sp.limit(4 * pi * eps0 * a * b / (b - a), b, sp.oo) - 4 * pi * eps0 * a))
dd = sp.symbols("dd", positive=True)
check("2.1 (1)：d ≪ a で ε0·4πa²/d", zz(sp.limit((4 * pi * eps0 * a * (a + dd) / dd) * dd, dd, 0) - 4 * pi * eps0 * a**2))
check("2.1 (2)：1.1e-11 F", close(4 * math.pi * EPS0 * 0.05 * 0.10 / 0.05 / 1e-11, 1.11, 0.01))
lam_, ell_ = sp.symbols("lambda ell", positive=True)
Vc = sp.integrate(lam_ / (2 * pi * eps0 * s), (s, a, b))
check("2.2 (1)：C = 2πε0ℓ/ln(b/a)", zz(sp.simplify((lam_ * ell_ / Vc) - 2 * pi * eps0 * ell_ / sp.log(b / a))) or close(((lam_ * ell_ / Vc) - 2 * pi * eps0 * ell_ / sp.log(b / a)).subs({lam_: 1.3, ell_: 2.0, eps0: 0.7, a: 0.4, b: 1.9}), 0, 1e-12))
check("2.2 (2)：4.0e-11 F/m", close(2 * math.pi * EPS0 / math.log(4.0) / 1e-11, 4.01, 0.01))
Cs = 1 / (1 / 2.0 + 1 / 3.0)
check("2.3：並列 5.0 μF、直列 1.2 μF、12 μC、6.0 V と 4.0 V", close(Cs, 1.2, 1e-12) and close(Cs * 10, 12.0, 1e-12) and close(12 / 2.0, 6.0, 1e-12) and close(12 / 3.0, 4.0, 1e-12))

# ── 第3節 ─────────────────────────────────────────
print("第3節")
check("例題 正三角形：U = −q²/(4πε0 a)", zz((q * q - q * q - q * q) / (4 * pi * eps0 * a) + q**2 / (4 * pi * eps0 * a)))
rhoU = 3 * Q / (4 * pi * R**3)
phi_in = Q * (3 * R**2 - r**2) / (8 * pi * eps0 * R**3)
U1 = Rat(1, 2) * sp.integrate(rhoU * phi_in * 4 * pi * r**2, (r, 0, R))
check("例題 一様な球：(1/2)∫ρφ dV = 3Q²/(20πε0R)", zz(U1 - 3 * Q**2 / (20 * pi * eps0 * R)))
check("例題 一様な球：∫(3R²−r²)r² dr = 4R⁵/5", zz(sp.integrate((3 * R**2 - r**2) * r**2, (r, 0, R)) - 4 * R**5 / 5))
Uin = sp.integrate(eps0 / 2 * (Q * r / (4 * pi * eps0 * R**3)) ** 2 * 4 * pi * r**2, (r, 0, R))
Uout = sp.integrate(eps0 / 2 * (Q / (4 * pi * eps0 * r**2)) ** 2 * 4 * pi * r**2, (r, R, sp.oo))
check("例題（電場から）：中 Q²/(40πε0R)、外 Q²/(8πε0R)、合計 3Q²/(20πε0R)、外が 5/6", zz(Uin - Q**2 / (40 * pi * eps0 * R)) and zz(Uout - Q**2 / (8 * pi * eps0 * R)) and zz(Uin + Uout - U1) and zz(Uout / (Uin + Uout) - Rat(5, 6)))
ph_ = sp.Function("phi")(x, y, z)
Ev = [-sp.diff(ph_, v_) for v_ in (x, y, z)]
lhs = ph_ * sum(sp.diff(Ev[i], v_) for i, v_ in enumerate((x, y, z)))
rhs = sum(sp.diff(ph_ * Ev[i], v_) for i, v_ in enumerate((x, y, z))) + sum(e_**2 for e_ in Ev)
check("ステップ3：φ div E = div(φE) + E²（E = −∇φ）", zz(lhs - rhs))
Vv = sp.symbols("V", positive=True)
Cpp = eps0 * A / d
check("ステップ5：平行板 (ε0/2)(V/d)²Ad = CV²/2", zz(eps0 / 2 * (Vv / d) ** 2 * A * d - Cpp * Vv**2 / 2))
check("3.1：U = (q²/4πε0a)(4 + √2)", zz(q**2 / (4 * pi * eps0) * (4 / a + 2 / (sp.sqrt(2) * a)) - q**2 / (4 * pi * eps0 * a) * (4 + sp.sqrt(2))))
check("3.1 数値：6組の和", close(sum(1 / math.dist(p1, p2) for i, p1 in enumerate([(0, 0), (1, 0), (1, 1), (0, 1)]) for p2 in [(0, 0), (1, 0), (1, 1), (0, 1)][i + 1:]), 4 + math.sqrt(2), 1e-12))
check("3.2：Q²/(8πε0R)（2つの方法）", zz(Rat(1, 2) * Q * Q / (4 * pi * eps0 * R) - Q**2 / (8 * pi * eps0 * R)) and zz(Uout - Q**2 / (8 * pi * eps0 * R)))
Cv = EPS0 * 0.010 / 0.0010
check("3.3：U = 4.4e-7 J、u = 4.4e-2 J/m³、u·Ad = U", close(0.5 * Cv * 100**2 / 1e-7, 4.43, 0.01) and close(EPS0 / 2 * (1e5) ** 2 / 1e-2, 4.43, 0.01) and close(EPS0 / 2 * (1e5) ** 2 * 1e-5, 0.5 * Cv * 100**2, 1e-15))

# ── 第4節 ─────────────────────────────────────────
print("第4節")
Eo = sp.symbols("E_o")
sol_out = sp.solve(sp.Eq(Eo + sig / (2 * eps0), sig / eps0), Eo)[0]
sol_in = sp.solve(sp.Eq(Eo - sig / (2 * eps0), 0), Eo)[0]
check("ステップ1：外の式と中の式をそれぞれ解くと E_o = σ/(2ε0)（外 σ/ε0 と中 0 の平均）", zz(sol_out - sig / (2 * eps0)) and zz(sol_in - sig / (2 * eps0)) and zz(sol_out - (sig / eps0 + 0) / 2))
check("ステップ2：σ²/(2ε0) = (ε0/2)(σ/ε0)²", zz(sig**2 / (2 * eps0) - eps0 / 2 * (sig / eps0) ** 2))
xx = sp.symbols("x", positive=True)
UQ = Q**2 * xx / (2 * eps0 * A)
check("ステップ3：F = −∂U/∂x = −Q²/(2ε0A)", zz(-sp.diff(UQ, xx) + Q**2 / (2 * eps0 * A)))
Vv = sp.symbols("V", positive=True)
UV = eps0 * A * Vv**2 / (2 * xx)
check("ステップ4：F = +∂U/∂x = −ε0AV²/(2x²) = −Q²/(2ε0A)（Q = ε0AV/x）", zz(sp.diff(UV, xx) + eps0 * A * Vv**2 / (2 * xx**2)) and zz((eps0 * A * Vv**2 / (2 * xx**2)) - (eps0 * A * Vv / xx) ** 2 / (2 * eps0 * A)))
Cx = eps0 * A / xx
check("ステップ4：電池の仕事 V²dC = 2dU", zz(Vv**2 * sp.diff(Cx, xx) - 2 * sp.diff(Cx * Vv**2 / 2, xx)))
Usp = Q**2 / (8 * pi * eps0 * R)
check("例題 球：−dU/dR/(4πR²) = σ²/(2ε0) = Q²/(32π²ε0R⁴)", zz(-sp.diff(Usp, R) / (4 * pi * R**2) - Q**2 / (32 * pi**2 * eps0 * R**4)) and zz((Q / (4 * pi * R**2)) ** 2 / (2 * eps0) - Q**2 / (32 * pi**2 * eps0 * R**4)))
F41 = EPS0 * 0.010 * 100**2 / (2 * 1e-6)
check("4.1：F = 4.4e-4 N、f = 4.4e-2 N/m²", close(F41 / 1e-4, 4.43, 0.01) and close(EPS0 / 2 * 1e10 / 1e-2, 4.43, 0.01) and close(F41 / 0.010, EPS0 / 2 * 1e10, 1e-12))
sg42 = 1e-8 / (4 * math.pi * 1e-4)
check("4.2：σ = 8.0e-6 C/m²、f = 3.6 N/m²", close(sg42 / 1e-6, 7.96, 0.01) and close(sg42**2 / (2 * EPS0), 3.58, 0.01))
W1 = UQ.subs(xx, 2 * d) - UQ.subs(xx, d)
Wext = sp.integrate(eps0 * A * Vv**2 / (2 * xx**2), (xx, d, 2 * d))
Wbat = Vv * (eps0 * A * Vv / (2 * d) - eps0 * A * Vv / d)
dU = UV.subs(xx, 2 * d) - UV.subs(xx, d)
check("4.3 (1)：W = Q²d/(2ε0A)", zz(W1 - Q**2 * d / (2 * eps0 * A)))
check("4.3 (2)：W = ε0AV²/(4d)、電池 −ε0AV²/(2d)、ΔU = −ε0AV²/(4d)、W + 電池 = ΔU", zz(Wext - eps0 * A * Vv**2 / (4 * d)) and zz(Wbat + eps0 * A * Vv**2 / (2 * d)) and zz(dU + eps0 * A * Vv**2 / (4 * d)) and zz(Wext + Wbat - dU))

# ── 第5節 ─────────────────────────────────────────
print("第5節")
phi_pl = q / (4 * pi * eps0) * (1 / sp.sqrt(x**2 + y**2 + (z - d) ** 2) - 1 / sp.sqrt(x**2 + y**2 + (z + d) ** 2))
check("ステップ3：z = 0 で φ = 0", zz(phi_pl.subs(z, 0)))
check("ステップ3：z > 0 でラプラス方程式（q の点を除く）", zz(sp.diff(phi_pl, x, 2) + sp.diff(phi_pl, y, 2) + sp.diff(phi_pl, z, 2)))
sig_pl = sp.simplify((-eps0 * sp.diff(phi_pl, z)).subs(z, 0).subs(y, 0).subs(x, s))
check("ステップ4：σ = −qd/(2π(s²+d²)^{3/2})", zz(sig_pl + q * d / (2 * pi * (s**2 + d**2) ** Rat(3, 2))))
check("ステップ4：∂/∂z の2つの式（z = 0 で ±d/(s²+d²)^{3/2}）", zz(sp.diff(1 / sp.sqrt(s**2 + (z - d) ** 2), z).subs(z, 0) - d / (s**2 + d**2) ** Rat(3, 2)) and zz(sp.diff(1 / sp.sqrt(s**2 + (z + d) ** 2), z).subs(z, 0) + d / (s**2 + d**2) ** Rat(3, 2)))
check("ステップ4：合計 −q", zz(sp.integrate(sig_pl * 2 * pi * s, (s, 0, sp.oo)) + q))
phi_img = -q / (4 * pi * eps0 * sp.sqrt(x**2 + y**2 + (z + d) ** 2))
Fz = sp.simplify(-q * sp.diff(phi_img, z).subs({x: 0, y: 0, z: d}))
check("ステップ5：φ から q 自身の分を除いた残りは像の分", zz(phi_pl - q / (4 * pi * eps0 * sp.sqrt(x**2 + y**2 + (z - d) ** 2)) - phi_img))
check("ステップ5：F = −q²/(4πε0(2d)²) e_z", zz(Fz + q**2 / (4 * pi * eps0 * (2 * d) ** 2)))
k_ = sp.symbols("k", positive=True)
cth = sp.symbols("c")
r1sq = R**2 + a**2 - 2 * a * R * cth
r2sq = R**2 + b**2 - 2 * b * R * cth
sol = sp.solve([sp.Eq(b, k_**2 * a), sp.Eq(R**2 + b**2, k_**2 * (R**2 + a**2))], [b, k_], dict=True)
bs = [sp.simplify(t[b]) for t in sol]
check("ステップ6：解は b = a と b = R²/a", any(zz(v - R**2 / a) for v in bs) and any(zz(v - a) for v in bs))
check("ステップ6：(b − a)(b − R²/a) の展開", zz((b - a) * (b - R**2 / a) - (b**2 - (a + R**2 / a) * b + R**2)))
check("ステップ6：b = R²/a、k = R/a で r2² = k² r1²（どの θ でも）", zz((r2sq - (R / a) ** 2 * r1sq).subs(b, R**2 / a)))
import random
random.seed(5)
okphi = True
for _ in range(6):
    Rv, av, t = 1.0, random.uniform(1.2, 4), random.uniform(0, math.pi)
    bv = Rv**2 / av
    P = (Rv * math.cos(t), Rv * math.sin(t))
    ph = 1 / math.hypot(P[0] - av, P[1]) - (Rv / av) / math.hypot(P[0] - bv, P[1])
    okphi &= abs(ph) < 1e-12
check("定理：球の上で φ = 0（数値、いろいろな a と θ）", okphi)
dd = sp.symbols("delta", positive=True)
check("式を読む：a = R + d で b ≈ R − d、q′ ≈ −q（1次）", zz(sp.series(R**2 / (R + dd), dd, 0, 2).removeO() - (R - dd)) and zz(sp.series(-q * R / (R + dd), dd, 0, 1).removeO() + q))
# 球に現れる電荷の合計（数値）：σ = −ε0 ∂φ/∂r（r = R）
def sig_sphere(t, Rv=1.0, av=2.5, qv=1.0):
    bv = Rv**2 / av
    def ph(rr):
        return qv / math.sqrt(rr**2 + av**2 - 2 * av * rr * math.cos(t)) - (qv * Rv / av) / math.sqrt(rr**2 + bv**2 - 2 * bv * rr * math.cos(t))
    h = 1e-6
    return -(ph(Rv + h) - ph(Rv)) / h / (4 * math.pi)  # ε0 と 4πε0 をまとめて単位をそろえる
tot = quad(lambda t: sig_sphere(t) * 2 * math.pi * math.sin(t), 0, math.pi, limit=200)[0]
check("ステップ7：現れる電荷の合計 = −qR/a（数値、a = 2.5R）", close(tot, -1 / 2.5, 2e-4))
F7 = q * (-q * R / a) / (4 * pi * eps0 * (a - R**2 / a) ** 2)
check("ステップ7：F = −q²Ra/(4πε0(a²−R²)²)", zz(F7 + q**2 * R * a / (4 * pi * eps0 * (a**2 - R**2) ** 2)))
okc = True
for t in (0.3, 1.1, 2.0, 2.9):
    Rv, av = 1.0, 2.5
    bv = Rv**2 / av
    P = (Rv * math.cos(t), Rv * math.sin(t))
    ph = 1 / math.hypot(P[0] - av, P[1]) - (Rv / av) / math.hypot(P[0] - bv, P[1]) + (Rv / av) / Rv
    okc &= abs(ph - 1 / av) < 1e-12
check("例題：電荷0の球のポテンシャルは一定 q/(4πε0a)", okc)
Fn = q / (4 * pi * eps0) * ((-q * R / a) / (a - R**2 / a) ** 2 + (q * R / a) / a**2)
check("例題：F の式", zz(Fn + q**2 * R / (4 * pi * eps0 * a) * (a**2 / (a**2 - R**2) ** 2 - 1 / a**2)))
check("例題：括弧の中は正（a > R）", sp.simplify(a**2 / (a**2 - R**2) ** 2 - 1 / a**2).subs({a: 3, R: 1}) > 0 and zz((a**2 / (a**2 - R**2) ** 2 - 1 / a**2) - (a**4 - (a**2 - R**2) ** 2) / (a**2 * (a**2 - R**2) ** 2)))
# 5.1
ims = [(-a, a, -q), (a, -a, -q), (-a, -a, q), (a, a, q)]
phi_c = sum(qq / sp.sqrt((x - X) ** 2 + (y - Y) ** 2 + z**2) for X, Y, qq in ims)
check("5.1 (1)：x = 0 と y = 0 で φ = 0", zz(phi_c.subs(x, 0)) and zz(phi_c.subs(y, 0)))
Fx = sum(qq * q * (a - X) / ((a - X) ** 2 + (a - Y) ** 2) ** Rat(3, 2) for X, Y, qq in ims[:3]) / (4 * pi * eps0)
Fy = sum(qq * q * (a - Y) / ((a - X) ** 2 + (a - Y) ** 2) ** Rat(3, 2) for X, Y, qq in ims[:3]) / (4 * pi * eps0)
check("5.1 (2)：F_x = F_y = −(2√2−1)/(2√2)·q²/(16πε0a²)", zz(Fx - Fy) and zz(Fx + (2 * sp.sqrt(2) - 1) / (2 * sp.sqrt(2)) * q**2 / (16 * pi * eps0 * a**2)) and zz(Fx - q**2 / (16 * pi * eps0 * a**2) * (-1 + 1 / (2 * sp.sqrt(2)))))
check("5.1 (2)：|F| = (2√2−1)q²/(32πε0a²)", zz(sp.sqrt(2) * (-Fx) - (2 * sp.sqrt(2) - 1) * q**2 / (32 * pi * eps0 * a**2)))
zz_ = sp.symbols("zeta", positive=True)
W52 = sp.integrate(q**2 / (16 * pi * eps0 * zz_**2), (zz_, d, sp.oo))
check("5.2：W = q²/(16πε0d) = (1/2)·q²/(8πε0d)", zz(W52 - q**2 / (16 * pi * eps0 * d)) and zz(2 * W52 - q**2 / (8 * pi * eps0 * d)))
W52n = (1.6e-19) ** 2 / (16 * math.pi * EPS0 * 1.0e-9)
check("5.2：電子 1.0 nm で 5.8e-20 J ≈ 0.36 eV", close(W52n / 1e-20, 5.75, 0.02) and close(W52n / 1.6e-19, 0.36, 0.005))
check("5.3 (1)：b = R/2、q′ = −q/2", zz((R**2 / (2 * R)) - R / 2) and zz(-q * R / (2 * R) + q / 2))
F53 = q * (-q / 2) / (4 * pi * eps0 * (Rat(3, 2) * R) ** 2)
check("5.3 (2)：F = −q²/(18πε0R²)", zz(F53 + q**2 / (18 * pi * eps0 * R**2)) and zz(F53 + Rat(2, 9) * q**2 / (4 * pi * eps0 * R**2)))
F53c = q / (4 * pi * eps0) * ((-q / 2) / (Rat(3, 2) * R) ** 2 + (q / 2) / (2 * R) ** 2)
check("5.3 (3)：F = −(7/72)q²/(4πε0R²) = −7q²/(288πε0R²)、接地の 7/16 倍", zz(F53c + Rat(7, 72) * q**2 / (4 * pi * eps0 * R**2)) and zz(F53c + 7 * q**2 / (288 * pi * eps0 * R**2)) and zz(F53c / F53 - Rat(7, 16)))

# ── 第6節 ─────────────────────────────────────────
print("第6節")
# 平均値の性質（数値）：調和関数の球面平均 = 中心の値
def sphere_avg(f, c, rr, n=60):
    # ガウス-ルジャンドルで θ、等間隔で方位角
    xs, ws = np.polynomial.legendre.leggauss(n)
    tot = 0.0
    for u, w in zip(xs, ws):
        st = math.sqrt(1 - u * u)
        for k in range(2 * n):
            ph = 2 * math.pi * k / (2 * n)
            tot += w * f(c[0] + rr * st * math.cos(ph), c[1] + rr * st * math.sin(ph), c[2] + rr * u)
    return tot * (2 * math.pi / (2 * n)) / (4 * math.pi)
harm = lambda X, Y, Z: X**3 - 3 * X * Y**2 + 2 * Z**2 - X**2 - Y**2 + 0.7 * X * Z
cc = (0.3, -0.2, 0.5)
check("定理：調和関数の球面の平均 = 中心の値（数値、半径 0.4 と 1.3）", close(sphere_avg(harm, cc, 0.4), harm(*cc), 1e-10) and close(sphere_avg(harm, cc, 1.3), harm(*cc), 1e-10))
check("定理で使った関数は調和関数", zz(sp.diff(x**3 - 3 * x * y**2 + 2 * z**2 - x**2 - y**2 + Rat(7, 10) * x * z, x, 2) + sp.diff(x**3 - 3 * x * y**2 + 2 * z**2 - x**2 - y**2 + Rat(7, 10) * x * z, y, 2) + sp.diff(x**3 - 3 * x * y**2 + 2 * z**2 - x**2 - y**2 + Rat(7, 10) * x * z, z, 2)))
check("式を読む：φ = −E0 z の球面平均 = −E0 c_z", close(sphere_avg(lambda X, Y, Z: -2.0 * Z, cc, 0.8), -2.0 * cc[2], 1e-12))
check("式を読む：x² − y² の原点のまわりの平均 0、x² の平均 r²/3", close(sphere_avg(lambda X, Y, Z: X * X - Y * Y, (0, 0, 0), 0.9), 0, 1e-12) and close(sphere_avg(lambda X, Y, Z: X * X, (0, 0, 0), 0.9), 0.81 / 3, 1e-12))
# 例題：2つの等しい電荷のまん中
eps_ = sp.symbols("epsilon")
check("例題：(1+ε)^(-1/2) ≈ 1 − ε/2 + 3ε²/8", zz(sp.series((1 + eps_) ** Rat(-1, 2), eps_, 0, 3).removeO() - (1 - eps_ / 2 + Rat(3, 8) * eps_**2)))
phi2 = Q / (4 * pi * eps0) * (1 / sp.sqrt(x**2 + y**2 + (z - d) ** 2) + 1 / sp.sqrt(x**2 + y**2 + (z + d) ** 2))
tt = sp.symbols("t")
ser = sp.series(phi2.subs({x: tt * x, y: tt * y, z: tt * z}), tt, 0, 3).removeO().subs(tt, 1)
check("例題：φ ≈ (Q/(4πε0d))(2 + (2z² − x² − y²)/d²)", zz(sp.simplify(ser - Q / (4 * pi * eps0 * d) * (2 + (2 * z**2 - x**2 - y**2) / d**2))))
one = 1 + z / d + (2 * z**2 - (x**2 + y**2)) / (2 * d**2)
ser1 = sp.series((1 / sp.sqrt(x**2 + y**2 + (z - d) ** 2)).subs({x: tt * x, y: tt * y, z: tt * z}), tt, 0, 3).removeO().subs(tt, 1)
check("例題：1/√(d²(1+ε)) ≈ (1/d)(1 + z/d + (2z² − s²)/(2d²))", zz(sp.simplify(ser1 - one / d)))
check("例題：2次の部分のラプラシアン 0", zz(sp.diff(2 * z**2 - x**2 - y**2, x, 2) + sp.diff(2 * z**2 - x**2 - y**2, y, 2) + sp.diff(2 * z**2 - x**2 - y**2, z, 2)))
# 格子版：6つのとなりの平均 − φ = (h²/6)∇²φ + (h⁴/72)Σ∂⁴φ
hh = sp.symbols("h", positive=True)
fgen = sp.exp(x) * sp.sin(2 * y) * sp.cos(z) + x**4 * y
nb6 = sum(fgen.subs(v, v + sgn * hh) for v in (x, y, z) for sgn in (1, -1))
lap = sum(sp.diff(fgen, v, 2) for v in (x, y, z))
d4 = sum(sp.diff(fgen, v, 4) for v in (x, y, z))
ser6 = sp.series(nb6 / 6 - fgen, hh, 0, 6).removeO()
check("ステップ5：6つのとなりの平均 − φ = (h²/6)∇²φ + (h⁴/72)Σ∂⁴φ + …", zz(sp.simplify(ser6 - (hh**2 / 6 * lap + hh**4 / 72 * d4))))
f2d = sp.exp(x) * sp.cos(y)
nb6_2 = sum(f2d.subs(v, v + sgn * hh) for v in (x, y, z) for sgn in (1, -1))
nb4_2 = sum(f2d.subs(v, v + sgn * hh) for v in (x, y) for sgn in (1, -1))
check("ステップ5：z によらないとき 6つの和 = 4つの和 + 2φ", zz(nb6_2 - nb4_2 - 2 * f2d))
# 例題：2×2 の格子
uu, ll = sp.symbols("u l")
sol = sp.solve([sp.Eq(uu, (100 + uu + ll) / 4), sp.Eq(ll, (uu + ll) / 4)], [uu, ll])
check("例題：u = 37.5 V、l = 12.5 V", sol[uu] == Rat(75, 2) and sol[ll] == Rat(25, 2))
uv, lv = 0.0, 0.0
tab = []
for n in range(5):
    uv, lv = (100 + uv + lv) / 4, (uv + lv) / 4
    tab.append((uv, lv))
want = [(25, 0), (31.25, 6.25), (34.375, 9.375), (35.9375, 10.9375), (36.71875, 11.71875)]
check("例題：表の値（25, 31.25, 34.38, 35.94, 36.72／0, 6.25, 9.38, 10.94, 11.72）", all(close(a1, b1, 1e-12) and close(a2, b2, 1e-12) for (a1, a2), (b1, b2) in zip(tab, want)))
check("例題：1回目のあとの誤差は 12.5 で、毎回半分", all(close(37.5 - tab[k][0], 12.5 / 2**k, 1e-12) and close(12.5 - tab[k][1], 12.5 / 2**k, 1e-12) for k in range(5)))
# 6.1
aa, RR = 2.0, 1.0
avg_out = 0.5 * quad(lambda t: math.sin(t) / math.sqrt(RR**2 + aa**2 - 2 * aa * RR * math.cos(t)), 0, math.pi)[0]
aa2 = 0.4
avg_in = 0.5 * quad(lambda t: math.sin(t) / math.sqrt(RR**2 + aa2**2 - 2 * aa2 * RR * math.cos(t)), 0, math.pi)[0]
check("6.1 (1)：a > R で平均 = 1/a", close(avg_out, 1 / aa, 1e-10))
check("6.1 (2)：a < R で平均 = 1/R（中心の値 1/a と違う）", close(avg_in, 1 / RR, 1e-10) and abs(avg_in - 1 / aa2) > 1)
uu_ = sp.symbols("u")
F_ = -1 / (a * R) * sp.sqrt(R**2 + a**2 - 2 * a * R * uu_)
check("6.1：原始関数の微分", zz(sp.diff(F_, uu_) - 1 / sp.sqrt(R**2 + a**2 - 2 * a * R * uu_)))
check("6.1：dφ̄/dr = −q/(4πε0r²) を q/(4πε0r) が満たす", zz(sp.diff(q / (4 * pi * eps0 * r), r) + q / (4 * pi * eps0 * r**2)))
# 6.2
al, be, ga = sp.symbols("alpha beta gamma")
phq = al * x**2 + be * y**2 + ga * z**2
check("6.2 (1)：∇²φ = 2(α+β+γ)", zz(sp.diff(phq, x, 2) + sp.diff(phq, y, 2) + sp.diff(phq, z, 2) - 2 * (al + be + ga)))
# 6.3：3×3 の格子
A_ = sp.symbols("a b c d e f")
aS, bS, cS, dS, eS, fS = A_
eqs = [4 * aS - (100 + bS + cS), 4 * bS - (100 + 2 * aS + dS), 4 * cS - (aS + dS + eS), 4 * dS - (bS + 2 * cS + fS), 4 * eS - (cS + fS), 4 * fS - (dS + 2 * eS)]
so = sp.solve(eqs, A_)
check("6.3 (1)：中央 25 V", so[dS] == 25)
check("6.3 (2)：左上 + 左下 = 50 V", so[aS] + so[eS] == 50)
check("6.3：参考の値 42.86, 52.68, 18.75, 7.14, 9.82", close(so[aS], 42.857, 0.001) and close(so[bS], 52.679, 0.001) and so[cS] == Rat(75, 4) and close(so[eS], 7.143, 0.001) and close(so[fS], 9.821, 0.001))
# 6.3：4つの問題の和が 100（格子で数値）
def solve_grid(top, right, bottom, left, it=4000):
    G = np.zeros((5, 5))
    G[0, 1:4] = top; G[1:4, 4] = right; G[4, 1:4] = bottom; G[1:4, 0] = left
    for _ in range(it):
        G[1:4, 1:4] = (G[0:3, 1:4] + G[2:5, 1:4] + G[1:4, 0:3] + G[1:4, 2:5]) / 4
    return G[1:4, 1:4]
Ssum = solve_grid(100, 0, 0, 0) + solve_grid(0, 100, 0, 0) + solve_grid(0, 0, 100, 0) + solve_grid(0, 0, 0, 100)
check("6.3：4つの解の和はどこでも 100", np.allclose(Ssum, 100, atol=1e-9))

# ── 第7節 ─────────────────────────────────────────
print("第7節")
tt = sp.symbols("t", positive=True)
rv = sp.Matrix(sp.symbols("n1 n2 n3", real=True))
rp = sp.Matrix(sp.symbols("u1 u2 u3", real=True))
nn = rv / sp.sqrt(rv.dot(rv))
exact = 1 / sp.sqrt((r * nn - tt * rp).dot(r * nn - tt * rp))
ser = sp.series(exact, tt, 0, 3).removeO()
rph = rp.dot(rp)
approx = 1 / r + tt * nn.dot(rp) / r**2 + tt**2 * (3 * nn.dot(rp) ** 2 - rph) / (2 * r**3)
num_ok = True
import random
random.seed(7)
for _ in range(5):
    vals = {sym: random.uniform(-1, 1) for sym in list(rv) + list(rp)}
    vals[r] = random.uniform(1, 3)
    vals[tt] = 1
    num_ok &= abs(float((ser - approx).subs(vals))) < 1e-9
check("ステップ1：1/|r − r′| の2次までの展開", num_ok)
check("ステップ1：確かめ（同じ向き）1/r + t/r² + t²/r³", zz(1 / r + tt / r**2 + (3 * tt**2 - tt**2) / (2 * r**3) - (1 / r + tt / r**2 + tt**2 / r**3)))
# ステップ2：成分の書き方（ランダムな電荷で、3つめの項 = (1/2r³) Σ Q_jk n_j n_k）
def quad_moment(chs):
    Qm = np.zeros((3, 3))
    for qq, pos in chs:
        pos = np.array(pos, float)
        Qm += qq * (3 * np.outer(pos, pos) - pos.dot(pos) * np.eye(3))
    return Qm
rng = np.random.default_rng(3)
chs = [(rng.uniform(-1, 1), rng.uniform(-0.3, 0.3, 3)) for _ in range(5)]
Qm = quad_moment(chs)
nvec = rng.normal(size=3); nvec /= np.linalg.norm(nvec)
lhs = sum(qq * (3 * nvec.dot(pos) ** 2 - pos.dot(pos)) for qq, pos in chs)
check("ステップ2：Σ q(3(r̂·r_a)² − r_a²) = Σ Q_jk r̂_j r̂_k", close(lhs, nvec @ Qm @ nvec, 1e-12))
check("式を読む：Q_jk は対称で対角の和が0", np.allclose(Qm, Qm.T) and close(np.trace(Qm), 0, 1e-12))
# 遠くで多重極展開が近似なしの値に近づく（数値）：誤差は 1/r⁴ の程度
Qtot = sum(qq for qq, _ in chs); pvec = sum(qq * np.array(pos) for qq, pos in chs)
def phi_ex(R):
    P = R * nvec
    return sum(qq / np.linalg.norm(P - pos) for qq, pos in chs)
def phi_mp(R):
    return Qtot / R + pvec.dot(nvec) / R**2 + (nvec @ Qm @ nvec) / (2 * R**3)
e1, e2 = abs(phi_ex(10) - phi_mp(10)), abs(phi_ex(20) - phi_mp(20))
check("定理：遠くで誤差は 1/r⁴ の程度（r を2倍で約 1/16）", 0.03 < e2 / e1 < 0.09)
# ステップ3：直線の4重極
Qlin = quad_moment([(1, (0, 0, 1)), (-2, (0, 0, 0)), (1, (0, 0, -1))])
check("ステップ3：Q_zz = 4qd²、Q_xx = Q_yy = −2qd²（q = d = 1）", np.allclose(Qlin, np.diag([-2, -2, 4])))
check("ステップ3：Σ Q_jk r̂_j r̂_k = 2qd²(3cos²θ − 1)", zz(-2 * sp.sin(th) ** 2 + 4 * sp.cos(th) ** 2 - 2 * (3 * sp.cos(th) ** 2 - 1)))
check("図7.1：0 になる角 54.7°", close(math.degrees(math.acos(1 / math.sqrt(3))), 54.7, 0.05))
ex_axis = q / (4 * pi * eps0) * (1 / (r - d) + 1 / (r + d) - 2 / r)
check("例題：z 軸の上の近似なしの値 = (q/4πε0)·2d²/(r(r²−d²))", zz(sp.simplify(ex_axis - q / (4 * pi * eps0) * 2 * d**2 / (r * (r**2 - d**2)))))
check("例題：z 軸の上、主要項 2qd²/(4πε0r³)", zz(sp.limit(ex_axis * r**3, r, sp.oo) - 2 * q * d**2 / (4 * pi * eps0)))
ex_eq = q / (4 * pi * eps0) * (2 / sp.sqrt(r**2 + d**2) - 2 / r)
check("例題：真ん中の平面、主要項 −qd²/(4πε0r³)", zz(sp.limit(ex_eq * r**3, r, sp.oo) + q * d**2 / (4 * pi * eps0)))
# ステップ4：原点をずらしたときの Q′_jk の式
bvec = rng.uniform(-0.5, 0.5, 3)
Qs = quad_moment([(qq, np.array(pos) - bvec) for qq, pos in chs])
pred = Qm - 3 * (np.outer(bvec, pvec) + np.outer(pvec, bvec)) + 3 * Qtot * np.outer(bvec, bvec) + (2 * bvec.dot(pvec) - Qtot * bvec.dot(bvec)) * np.eye(3)
check("ステップ4：Q′_jk = Q_jk − 3(b_j p_k + b_k p_j) + 3Q b_j b_k + (2b·p − Q|b|²)δ_jk", np.allclose(Qs, pred))
neu = [(1, (0.1, 0, 0.5)), (-2, (0.1, 0, 0)), (1, (0.1, 0, -0.5))]
check("ステップ4：Q = 0、p = 0 なら原点をずらしても同じ", np.allclose(quad_moment(neu), quad_moment([(qq, np.array(pos) - bvec) for qq, pos in neu])))
# 7.1
Qsq = quad_moment([(1, (1, 0, 0)), (1, (-1, 0, 0)), (-1, (0, 1, 0)), (-1, (0, -1, 0))])
check("7.1 (2)：Q_xx = 6qd²、Q_yy = −6qd²、Q_zz = 0（q = d = 1）", np.allclose(Qsq, np.diag([6, -6, 0])))
ex71 = q / (4 * pi * eps0) * (1 / (r - a) + 1 / (r + a) - 2 / sp.sqrt(r**2 + a**2))
check("7.1 (3)：x 軸の上、主要項 3qd²/(4πε0r³)（式では d を a と書く）", zz(sp.limit(ex71 * r**3, r, sp.oo) - 3 * q * a**2 / (4 * pi * eps0)) and zz(sp.simplify(ex71 - q / (4 * pi * eps0) * (2 * r / (r**2 - a**2) - 2 / sp.sqrt(r**2 + a**2)))))
# 7.2
Q72 = quad_moment([(1, (0, 0, 1))])
check("7.2 (1)：Q_zz = 2qd²、Q_xx = Q_yy = −qd²（q = d = 1）", np.allclose(Q72, np.diag([-1, -1, 2])))
check("7.2 (2)：1/(r−d) の2次まで = 1/r + d/r² + d²/r³", zz(sp.series(1 / (r - d), d, 0, 3).removeO() - (1 / r + d / r**2 + d**2 / r**3)))
bz = np.array([0, 0, 1.0]); p72 = np.array([0, 0, 1.0])
pred72 = Q72 - 3 * (np.outer(bz, p72) + np.outer(p72, bz)) + 3 * 1 * np.outer(bz, bz) + (2 * bz.dot(p72) - 1 * bz.dot(bz)) * np.eye(3)
check("7.2 (3)：b = d e_z で p − Qb = 0、Q′_jk = 0", np.allclose(pred72, 0) and np.allclose(p72 - 1 * bz, 0))
# 7.3：一様な球殻
def shell_int(f, n=40):
    xs, ws = np.polynomial.legendre.leggauss(n)
    tot = 0.0
    for u, w in zip(xs, ws):
        st = math.sqrt(1 - u * u)
        for k in range(2 * n):
            ph = 2 * math.pi * k / (2 * n)
            tot += w * f(np.array([st * math.cos(ph), st * math.sin(ph), u]))
    return tot * (2 * math.pi / (2 * n))
Qshell = np.array([[shell_int(lambda v, j=j, k=k: 3 * v[j] * v[k] - (1 if j == k else 0)) for k in range(3)] for j in range(3)])
check("7.3：一様な球殻の Q_jk = 0、∮x² dS = 4πR⁴/3（R = 1）", np.allclose(Qshell, 0, atol=1e-10) and close(shell_int(lambda v: v[0] ** 2), 4 * math.pi / 3, 1e-10))

# ── 第8節 ─────────────────────────────────────────
print("第8節")
gg = sp.Function("g")
lap_sph = lambda F: sp.diff(r**2 * sp.diff(F, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(F, th), th) / (r**2 * sp.sin(th))
check("ステップ3：角の部分 = −2g cosθ/r²", zz(sp.simplify(sp.diff(sp.sin(th) * sp.diff(gg(r) * sp.cos(th), th), th) / (r**2 * sp.sin(th)) + 2 * gg(r) * sp.cos(th) / r**2)))
nsym = sp.symbols("n")
check("ステップ3：g = rⁿ で (n(n+1) − 2) r^(n−2) cosθ", zz(sp.simplify(lap_sph(r**nsym * sp.cos(th)) - (nsym * (nsym + 1) - 2) * r ** (nsym - 2) * sp.cos(th))))
check("ステップ3：n(n+1) = 2 の解は 1 と −2", set(sp.solve(nsym * (nsym + 1) - 2, nsym)) == {1, -2})
phi8 = -E0 * (r - R**3 / r**2) * sp.cos(th)
check("定理：ラプラス方程式を満たす", zz(sp.simplify(lap_sph(phi8))))
check("定理：r = R で 0、遠くで −E0 r cosθ に近づく", zz(phi8.subs(r, R)) and zz(sp.limit((phi8 + E0 * r * sp.cos(th)), r, sp.oo)))
Er = -sp.diff(phi8, r); Eth = -sp.diff(phi8, th) / r
check("ステップ5：E_r = E0(1 + 2R³/r³)cosθ、E_θ = −E0(1 − R³/r³)sinθ", zz(Er - E0 * (1 + 2 * R**3 / r**3) * sp.cos(th)) and zz(Eth + E0 * (1 - R**3 / r**3) * sp.sin(th)))
check("ステップ5：表面で E_θ = 0、E_r = 3E0cosθ、σ = 3ε0E0cosθ", zz(Eth.subs(r, R)) and zz(Er.subs(r, R) - 3 * E0 * sp.cos(th)))
check("ステップ6：E0R³cosθ/r² = p cosθ/(4πε0r²) で p = 4πε0R³E0", zz(E0 * R**3 - (4 * pi * eps0 * R**3 * E0) / (4 * pi * eps0)))
check("式を読む：R → 0 で −E0 r cosθ", zz(phi8.subs(R, 0) + E0 * r * sp.cos(th)))
# 例題
check("例題：E0 = 3e6/3 = 1e6 V/m", close(3e6 / 3, 1e6, 1e-9))
# ステップ7：像の組
Dd = sp.symbols("D", positive=True)
Qd = 2 * pi * eps0 * Dd**2 * E0
check("ステップ7：遠くの2つの電荷で原点の電場 2Q/(4πε0D²) = E0", zz(2 * Qd / (4 * pi * eps0 * Dd**2) - E0))
check("ステップ7：像の組の双極子 (QR/D)(2R²/D) = 4πε0R³E0", zz((Qd * R / Dd) * (2 * R**2 / Dd) - 4 * pi * eps0 * R**3 * E0))
# 数値：有限の D で像の組のポテンシャルが定理に近づく
def phi_img(rr, tt_, Dv, Rv=1.0, E=1.0):
    Qv = 2 * math.pi * Dv**2 * E  # ε0 = 1
    zz_ = rr * math.cos(tt_); xx_ = rr * math.sin(tt_)
    b = Rv**2 / Dv
    tot = Qv / math.hypot(xx_, zz_ + Dv) - Qv / math.hypot(xx_, zz_ - Dv) - (Qv * Rv / Dv) / math.hypot(xx_, zz_ + b) + (Qv * Rv / Dv) / math.hypot(xx_, zz_ - b)
    return tot / (4 * math.pi)
def phi_th(rr, tt_, Rv=1.0, E=1.0):
    return -E * (rr - Rv**3 / rr**2) * math.cos(tt_)
e_a = abs(phi_img(1.7, 0.6, 200.0) - phi_th(1.7, 0.6))
e_b = abs(phi_img(1.7, 0.6, 400.0) - phi_th(1.7, 0.6))
check("ステップ7：D を大きくすると像の組の解が定理に近づく（数値）", e_a < 1e-3 and e_b < e_a)
# 8.1
s81 = 3 * EPS0 * 2.0e5
p81 = (1 / K) * (0.010) ** 3 * 2.0e5
check("8.1：σ_max = 5.3e-6 C/m²、p = 2.2e-11 C·m", close(s81 / 1e-6, 5.31, 0.01) and close(p81 / 1e-11, 2.22, 0.01) and close(1 / K / 1e-10, 1.11, 0.01))
# 8.2
check("8.2：全電荷 0", zz(sp.integrate(3 * eps0 * E0 * sp.cos(th) * 2 * pi * R**2 * sp.sin(th), (th, 0, pi))))
check("8.2：p_z = 4πε0R³E0", zz(sp.integrate(3 * eps0 * E0 * sp.cos(th) * R * sp.cos(th) * 2 * pi * R**2 * sp.sin(th), (th, 0, pi)) - 4 * pi * eps0 * R**3 * E0))
check("8.2：[−cos³θ/3] = 2/3", zz((-sp.cos(pi) ** 3 / 3) - (-sp.cos(0) ** 3 / 3) - Rat(2, 3)))
# 8.3
fz = sp.integrate((3 * eps0 * E0 * sp.cos(th)) ** 2 / (2 * eps0) * sp.cos(th) * 2 * pi * R**2 * sp.sin(th), (th, 0, pi / 2))
check("8.3 (2)：F_z = (9/4)πε0R²E0²", zz(fz - Rat(9, 4) * pi * eps0 * R**2 * E0**2))
check("8.3 (1)：球全体で 0", zz(sp.integrate((3 * eps0 * E0 * sp.cos(th)) ** 2 / (2 * eps0) * sp.cos(th) * 2 * pi * R**2 * sp.sin(th), (th, 0, pi))))

# ── 入口テスト ────────────────────────────────────
print("入口テスト")
lap_r = lambda F: sp.diff(r**2 * sp.diff(F, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(F, th), th) / (r**2 * sp.sin(th))
check("入口1：球殻の外 Q/(4πε0r²)、ポテンシャル Q/(4πε0r)、中は Q/(4πε0R)", zz(sp.integrate(Q / (4 * pi * eps0 * r**2), (r, R, sp.oo)) - Q / (4 * pi * eps0 * R)))
check("入口2：あいだ σ/ε0、外 0、差 σd/ε0", zz(sig / (2 * eps0) + sig / (2 * eps0) - sig / eps0) and zz(sig / (2 * eps0) - sig / (2 * eps0)))
check("入口3：∇²(1/r) = 0、∇²(r cosθ) = 0（球座標）", zz(lap_r(1 / r)) and zz(sp.simplify(lap_r(r * sp.cos(th)))) and zz(sp.diff(r**2 * sp.cos(th), r) / r**2 - 2 * sp.cos(th) / r))
eps_ = sp.symbols("epsilon")
hh = sp.symbols("h", positive=True)
check("入口4：(1+ε)^(-1/2) ≈ 1 − ε/2 + 3ε²/8、x⁴ の2階差分 12x² + 2h²", zz(sp.series((1 + eps_) ** Rat(-1, 2), eps_, 0, 3).removeO() - (1 - eps_ / 2 + Rat(3, 8) * eps_**2)) and zz(((x + hh) ** 4 - 2 * x**4 + (x - hh) ** 4) / hh**2 - (12 * x**2 + 2 * hh**2)))
phg = sp.Function("phi")(x, y, z); Eg = [sp.Function(n_)(x, y, z) for n_ in ("E1", "E2", "E3")]
divf = lambda F: sum(sp.diff(Fi, v) for Fi, v in zip(F, (x, y, z)))
check("入口5：div(φE) = ∇φ·E + φ div E、(x,y,z) の流束 4πR³", zz(divf([phg * e for e in Eg]) - (sum(sp.diff(phg, v) * e for v, e in zip((x, y, z), Eg)) + phg * divf(Eg))) and zz(R * 4 * pi * R**2 - 3 * Rat(4, 3) * pi * R**3))
# ── 到達テスト ────────────────────────────────────
print("到達テスト")
b_, c3 = sp.symbols("b_ c_", positive=True)
U1 = sp.integrate(eps0 / 2 * (q / (4 * pi * eps0 * r**2)) ** 2 * 4 * pi * r**2, (r, a, b_))
check("到達1(3)：つなぐ前の U = (q²/(8πε0))(1/a − 1/b)", zz(U1 - q**2 / (8 * pi * eps0) * (1 / a - 1 / b_)))
tt_, d1, d2 = sp.symbols("t d_1 d_2", positive=True)
Cslab = eps0 * A / (d - tt_)
check("到達2(1)(2)：C = ε0A/(d−t)、直列 1/C = d1/(ε0A) + d2/(ε0A)（d1 + d2 = d − t）", zz(Q / (Q / (eps0 * A) * (d - tt_)) - Cslab) and zz((d1 / (eps0 * A) + d2 / (eps0 * A)).subs(d2, d - tt_ - d1) - 1 / Cslab))
check("到達2(3)：W = Q²d/(2ε0A) − Q²(d−t)/(2ε0A) = Q²t/(2ε0A)", zz(Q**2 * d / (2 * eps0 * A) - Q**2 * (d - tt_) / (2 * eps0 * A) - Q**2 * tt_ / (2 * eps0 * A)))
W3 = sp.integrate((Q * r**3 / R**3) / (4 * pi * eps0 * r) * (3 * Q * r**2 / R**3), (r, 0, R))
check("到達3(1)：層を積む仕事 3Q²/(20πε0R)", zz(W3 - 3 * Q**2 / (20 * pi * eps0 * R)))
QU = 92 * 1.6e-19
U3 = 0.6 * K * QU**2 / 7.4e-15
check("到達3(2)：U ≈ 1.58e-10 J ≈ 9.9e2 MeV", close(U3 / 1e-10, 1.58, 0.005) and close(U3 / 1.6e-13 / 1e3, 0.987, 0.005))
check("到達3(3)：球殻 / 一様な球 = 5/6", zz((Q**2 / (8 * pi * eps0 * R)) / (3 * Q**2 / (20 * pi * eps0 * R)) - Rat(5, 6)))
sg4 = Q / (4 * pi * R**2)
F4 = sg4**2 / (2 * eps0) * sp.integrate(sp.cos(th) * 2 * pi * R**2 * sp.sin(th), (th, 0, pi / 2))
check("到達4(1)：半球の力 Q²/(32πε0R²)", zz(F4 - Q**2 / (32 * pi * eps0 * R**2)))
xx4, V4 = sp.symbols("x V", positive=True)
C4 = 2 * pi * eps0 * xx4 / sp.log(b_ / a)
FV = sp.diff(C4 * V4**2 / 2, xx4)
FQ = -sp.diff(Q**2 / (2 * C4), xx4)
check("到達4(3)：V 一定 F = πε0V²/ln(b/a)、Q 一定でも同じ（V = Q/C）", zz(FV - pi * eps0 * V4**2 / sp.log(b_ / a)) and zz(sp.simplify(FQ.subs(Q, C4 * V4) - FV)))
F5 = q / (4 * pi * eps0) * ((Q + q * R / a) / a**2 - (q * R / a) / (a - R**2 / a) ** 2)
check("到達5(2)：F の式", zz(sp.simplify(F5 - q / (4 * pi * eps0) * (Q / a**2 + q * R / a**3 - q * R * a / (a**2 - R**2) ** 2))))
check("到達5(3)：a → R で F → −∞", sp.limit(F5.subs({q: 1, Q: 5, R: 1, eps0: 1}), a, 1, "+") == -sp.oo)
_dl = sp.symbols("delta", positive=True)
check("到達5(3)：a = R + δ、δ → 0 で F(2δ)²·4πε0 → −q²（平面の前の電荷の力）", zz(sp.limit((F5.subs(a, R + _dl) * (2 * _dl) ** 2 * 4 * pi * eps0), _dl, 0) + q**2))
okq = True
import random
random.seed(9)
for _ in range(4):
    Rv, av, qv, Qv = 1.0, random.uniform(1.5, 3), 1.0, random.uniform(0.5, 3)
    bv = Rv**2 / av
    for t_ in (0.4, 1.3, 2.6):
        P = (Rv * math.cos(t_), Rv * math.sin(t_))
        ph = qv / math.hypot(P[0] - av, P[1]) - (qv * Rv / av) / math.hypot(P[0] - bv, P[1]) + (Qv + qv * Rv / av) / Rv
        okq &= abs(ph - (Qv + qv * Rv / av) / Rv) < 1e-12
check("到達5(1)：球の上で一定（数値）", okq)
A6, B6, D6 = sp.symbols("A_6 B_6 D_6")
so6 = sp.solve([sp.Eq(A6, (200 + 2 * B6) / 4), sp.Eq(B6, (100 + A6 + D6) / 4), sp.Eq(D6, 2 * B6 / 4)], [A6, B6, D6])
check("到達6(1)(2)：75, 50, 50, 25 V、重ね合わせ 37.5+37.5 など", so6[A6] == 75 and so6[B6] == 50 and so6[D6] == 25 and 37.5 + 37.5 == 75 and 37.5 + 12.5 == 50 and 12.5 + 12.5 == 25)
G6 = np.zeros((4, 4)); G6[0, 1:3] = 100; G6[1:3, 0] = 100
for _ in range(3000):
    G6[1:3, 1:3] = (G6[0:2, 1:3] + G6[2:4, 1:3] + G6[1:3, 0:2] + G6[1:3, 2:4]) / 4
check("到達6：緩和法で 75, 50, 50, 25 に近づく", np.allclose(G6[1:3, 1:3], [[75, 50], [50, 25]], atol=1e-9))
zp = sp.symbols("zp", real=True)
lam = Q / (2 * L)
Qzz = sp.integrate(lam * (3 * zp**2 - zp**2), (zp, -L, L)); Qxx = sp.integrate(lam * (0 - zp**2), (zp, -L, L))
check("到達7(1)：p = 0、Q_zz = (2/3)QL²、Q_xx = −(1/3)QL²", zz(sp.integrate(lam * zp, (zp, -L, L))) and zz(Qzz - Rat(2, 3) * Q * L**2) and zz(Qxx + Rat(1, 3) * Q * L**2))
check("到達7(2)：Σ Q_jk r̂_j r̂_k = (QL²/3)(3cos²θ − 1)", zz(Qzz * sp.cos(th) ** 2 + Qxx * sp.sin(th) ** 2 - Q * L**2 / 3 * (3 * sp.cos(th) ** 2 - 1)))
phax = lam / (4 * pi * eps0) * sp.log((r + L) / (r - L))
uu7 = sp.symbols("u", positive=True)
num7 = quad(lambda zz_: 1 / (3.0 - zz_), -1.0, 1.0)[0]
check("到達7(3)：軸の上 (λ/4πε0)ln((r+L)/(r−L))（数値 r = 3、L = 1）、展開 (Q/(4πε0r))(1 + L²/(3r²))", close(num7, math.log(4 / 2), 1e-12) and zz(sp.simplify(sp.series(phax.subs(L, uu7 * r), uu7, 0, 4).removeO() - Q / (4 * pi * eps0 * r) * (1 + uu7**2 / 3))))
phi8Q = -E0 * (r - R**3 / r**2) * sp.cos(th) + Q / (4 * pi * eps0 * r)
Er8 = -sp.diff(phi8Q, r)
check("到達8(1)：ラプラス方程式、球の上で Q/(4πε0R)、全電荷 Q", zz(sp.simplify(lap_r(phi8Q))) and zz(phi8Q.subs(r, R) - Q / (4 * pi * eps0 * R)) and zz(sp.integrate(eps0 * Er8.subs(r, R) * 2 * pi * R**2 * sp.sin(th), (th, 0, pi)) - Q))
check("到達8(2)(3)：σ = 3ε0E0cosθ + Q/(4πR²)、σ ≥ 0 ⇔ Q ≥ 12πε0R²E0", zz(eps0 * Er8.subs(r, R) - (3 * eps0 * E0 * sp.cos(th) + Q / (4 * pi * R**2))) and zz(sp.solve(sp.Eq(-3 * eps0 * E0 + Q / (4 * pi * R**2), 0), Q)[0] - 12 * pi * eps0 * R**2 * E0))
_D, _Q0 = sp.symbols("D Q_0", positive=True)
_E0D = 2 * _Q0 / (4 * pi * eps0 * _D**2)
_pimg = (_Q0 * R / _D) * (R**2 / _D) + (-_Q0 * R / _D) * (-(R**2) / _D)
check("到達8(4)：±Q0（距離 D）の像の組の双極子 2Q0R³/D² = 4πε0R³E0、電位は E0R³cosθ/r²", zz(_pimg - 4 * pi * eps0 * R**3 * _E0D) and zz(_pimg * sp.cos(th) / (4 * pi * eps0 * r**2) - _E0D * R**3 * sp.cos(th) / r**2))

print("すべて OK" if ok_all else "NG があります")
