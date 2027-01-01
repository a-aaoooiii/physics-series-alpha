#!/usr/bin/env python3
"""第13巻「解析力学Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v13/checks/check_v13.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp
from scipy.integrate import solve_ivp

t, eps = sp.symbols("t epsilon", real=True)
m, g, l, k, b, R_ = sp.symbols("m g ell k b R", positive=True)
pi = sp.pi
Rat = sp.Rational
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(p, q, tol):
    return abs(float(p) - float(q)) <= tol


def z(e):
    return sp.simplify(sp.expand(e)) == 0


def _subs_syms(qs):
    Q = [sp.Symbol(f"Q{i}") for i in range(len(qs))]
    Qd = [sp.Symbol(f"Qd{i}") for i in range(len(qs))]
    fw = {}
    for q, qq, qdd in zip(qs, Q, Qd):
        fw[sp.diff(q, t)] = qdd
    fw2 = {q: qq for q, qq in zip(qs, Q)}
    bw = {}
    for q, qq, qdd in zip(qs, Q, Qd):
        bw[qdd] = sp.diff(q, t)
        bw[qq] = q
    return Q, Qd, fw, fw2, bw


def dLdqd(Lag, qs, i):
    Q, Qd, fw, fw2, bw = _subs_syms(qs)
    Ls = Lag.subs(fw).subs(fw2)
    return sp.diff(Ls, Qd[i]).subs(bw)


def dLdq(Lag, qs, i):
    Q, Qd, fw, fw2, bw = _subs_syms(qs)
    Ls = Lag.subs(fw).subs(fw2)
    return sp.diff(Ls, Q[i]).subs(bw)


def EL(Lag, qs):
    """d/dt(∂L/∂q̇_i) − ∂L/∂q_i（i = 0, 1, …）"""
    return [sp.simplify(sp.diff(dLdqd(Lag, qs, i), t) - dLdq(Lag, qs, i)) for i in range(len(qs))]


def fn(name):
    return sp.Function(name)(t)


D = lambda e: sp.diff(e, t)

# ── 第1節 ──────────────────────────────────────────
m1, m2, M_ = sp.symbols("m_1 m_2 M", positive=True)
x1, x2 = fn("x1"), fn("x2")
Xc, xr = fn("X"), fn("x")
U1 = sp.Function("U")
inv1, inv2 = Xc - m2 / (m1 + m2) * xr, Xc + m1 / (m1 + m2) * xr
check("1 ステップ2：x1 = X − (m2/M)x、x2 = X + (m1/M)x は X、x の定義に戻る",
      z((m1 * inv1 + m2 * inv2) / (m1 + m2) - Xc) and z(inv2 - inv1 - xr))
T12 = Rat(1, 2) * m1 * D(inv1)**2 + Rat(1, 2) * m2 * D(inv2)**2
mu = m1 * m2 / (m1 + m2)
check("1 ステップ3：T = (1/2)M Ẋ² + (1/2)μ ẋ²（混ざった項は0）", z(T12 - Rat(1, 2) * (m1 + m2) * D(Xc)**2 - Rat(1, 2) * mu * D(xr)**2))
L1 = Rat(1, 2) * m1 * D(x1)**2 + Rat(1, 2) * m2 * D(x2)**2 - U1(x2 - x1)
e1 = EL(L1, [x1, x2])
check("1 ステップ1：∂L/∂x1 + ∂L/∂x2 = 0 なので ṗ1 + ṗ2 = 0（U が x2 − x1 だけの関数）", z(dLdq(L1, [x1, x2], 0) + dLdq(L1, [x1, x2], 1)) and not z(dLdq(L1, [x1, x2], 0)))
r_, ph_ = fn("r"), fn("phi")
xx, yy = r_ * sp.cos(ph_), r_ * sp.sin(ph_)
check("1 ステップ5：m(xẏ − yẋ) = m r² φ̇", z(xx * D(yy) - yy * D(xx) - r_**2 * D(ph_)))
al = sp.symbols("alpha", real=True)
check("1 ステップ5：r cos(φ + α) = x cos α − y sin α、r sin(φ + α) = x sin α + y cos α",
      z(sp.expand_trig(r_ * sp.cos(ph_ + al)) - (xx * sp.cos(al) - yy * sp.sin(al))) and z(sp.expand_trig(r_ * sp.sin(ph_ + al)) - (xx * sp.sin(al) + yy * sp.cos(al))))
# 確認問題1.1
s_, z_ = fn("s"), fn("z")
Us = sp.Function("U")
Lrod = Rat(1, 2) * m * (D(s_)**2 + s_**2 * D(ph_)**2 + D(z_)**2) - Us(s_)
check("1.1(2) p_z = m ż、p_φ = m s² φ̇ が一定（z、φ は循環座標）",
      z(dLdqd(Lrod, [s_, ph_, z_], 2) - m * D(z_)) and z(dLdqd(Lrod, [s_, ph_, z_], 1) - m * s_**2 * D(ph_)) and dLdq(Lrod, [s_, ph_, z_], 1) == 0 and dLdq(Lrod, [s_, ph_, z_], 2) == 0)
xs, ys, a_ = sp.symbols("x y a", real=True)
check("1.1(3) x の向きにずらすと s² = x² + y² が 2ax + a² だけ変わる", z((xs + a_)**2 + ys**2 - (xs**2 + ys**2) - (2 * a_ * xs + a_**2)))
# 確認問題1.2
l0 = sp.symbols("ell_0", positive=True)
mu2 = (m * 2 * m) / (3 * m)
check("1.2(1) 質量 m と 2m の換算質量 μ = 2m/3、全質量 3m", z(mu2 - 2 * m / 3))
L12 = Rat(1, 2) * 3 * m * D(Xc)**2 + Rat(1, 2) * mu2 * D(xr)**2 - Rat(1, 2) * k * (xr - l0)**2
e12 = EL(L12, [Xc, xr])
check("1.2(3) 相対運動の角振動数 √(k/μ) = √(3k/(2m))", z(e12[1].subs(D(D(xr)), 0) - k * (xr - l0)) and z(sp.sqrt(k / mu2) - sp.sqrt(3 * k / (2 * m))))
T12b = Rat(1, 2) * m * D(Xc - 2 * xr / 3)**2 + Rat(1, 2) * 2 * m * D(Xc + xr / 3)**2
check("1.2(1) T = (3m/2)Ẋ² + (m/3)ẋ²（x1 = X − 2x/3、x2 = X + x/3）", z(T12b - Rat(3, 2) * m * D(Xc)**2 - m / 3 * D(xr)**2))
# 確認問題1.3
xf, yf, zf = fn("x"), fn("y"), fn("z")
Ur = sp.Function("U")
Lc = Rat(1, 2) * m * (D(xf)**2 + D(yf)**2) - Ur(sp.sqrt(xf**2 + yf**2))
sol_x = sp.solve(EL(Lc, [xf, yf]), [D(D(xf)), D(D(yf))], dict=True)[0]
Lz = m * (xf * D(yf) - yf * D(xf))
check("1.3(1) 中心力で d/dt m(xẏ − yẋ) = 0", z(D(Lz).subs(sol_x)))
Lg = Rat(1, 2) * m * (D(xf)**2 + D(yf)**2 + D(zf)**2) - m * g * zf
sol_g = sp.solve(EL(Lg, [xf, yf, zf]), [D(D(xf)), D(D(yf)), D(D(zf))], dict=True)[0]
Ly = m * (zf * D(xf) - xf * D(zf))
check("1.3(2) 一様な重力で d/dt m(zẋ − xż) = m g x（0 でない）", z(D(Ly).subs(sol_g) - m * g * xf))
check("1 ステップ7：一様な重力で m(xẏ − yẋ) は一定、m ż は ṗ_z = −mg", z(D(m * (xf * D(yf) - yf * D(xf))).subs(sol_g)) and z(D(m * D(zf)).subs(sol_g) + m * g))

# ── 第2節 ──────────────────────────────────────────
xs_, ys_ = sp.symbols("x y", real=True)
check("2 ステップ1：cos ε ≈ 1、sin ε ≈ ε で回転は x − εy、y + εx", z(sp.series(xs_ * sp.cos(eps) - ys_ * sp.sin(eps), eps, 0, 2).removeO() - (xs_ - eps * ys_)) and z(sp.series(xs_ * sp.sin(eps) + ys_ * sp.cos(eps), eps, 0, 2).removeO() - (ys_ + eps * xs_)))
nv = sp.Matrix(sp.symbols("n1:4", real=True))
rv = sp.Matrix(sp.symbols("r1:4", real=True))
vv = sp.Matrix(sp.symbols("v1:4", real=True))
check("2 ステップ5：δ|v|² = 2 v·(ε n × v) = 0", z(2 * vv.dot(eps * nv.cross(vv))))
check("2 ステップ5：n × r は e_z で (−y, x, 0)", list(sp.Matrix([0, 0, 1]).cross(sp.Matrix([xs_, ys_, 0]))) == [-ys_, xs_, 0])
pv = sp.Matrix(sp.symbols("p1:4", real=True))
check("2 ステップ5：p·(n × r) = n·(r × p)（スカラー三重積）", z(pv.dot(nv.cross(rv)) - nv.dot(rv.cross(pv))))
# ステップ3 の恒等式（一般の L で δL = ε d/dt Σ p ξ が、運動方程式の上で成り立つ）：回転の例で確かめる
k1_, k2_ = sp.symbols("k_1 k_2", positive=True)
La = Rat(1, 2) * m * (D(xf)**2 + D(yf)**2) - Rat(1, 2) * k1_ * xf**2 - Rat(1, 2) * k2_ * yf**2
dLa = (dLdq(La, [xf, yf], 0) * (-yf) + dLdq(La, [xf, yf], 1) * xf + dLdqd(La, [xf, yf], 0) * D(-yf) + dLdqd(La, [xf, yf], 1) * D(xf))
check("2.2(1) δL = ε(k1 − k2)xy", z(dLa - (k1_ - k2_) * xf * yf))
sol_a = sp.solve(EL(La, [xf, yf]), [D(D(xf)), D(D(yf))], dict=True)[0]
check("2.2(3) d/dt m(xẏ − yẋ) = (k1 − k2)xy（δL と ε を除いて一致）", z(D(m * (xf * D(yf) - yf * D(xf))).subs(sol_a) - (k1_ - k2_) * xf * yf))
check("2.2(2) k1 = k2 なら δL = 0", z(dLa.subs(k2_, k1_)))
# 2.1 らせん
w2 = sp.Symbol("w")
U2 = sp.Function("U")
Lh = Rat(1, 2) * m * (D(s_)**2 + s_**2 * D(ph_)**2 + D(z_)**2) - U2(s_, ph_ - z_ / b)
qs_h = [s_, ph_, z_]
dLh = dLdq(Lh, qs_h, 1) * 1 + dLdq(Lh, qs_h, 2) * b
check("2.1(1) φ → φ + ε、z → z + εb で δL = 0", z(dLh))
pph, pz = dLdqd(Lh, qs_h, 1), dLdqd(Lh, qs_h, 2)
check("2.1(2) Q = p_φ + b p_z = m s² φ̇ + b m ż", z(pph + b * pz - (m * s_**2 * D(ph_) + b * m * D(z_))))
check("2.1(3) ṗ_φ = −U_2、ṗ_z = U_2/b で、ṗ_φ + b ṗ_z = 0", z(dLdq(Lh, qs_h, 1) + b * dLdq(Lh, qs_h, 2)) and dLdq(Lh, qs_h, 1) != 0)
# ステップ6 時刻とともにずらす（2体）
Lb = Rat(1, 2) * m1 * D(x1)**2 + Rat(1, 2) * m2 * D(x2)**2 - U1(x2 - x1)
dLb = sum(dLdqd(Lb, [x1, x2], i) * 1 for i in range(2)) + sum(dLdq(Lb, [x1, x2], i) * t for i in range(2))
check("2 ステップ6：δx_i = εt で δL = ε d/dt(Σ m_i x_i)", z(dLb - D(m1 * x1 + m2 * x2)))
sol_b = sp.solve(EL(Lb, [x1, x2]), [D(D(x1)), D(D(x2))], dict=True)[0]
Qb = (m1 * D(x1) + m2 * D(x2)) * t - (m1 * x1 + m2 * x2)
check("2 ステップ6：Q = P t − M X は一定", z(D(Qb).subs(sol_b)))
# 2.3
zz = fn("z")
Lz3 = Rat(1, 2) * m * D(zz)**2 - m * g * zz
dLz3 = dLdqd(Lz3, [zz], 0) * 1 + dLdq(Lz3, [zz], 0) * t
Lam = m * zz - Rat(1, 2) * m * g * t**2
check("2.3(1) δL = ε d/dt(m z − (1/2) m g t²)", z(dLz3 - D(Lam)))
z0, v0 = sp.symbols("z_0 v_0", real=True)
zsol = z0 + v0 * t - Rat(1, 2) * g * t**2
Q3 = (m * D(zz) * t - Lam).subs(zz, zsol).doit()
check("2.3(2)(3) Q = m ż t − m z + (1/2) m g t² = −m z0（一定）", z(Q3 + m * z0))

# ── 第3節 ──────────────────────────────────────────
q1, q2 = fn("q1"), fn("q2")
kt = sp.Function("k")
Lt = Rat(1, 2) * m * D(xf)**2 - Rat(1, 2) * kt(t) * xf**2
ht = D(xf) * dLdqd(Lt, [xf], 0) - Lt
sol_t = sp.solve(EL(Lt, [xf]), [D(D(xf))], dict=True)[0]
check("3.1(2) h = (1/2)mẋ² + (1/2)k(t)x²、dh/dt = −∂L/∂t = (1/2)k̇ x²", z(ht - (Rat(1, 2) * m * D(xf)**2 + Rat(1, 2) * kt(t) * xf**2)) and z(D(ht).subs(sol_t) - Rat(1, 2) * D(kt(t)) * xf**2))
Lcf = Rat(1, 2) * m * (D(r_)**2 + r_**2 * D(ph_)**2) - Ur(r_)
hcf = D(r_) * dLdqd(Lcf, [r_, ph_], 0) + D(ph_) * dLdqd(Lcf, [r_, ph_], 1) - Lcf
check("3.1(1) 中心力の h = (1/2)m(ṙ² + r²φ̇²) + U(r)", z(hcf - (Rat(1, 2) * m * (D(r_)**2 + r_**2 * D(ph_)**2) + Ur(r_))))
a11, a12, a22 = [sp.Function(n)(q1, q2) for n in ("a11", "a12", "a22")]
Tq = Rat(1, 2) * (a11 * D(q1)**2 + 2 * a12 * D(q1) * D(q2) + a22 * D(q2)**2)
check("3 ステップ3：Σ q̇_j ∂T/∂q̇_j = 2T", z(D(q1) * dLdqd(Tq, [q1, q2], 0) + D(q2) * dLdqd(Tq, [q1, q2], 1) - 2 * Tq))
b1, c0 = sp.Function("b1")(q1), sp.Function("c0")(q1)
T3 = Rat(1, 2) * a11.subs(q2, 0) * D(q1)**2 + b1 * D(q1) + c0
Uq = sp.Function("U")(q1)
h3 = D(q1) * dLdqd(T3 - Uq, [q1], 0) - (T3 - Uq)
check("3 ステップ4：h = T2 − T0 + U", z(h3 - (Rat(1, 2) * a11.subs(q2, 0) * D(q1)**2 - c0 + Uq)))
Om = sp.symbols("Omega", positive=True)
thf = fn("theta")
Lhoop = Rat(1, 2) * m * R_**2 * (D(thf)**2 + Om**2 * sp.sin(thf)**2) + m * g * R_ * sp.cos(thf)
hh = D(thf) * dLdqd(Lhoop, [thf], 0) - Lhoop
sol_h = sp.solve(EL(Lhoop, [thf]), [D(D(thf))], dict=True)[0]
EE = Rat(1, 2) * m * R_**2 * (D(thf)**2 + Om**2 * sp.sin(thf)**2) - m * g * R_ * sp.cos(thf)
check("3 ステップ5：回る輪の h = (1/2)mR²θ̇² − (1/2)mR²Ω² sin²θ − mgR cos θ が一定", z(hh - (Rat(1, 2) * m * R_**2 * D(thf)**2 - Rat(1, 2) * m * R_**2 * Om**2 * sp.sin(thf)**2 - m * g * R_ * sp.cos(thf))) and z(D(hh).subs(sol_h)))
check("3 ステップ5：E = h + mR²Ω² sin²θ", z(EE - hh - m * R_**2 * Om**2 * sp.sin(thf)**2))
lz = m * R_**2 * Om * sp.sin(thf)**2
check("3 ステップ6：dE/dt = Ω dℓz/dt、h = E − Ωℓz", z(D(EE).subs(sol_h) - Om * D(lz)) and z(EE - Om * lz - hh))
# 図3.1 の数値（Ω²R/g = 2、θ0 = 0.4、θ̇0 = 0。m = g = R = 1）
sol = solve_ivp(lambda tt, y: [y[1], 2.0 * np.sin(y[0]) * np.cos(y[0]) - np.sin(y[0])], (0, 12), [0.4, 0.0], t_eval=np.linspace(0, 12, 121), rtol=1e-11, atol=1e-12)
thn, omn = sol.y
En = 0.5 * omn**2 + np.sin(thn)**2 - np.cos(thn)
hn = 0.5 * omn**2 - np.sin(thn)**2 - np.cos(thn)
check("3 図3.1：h ≈ −1.073 で一定、E は −0.77 から 0.91 まで変わる", np.ptp(hn) < 1e-8 and close(hn[0], -1.073, 0.001) and close(En.min(), -0.77, 0.01) and close(En.max(), 0.91, 0.01))
fig_src = open(__file__.replace("checks/check_v13.py", "sec03.typ")).read()
arr_txt = fig_src.split("#let hoopE = (")[1].split(")")[0]
arr_fig = np.array([float(v) for v in arr_txt.split(",")])
check("3 図3.1：図に埋めこんだ E の値が数値解と一致（121 点、差 0.001 以内）", len(arr_fig) == 121 and np.max(np.abs(arr_fig - En)) < 0.0011)
# 確認問題3.2
r0, om = sp.symbols("r_0 omega", positive=True)
rr_ = r0 * sp.cosh(om * t)
Lrod2 = Rat(1, 2) * m * (D(r_)**2 + om**2 * r_**2)
check("3.2 r = r0 cosh ωt は運動方程式を満たす", z(EL(Lrod2, [r_])[0].subs(r_, rr_).doit()))
h32 = (Rat(1, 2) * m * (D(r_)**2 - om**2 * r_**2)).subs(r_, rr_).doit()
E32 = (Rat(1, 2) * m * (D(r_)**2 + om**2 * r_**2)).subs(r_, rr_).doit()
check("3.2(1) h = −(1/2) m r0² ω²（一定）", z(sp.simplify(h32.rewrite(sp.exp)) + Rat(1, 2) * m * r0**2 * om**2))
check("3.2(2) E = (1/2) m r0² ω² cosh 2ωt、仕事 = m r0² ω² sinh² ωt", z((E32 - Rat(1, 2) * m * r0**2 * om**2 * sp.cosh(2 * om * t)).rewrite(sp.exp)) and z((E32 - E32.subs(t, 0) - m * r0**2 * om**2 * sp.sinh(om * t)**2).rewrite(sp.exp)))
check("3.2(3) E − ω ℓz = h（ℓz = m r² ω）", z((E32 - om * m * rr_**2 * om - h32).rewrite(sp.exp)))

# ── 第4節 ──────────────────────────────────────────
xs4, ys4 = sp.symbols("x y", real=True)
U4 = 5 * xs4**2 - 4 * xs4 * ys4 + 8 * ys4**2 + 6 * xs4**3
H4 = sp.hessian(U4, (xs4, ys4)).subs({xs4: 0, ys4: 0})
check("4 ステップ2：∂²U/∂x² = 10 + 36x、K = [[10, −4], [−4, 16]]、固有値 8 と 18", z(sp.diff(U4, xs4, 2) - (10 + 36 * xs4)) and H4 == sp.Matrix([[10, -4], [-4, 16]]) and sorted(H4.eigenvals().keys()) == [8, 18])
eta = sp.Matrix([xs4, ys4])
check("4 ステップ2：(1/2)ηᵀKη = 5x² − 4xy + 8y²", z((eta.T * H4 * eta)[0] / 2 - (5 * xs4**2 - 4 * xs4 * ys4 + 8 * ys4**2)))
# 多変数のテイラー展開（一般の関数の例）：g(s) = U(q0 + sη) の2階微分
sv, h1, h2 = sp.symbols("s h1 h2", real=True)
Uex = sp.exp(xs4) * sp.sin(ys4) + xs4**2 * ys4
gs = Uex.subs({xs4: 1 + sv * h1, ys4: 2 + sv * h2})
g2 = sp.diff(gs, sv, 2).subs(sv, 0)
hess = sp.hessian(Uex, (xs4, ys4)).subs({xs4: 1, ys4: 2})
check("4 ステップ1：g''(0) = Σ ∂²U/∂q_j∂q_k η_j η_k", z(g2 - (sp.Matrix([h1, h2]).T * hess * sp.Matrix([h1, h2]))[0]))
# 図4.1 の等高線のデータ
src4 = open(__file__.replace("checks/check_v13.py", "sec04.typ")).read()
fU = lambda px, py: 5 * px**2 - 4 * px * py + 8 * py**2 + 6 * px**3
fQ = lambda px, py: 5 * px**2 - 4 * px * py + 8 * py**2
okc = True
for name, f, lev in (("cU", fU, (0.04, 0.13, 0.26)), ("cQ", fQ, (0.04, 0.13, 0.26))):
    for i, lv in enumerate(lev):
        txt = src4.split(f"#let {name}{i} = (")[1].split("\n")[0]
        pts = [tuple(float(u) for u in p.strip("() ").split(",")) for p in txt.rstrip(")").split("), (")]
        okc &= all(abs(f(px, py) - lv) < 0.012 for px, py in pts)
check("4 図4.1：等高線の点は、それぞれ U = 0.04、0.13、0.26 の上にある（丸めの誤差の範囲）", okc)
# 定理：ランダムな正定値の M と対称な K で、ω² が実数、形が M をはさんで直交
rng = np.random.default_rng(1)
Am = rng.normal(size=(4, 4)); Mn = Am @ Am.T + 4 * np.eye(4)
Bk = rng.normal(size=(4, 4)); Kn = Bk @ Bk.T + np.eye(4)
from scipy.linalg import eigh
wv, av = eigh(Kn, Mn)
check("4 定理：K a = ω² M a の ω² は実数で正、形は aᵢᵀ M aⱼ = 0（i ≠ j）", np.all(wv > 0) and np.allclose(av.T @ Mn @ av, np.diag(np.diag(av.T @ Mn @ av)), atol=1e-10))
check("4 定理(3)：η = Σ Qᵢ aᵢ で T、U がばらばらの和（aᵀMa、aᵀKa が対角）", np.allclose(av.T @ Kn @ av, np.diag(wv * np.diag(av.T @ Mn @ av)), atol=1e-9))
# 例題 台車と振り子
xc, thc = fn("x"), fn("theta")
Xb, Yb = xc + l * sp.sin(thc), -l * sp.cos(thc)
Lcart = Rat(1, 2) * m1 * D(xc)**2 + Rat(1, 2) * m2 * (D(Xb)**2 + D(Yb)**2) - m2 * g * Yb
check("4 例題：L = (1/2)(m1 + m2)ẋ² + m2ℓẋθ̇ cos θ + (1/2)m2ℓ²θ̇² + m2gℓ cos θ", z(Lcart - (Rat(1, 2) * (m1 + m2) * D(xc)**2 + m2 * l * D(xc) * D(thc) * sp.cos(thc) + Rat(1, 2) * m2 * l**2 * D(thc)**2 + m2 * g * l * sp.cos(thc))))
w2s = sp.symbols("omega2")
Mc = sp.Matrix([[m1 + m2, m2 * l], [m2 * l, m2 * l**2]]); Kc = sp.Matrix([[0, 0], [0, m2 * g * l]])
check("4 例題：det(K − ω²M) = ω² m2 ℓ (m1 ℓ ω² − (m1 + m2) g)", z((Kc - w2s * Mc).det() - w2s * m2 * l * (m1 * l * w2s - (m1 + m2) * g)))
a1c, a2c = sp.Matrix([1, 0]), sp.Matrix([-m2 * l / (m1 + m2), 1])
wc2 = (m1 + m2) * g / (m1 * l)
check("4 例題：形 (1, 0) と (−m2ℓ/(m1 + m2), 1)、M で直交、ふつうの内積は 0 でない", z(((Kc - wc2 * Mc) * a2c)[0]) and z(((Kc - wc2 * Mc) * a2c)[1]) and Kc * a1c == sp.zeros(2, 1) and z((a1c.T * Mc * a2c)[0]) and not z(a1c.dot(a2c)))
check("4 例題：m1 → ∞ で ω² → g/ℓ、重心は水平に動かない（(m1 + m2)a_x + m2ℓa_θ = 0）", z(sp.limit(wc2, m1, sp.oo) - g / l) and z((m1 + m2) * a2c[0] + m2 * l * a2c[1]))
# 確認問題4.1
U0, bb = sp.symbols("U_0 b", positive=True)
U41 = -U0 * sp.exp(-(5 * xs4**2 - 4 * xs4 * ys4 + 8 * ys4**2) / bb**2)
K41 = sp.hessian(U41, (xs4, ys4)).subs({xs4: 0, ys4: 0})
check("4.1(1) K = (2U0/b²)[[5, −2], [−2, 8]]", z(K41[0, 0] - 10 * U0 / bb**2) and z(K41[0, 1] + 4 * U0 / bb**2) and z(K41[1, 1] - 16 * U0 / bb**2))
ev41 = (K41 / m).eigenvects()
okv = True
for val, mult, vecs in ev41:
    vv_ = vecs[0]
    if z(val - 8 * U0 / (m * bb**2)):
        okv &= z(vv_[0] - 2 * vv_[1])
    elif z(val - 18 * U0 / (m * bb**2)):
        okv &= z(2 * vv_[0] + vv_[1])
    else:
        okv = False
check("4.1(2) ω² = 8U0/(mb²)（向き (2, 1)）と 18U0/(mb²)（向き (−1, 2)）", okv)
# 確認問題4.2
M42 = m * sp.diag(1, 2); K42 = k * sp.Matrix([[3, -2], [-2, 4]])
check("4.2(1) U = (1/2)[k x1² + 2k(x2 − x1)² + 2k x2²] の K", sp.hessian(Rat(1, 2) * (k * xs4**2 + 2 * k * (ys4 - xs4)**2 + 2 * k * ys4**2), (xs4, ys4)) == K42)
check("4.2(2) det(K − ω²M) = 0 の解は k/m と 4k/m", set(sp.solve((K42 - w2s * M42).det(), w2s)) == {k / m, 4 * k / m})
A1, A2 = sp.Matrix([1, 1]), sp.Matrix([2, -1])
check("4.2(2) 形 (1, 1)、(2, −1)、M で直交、ふつうの内積は 1", (K42 - k / m * M42) * A1 == sp.zeros(2, 1) and (K42 - 4 * k / m * M42) * A2 == sp.zeros(2, 1) and z((A1.T * M42 * A2)[0]) and A1.dot(A2) == 1)
x0s = sp.symbols("x_0", positive=True)
w1, w2_ = sp.sqrt(k / m), 2 * sp.sqrt(k / m)
xsol = x0s / 3 * (A1 * sp.cos(w1 * t) + A2 * sp.cos(w2_ * t))
check("4.2(3) x1 = (x0/3)(cos ω1t + 2cos ω2t)、x2 = (x0/3)(cos ω1t − cos ω2t) が運動方程式とはじめの条件を満たす",
      z((M42 * sp.diff(xsol, t, 2) + K42 * xsol)[0]) and z((M42 * sp.diff(xsol, t, 2) + K42 * xsol)[1]) and xsol.subs(t, 0) == sp.Matrix([x0s, 0]) and sp.diff(xsol, t).subs(t, 0) == sp.zeros(2, 1))
check("4.2(3) Q_i = aᵢᵀMη/μᵢ：はじめのずれ (x0, 0) から Q1 = Q2 = x0/3", z((A1.T * M42 * sp.Matrix([x0s, 0]))[0] / (A1.T * M42 * A1)[0] - x0s / 3) and z((A2.T * M42 * sp.Matrix([x0s, 0]))[0] / (A2.T * M42 * A2)[0] - x0s / 3))

# ── 第5節 ──────────────────────────────────────────
mo, mc, kap = sp.symbols("m_1 m_2 kappa", positive=True)
M5 = sp.diag(mo, mc, mo); K5 = k * sp.Matrix([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
x5 = sp.Matrix(sp.symbols("y1:4", real=True))
check("5 ステップ1：U = (1/2)k(x2 − x1)² + (1/2)k(x3 − x2)² の K", sp.hessian(Rat(1, 2) * k * (x5[1] - x5[0])**2 + Rat(1, 2) * k * (x5[2] - x5[1])**2, list(x5)) == K5)
row1 = (k - mo * w2s) * ((2 * k - mc * w2s) * (k - mo * w2s) - k**2) - k**2 * (k - mo * w2s)
check("5 ステップ2：1行目で展開した式と、整理した形 (k − m1ω²)ω²(m1m2ω² − k(2m1 + m2))", z((K5 - w2s * M5).det() - row1) and z(row1 - (k - mo * w2s) * w2s * (mo * mc * w2s - k * (2 * mo + mc))))
was = k / mo * (1 + 2 * mo / mc)
check("5 ステップ2：根は 0、k/m1、(k/m1)(1 + 2m1/m2)", set(sp.solve((K5 - w2s * M5).det(), w2s)) == {0, k / mo, sp.simplify(was)} or all(z((K5 - ww * M5).det()) for ww in (0, k / mo, was)))
a0, as_, aa = sp.Matrix([1, 1, 1]), sp.Matrix([1, 0, -1]), sp.Matrix([1, -2 * mo / mc, 1])
check("5 ステップ3：形 (1,1,1)、(1,0,−1)、(1,−2m1/m2,1) がそれぞれの ω² の解", K5 * a0 == sp.zeros(3, 1) and sp.simplify((K5 - k / mo * M5) * as_) == sp.zeros(3, 1) and sp.simplify((K5 - was * M5) * aa) == sp.zeros(3, 1))
check("5 ステップ3：3つの形は M をはさんで直交（運動量の和 0）", z((a0.T * M5 * as_)[0]) and z((a0.T * M5 * aa)[0]) and z((as_.T * M5 * aa)[0]))
check("5 式を読む：m2 → ∞ で ω_a² → k/m1", z(sp.limit(was, mc, sp.oo) - k / mo))
check("5 ステップ4：比 √(1 + 8/3) = √(11/3) ≈ 1.91（16 : 12）", z(sp.sqrt(1 + 2 * Rat(16, 12)) - sp.sqrt(Rat(11, 3))) and close(math.sqrt(11 / 3), 1.91, 0.005))
check("5 ステップ4：7.0×10¹³ Hz は波長 4.3 μm、比 7.0/4.0 = 1.75（1.7〜1.8）", close(2.998e8 / 7.0e13 * 1e6, 4.3, 0.05) and 1.7 <= 7.0 / 4.0 <= 1.8)
check("5 ステップ4：実際の値（2349 cm⁻¹、1333〜1388 cm⁻¹）と、振動数 7.0×10¹³、4.0×10¹³ Hz", close(2349 * 2.998e10, 7.0e13, 0.05e13) and close(1333 * 2.998e10, 4.0e13, 0.05e13) and 1.69 <= 2349 / 1388 and 2349 / 1333 <= 1.77)
ell_ = sp.symbols("ell", positive=True)
v5 = sp.Matrix([1, -2, 1])
Ky = kap / ell_**2 * v5 * v5.T
beta = (x5[0] - 2 * x5[1] + x5[2]) / ell_
check("5 ステップ5：U = (1/2)κβ² = (1/2)yᵀK_y y、K_y = (κ/ℓ²)vvᵀ", z(Rat(1, 2) * kap * beta**2 - (x5.T * Ky * x5)[0] / 2))
arot = sp.Matrix([-1, 0, 1])
ab = sp.Matrix([1, -2 * mo / mc, 1])
check("5 ステップ6：平行移動 (1,1,1) と回転 (−1,0,1) は K_y a = 0", Ky * a0 == sp.zeros(3, 1) and Ky * arot == sp.zeros(3, 1))
check("5 ステップ6：a_b は2つと M で直交、M a_b = m1 v", z((arot.T * M5 * ab)[0]) and z((a0.T * M5 * ab)[0]) and sp.simplify(M5 * ab - mo * v5) == sp.zeros(3, 1))
wb2 = 2 * kap / (mo * ell_**2) * (1 + 2 * mo / mc)
check("5 ステップ6：ω_b² = (2κ/(m1ℓ²))(1 + 2m1/m2)、v·a_b = 2(1 + 2m1/m2)", sp.simplify((Ky - wb2 * M5) * ab) == sp.zeros(3, 1) and z(v5.dot(ab) - 2 * (1 + 2 * mo / mc)))
# 確認問題5.1
M51 = m * sp.eye(3); K51 = k * sp.Matrix([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
check("5.1 同じ質量で ω² = 0、k/m、3k/m、形 (1,1,1)、(1,0,−1)、(1,−2,1)", set(sp.solve((K51 - w2s * M51).det(), w2s)) == {0, k / m, 3 * k / m} and sp.simplify((K51 - 3 * k / m * M51) * sp.Matrix([1, -2, 1])) == sp.zeros(3, 1) and sp.simplify((K51 - k / m * M51) * sp.Matrix([1, 0, -1])) == sp.zeros(3, 1))
check("5.2 NH₃ 3·4 − 6 = 6、C₂H₂ 3·4 − 5 = 7、CH₄ 3·5 − 6 = 9、CO₂ 9 − 5 = 4、H₂O 9 − 6 = 3", (3 * 4 - 6, 3 * 4 - 5, 3 * 5 - 6, 9 - 5, 9 - 6) == (6, 7, 9, 4, 3))
Aa = sp.symbols("A", positive=True)
abn = sp.Matrix([1, -Rat(8, 3), 1])
check("5.3 CO₂ で a_b = (1, −8/3, 1)：O は半径 A、C は半径 (8/3)A、反対側", abn == ab.subs({mo: 16, mc: 12}) and abn[1] < 0)
check("5.3(3) 運動量の和：16·A·2 + 12·(−8/3)A = 0", z(16 * Aa * 2 + 12 * (-Rat(8, 3)) * Aa))
check("5 深追い注意：2.0×10¹³ Hz は波長 15 μm（667 cm⁻¹ は 2.0×10¹³ Hz）", close(2.998e8 / 2.0e13 * 1e6, 15, 0.1) and close(667 * 2.998e10, 2.0e13, 0.01e13))

# ── 第6節 ──────────────────────────────────────────
def Rz(a):
    return sp.Matrix([[sp.cos(a), -sp.sin(a), 0], [sp.sin(a), sp.cos(a), 0], [0, 0, 1]])


def Rx(a):
    return sp.Matrix([[1, 0, 0], [0, sp.cos(a), -sp.sin(a)], [0, sp.sin(a), sp.cos(a)]])


al_ = sp.symbols("alpha", real=True)
check("6 定義：R_z(α)、R_x(α) は RᵀR = I、det R = 1", sp.simplify(Rz(al_).T * Rz(al_)) == sp.eye(3) and sp.simplify(Rx(al_).T * Rx(al_)) == sp.eye(3) and sp.simplify(Rz(al_).det()) == 1 and sp.simplify(Rx(al_).det()) == 1)
ez = sp.Matrix([0, 0, 1]); ex = sp.Matrix([1, 0, 0]); ey = sp.Matrix([0, 1, 0])
h90 = pi / 2
check("6 ステップ3：x→z の順で (0,0,1)→(0,−1,0)→(1,0,0)、z→x の順で →(0,−1,0)", Rx(h90) * ez == sp.Matrix([0, -1, 0]) and Rz(h90) * Rx(h90) * ez == ex and Rx(h90) * Rz(h90) * ez == sp.Matrix([0, -1, 0]))
check("6 ステップ3：R_z(90°) は (x, y, z) を (−y, x, z) に", Rz(h90) * sp.Matrix([xs_, ys_, sp.Symbol("zz")]) == sp.Matrix([-ys_, xs_, sp.Symbol("zz")]))
e1_, e2_ = sp.symbols("epsilon_1 epsilon_2", real=True)
rr3 = sp.Matrix(sp.symbols("r1:4", real=True))
lin = lambda Mx: Mx.applyfunc(lambda u: sp.series(sp.series(u, e1_, 0, 2).removeO(), e2_, 0, 2).removeO())
d12 = (lin(Rz(e1_) * Rx(e2_)) - lin(Rx(e2_) * Rz(e1_))).applyfunc(sp.expand)
check("6 ステップ3：小さな回転の積の違いは ε1ε2 の2次の項だけ", all(sp.Poly(u, e1_, e2_).total_degree() >= 2 or u == 0 for u in d12))
first = (sp.eye(3) + e1_ * (Rz(e1_).diff(e1_).subs(e1_, 0)) + e2_ * (Rx(e2_).diff(e2_).subs(e2_, 0))) * rr3
check("6 ステップ3：1次では r → r + (ε1 e_z + ε2 e_x) × r", sp.simplify(first - (rr3 + (e1_ * ez + e2_ * ex).cross(rr3))) == sp.zeros(3, 1))
phs, ths, pss = sp.symbols("phi theta psi", real=True)
Rs = Rz(phs) * Rx(ths) * Rz(pss)
e3s = Rs * ez
check("6 ステップ4：e3 = (sin φ sin θ, −cos φ sin θ, cos θ)", sp.simplify(e3s - sp.Matrix([sp.sin(phs) * sp.sin(ths), -sp.cos(phs) * sp.sin(ths), sp.cos(ths)])) == sp.zeros(3, 1))
eNs = Rz(phs) * ex
check("6 ステップ5：e_N = (cos φ, sin φ, 0) は e3 と e_z に垂直、e_N·e1 = cos ψ", z(eNs.dot(e3s)) and eNs[2] == 0 and z(eNs.dot(Rs * ex) - sp.cos(pss)))
check("6 ステップ5：R_x(θ)R_z(ψ)e_x = (cos ψ, sin ψ cos θ, sin ψ sin θ)", sp.simplify(Rx(ths) * Rz(pss) * ex - sp.Matrix([sp.cos(pss), sp.sin(pss) * sp.cos(ths), sp.sin(pss) * sp.sin(ths)])) == sp.zeros(3, 1))
check("6 よくある誤解：θ = 0 で R = R_z(φ + ψ)", sp.simplify(Rs.subs(ths, 0) - Rz(phs + pss)) == sp.zeros(3, 3))
check("6 ステップ7：Rᵀe_z = (sin θ sin ψ, sin θ cos ψ, cos θ)、Rᵀe_N = (cos ψ, −sin ψ, 0)", sp.simplify(Rs.T * ez - sp.Matrix([sp.sin(ths) * sp.sin(pss), sp.sin(ths) * sp.cos(pss), sp.cos(ths)])) == sp.zeros(3, 1) and sp.simplify(Rs.T * eNs - sp.Matrix([sp.cos(pss), -sp.sin(pss), 0])) == sp.zeros(3, 1))
phf, thf2, psf = fn("phi"), fn("theta"), fn("psi")
Rf = Rz(phf) * Rx(thf2) * Rz(psf)
Wb = sp.simplify(Rf.T * Rf.diff(t))
wbody = sp.Matrix([Wb[2, 1], Wb[0, 2], Wb[1, 0]])
wth = sp.Matrix([D(phf) * sp.sin(thf2) * sp.sin(psf) + D(thf2) * sp.cos(psf), D(phf) * sp.sin(thf2) * sp.cos(psf) - D(thf2) * sp.sin(psf), D(phf) * sp.cos(thf2) + D(psf)])
check("6 定理：RᵀṘ から求めた物体の軸の角速度が、ω1、ω2、ω3 の式と一致", sp.simplify(wbody - wth) == sp.zeros(3, 1))
Ws = sp.simplify(Rf.diff(t) * Rf.T)
wspace = sp.Matrix([Ws[2, 1], Ws[0, 2], Ws[1, 0]])
check("6 ステップ6：空間の成分で ω = φ̇ e_z + θ̇ e_N + ψ̇ e3", sp.simplify(wspace - (D(phf) * ez + D(thf2) * Rz(phf) * ex + D(psf) * Rf * ez)) == sp.zeros(3, 1))
check("6 定理：ω1² + ω2² = φ̇² sin²θ + θ̇²", z(sp.simplify(wth[0]**2 + wth[1]**2 - (D(phf)**2 * sp.sin(thf2)**2 + D(thf2)**2))))
# 確認問題6.1
R61 = Rz(h90) * Rx(h90) * Rz(0)
check("6.1(1) 3つの点：座標 9、距離の条件 3、自由度 6", 9 - 3 == 6)
check("6.1(2) (90°, 90°, 0) で R = [[0,0,1],[1,0,0],[0,1,0]]、e1 = e_y、e2 = e_z、e3 = e_x", R61 == sp.Matrix([[0, 0, 1], [1, 0, 0], [0, 1, 0]]) and R61[:, 0] == ey and R61[:, 1] == ez and R61[:, 2] == ex)
check("6.1(3) e3 の式に φ = θ = 90° を入れると (1, 0, 0)", e3s.subs({phs: h90, ths: h90}) == ex)
# 確認問題6.2
Om6, s6, th0 = sp.symbols("Omega s theta_0", real=True)
w62 = wth.subs({D(phf): Om6, D(thf2): 0, D(psf): s6, thf2: th0})
check("6.2(1) ω = (Ω sin θ0 sin ψ, Ω sin θ0 cos ψ, Ω cos θ0 + s)", sp.simplify(w62 - sp.Matrix([Om6 * sp.sin(th0) * sp.sin(psf), Om6 * sp.sin(th0) * sp.cos(psf), Om6 * sp.cos(th0) + s6])) == sp.zeros(3, 1))
check("6.2(2) |ω|² = Ω² + s² + 2Ωs cos θ0（ψ によらない）", z(sp.simplify(w62.dot(w62) - (Om6**2 + s6**2 + 2 * Om6 * s6 * sp.cos(th0)))))
check("6.3(1) R_z(φ)R_z(ψ) = R_z(φ + ψ)", sp.simplify(Rz(phs) * Rz(pss) - Rz(phs + pss)) == sp.zeros(3, 3))
thd_ = sp.Symbol("thd")
check("6.3(2) θ = 0 で ω = (θ̇ cos ψ, −θ̇ sin ψ, φ̇ + ψ̇)", sp.simplify(wth.subs(D(thf2), thd_).subs(thf2, 0) - sp.Matrix([thd_ * sp.cos(psf), -thd_ * sp.sin(psf), D(phf) + D(psf)])) == sp.zeros(3, 1))

# ── 第7節 ──────────────────────────────────────────
def inertia(points):
    I = sp.zeros(3, 3)
    for mass, r in points:
        r = sp.Matrix(r)
        I += mass * (r.dot(r) * sp.eye(3) - r * r.T)
    return I


aa_, bb_, om_ = sp.symbols("a b omega", positive=True)
Idb = inertia([(m, (aa_, 0, bb_)), (m, (-aa_, 0, -bb_))])
Ldb = Idb * sp.Matrix([0, 0, om_])
check("7 ステップ2：L = 2mω(−ab, 0, a²)、棒の向き (a, 0, b) に垂直", sp.simplify(Ldb - 2 * m * om_ * sp.Matrix([-aa_ * bb_, 0, aa_**2])) == sp.zeros(3, 1) and z(Ldb.dot(sp.Matrix([aa_, 0, bb_]))))
rv_ = sp.Matrix(sp.symbols("x1:4", real=True)); wv_ = sp.Matrix(sp.symbols("w1:4", real=True))
lhs = rv_.cross(wv_.cross(rv_))
check("7 ステップ1：r × (ω × r) = |r|²ω − (r·ω)r", sp.simplify(lhs - (rv_.dot(rv_) * wv_ - rv_.dot(wv_) * rv_)) == sp.zeros(3, 1))
Ir = rv_.dot(rv_) * sp.eye(3) - rv_ * rv_.T
check("7 ステップ3：L_i = Σ_j (|r|²δ_ij − x_i x_j) ω_j", sp.simplify(Ir * wv_ - lhs) == sp.zeros(3, 1))
check("7 ステップ4：|ω × r|² = ω·(r × (ω × r)) = ωᵀ I ω（1点）", z(wv_.cross(rv_).dot(wv_.cross(rv_)) - wv_.dot(lhs)) and z((wv_.T * Ir * wv_)[0] - wv_.dot(lhs)))
check("7 式を読む：棒の慣性テンソル 2m[[b², 0, −ab], [0, a² + b², 0], [−ab, 0, a²]]", sp.simplify(Idb - 2 * m * sp.Matrix([[bb_**2, 0, -aa_ * bb_], [0, aa_**2 + bb_**2, 0], [-aa_ * bb_, 0, aa_**2]])) == sp.zeros(3, 3))
check("7 ステップ6：棒の向きは固有値0、垂直な向きは 2m(a² + b²)（縮退）", sp.simplify(Idb * sp.Matrix([aa_, 0, bb_])) == sp.zeros(3, 1) and sp.simplify(Idb * sp.Matrix([0, 1, 0]) - 2 * m * (aa_**2 + bb_**2) * sp.Matrix([0, 1, 0])) == sp.zeros(3, 1) and sp.simplify(Idb * sp.Matrix([-bb_, 0, aa_]) - 2 * m * (aa_**2 + bb_**2) * sp.Matrix([-bb_, 0, aa_])) == sp.zeros(3, 1))
# 例題 直方体（体積積分）
Mb, ab_, bb2, cb = sp.symbols("M a b c", positive=True)
X, Y, Z = sp.symbols("X Y Z", real=True)
rho_b = Mb / (ab_ * bb2 * cb)
integ = lambda f: sp.integrate(sp.integrate(sp.integrate(rho_b * f, (X, -ab_ / 2, ab_ / 2)), (Y, -bb2 / 2, bb2 / 2)), (Z, -cb / 2, cb / 2))
check("7 例題：∫y² dy（−b/2〜b/2）= b³/12、ρ∫y² dV = Mb²/12", z(sp.integrate(Y**2, (Y, -bb2 / 2, bb2 / 2)) - bb2**3 / 12) and z(integ(Y**2) - Mb * bb2**2 / 12))
check("7 例題：I1 = M(b² + c²)/12、I2 = M(a² + c²)/12、I3 = M(a² + b²)/12、慣性乗積 0", z(integ(Y**2 + Z**2) - Mb * (bb2**2 + cb**2) / 12) and z(integ(X**2 + Z**2) - Mb * (ab_**2 + cb**2) / 12) and z(integ(X**2 + Y**2) - Mb * (ab_**2 + bb2**2) / 12) and z(integ(X * Y)) and z(integ(X * Z)))
# ステップ7：I' = R I Rᵀ（定義から直接計算したものと一致）
Rrand = sp.Matrix(Rz(sp.Rational(3, 10)) * Rx(sp.Rational(7, 10)))
pts = [(1, (1, 2, 0)), (2, (-1, 0, 3)), (3, (0, -2, 1))]
Iorig = inertia(pts)
Irot = inertia([(mm, tuple(Rrand * sp.Matrix(r))) for mm, r in pts])
check("7 ステップ7：回した座標での慣性テンソル = R I Rᵀ", sp.simplify(Irot - Rrand * Iorig * Rrand.T) == sp.zeros(3, 3))
check("7 手が止まり：I0 δ はどの R でも I0 δ", sp.simplify(Rrand * (5 * sp.eye(3)) * Rrand.T - 5 * sp.eye(3)) == sp.zeros(3, 3))
check("7 手が止まり：重心のまわりの立方体は (Ma²/6) δ", z(integ(Y**2 + Z**2).subs({bb2: ab_, cb: ab_}) - Mb * ab_**2 / 6))
# 確認問題7.1
I71 = inertia([(m, (aa_, aa_, 0)), (m, (-aa_, -aa_, 0))])
check("7.1(1) I_xx = I_yy = 2ma²、I_zz = 4ma²、I_xy = −2ma²", I71 == m * aa_**2 * sp.Matrix([[2, -2, 0], [-2, 2, 0], [0, 0, 4]]))
L71 = I71 * sp.Matrix([om_, 0, 0])
cosang = L71.dot(sp.Matrix([1, 0, 0])) / sp.sqrt(L71.dot(L71))
check("7.1(2) L = 2ma²ω(1, −1, 0)、ω とのなす角 45°", sp.simplify(L71 - 2 * m * aa_**2 * om_ * sp.Matrix([1, -1, 0])) == sp.zeros(3, 1) and z(cosang - 1 / sp.sqrt(2)))
check("7.1(3) 主軸 (1,1,0)/√2 で 0、(−1,1,0)/√2 と e_z で 4ma²", I71 * sp.Matrix([1, 1, 0]) == sp.zeros(3, 1) and sp.simplify(I71 * sp.Matrix([-1, 1, 0]) - 4 * m * aa_**2 * sp.Matrix([-1, 1, 0])) == sp.zeros(3, 1) and sp.simplify(I71 * sp.Matrix([0, 0, 1]) - 4 * m * aa_**2 * sp.Matrix([0, 0, 1])) == sp.zeros(3, 1))
# 確認問題7.2 立方体の頂点
rho_c = Mb / ab_**3
intc = lambda f: sp.integrate(sp.integrate(sp.integrate(rho_c * f, (X, 0, ab_)), (Y, 0, ab_)), (Z, 0, ab_))
Icube = sp.Matrix([[intc(Y**2 + Z**2), -intc(X * Y), -intc(X * Z)], [-intc(X * Y), intc(X**2 + Z**2), -intc(Y * Z)], [-intc(X * Z), -intc(Y * Z), intc(X**2 + Y**2)]])
check("7.2(1) I_xx = 2Ma²/3、I_xy = −Ma²/4", z(Icube[0, 0] - 2 * Mb * ab_**2 / 3) and z(Icube[0, 1] + Mb * ab_**2 / 4))
check("7.2(2) (1,1,1) で Ma²/6、それに垂直な向きで 11Ma²/12（縮退）", sp.simplify(Icube * sp.Matrix([1, 1, 1]) - Mb * ab_**2 / 6 * sp.Matrix([1, 1, 1])) == sp.zeros(3, 1) and sp.simplify(Icube * sp.Matrix([1, -1, 0]) - 11 * Mb * ab_**2 / 12 * sp.Matrix([1, -1, 0])) == sp.zeros(3, 1) and sp.simplify(Icube * sp.Matrix([1, 1, -2]) - 11 * Mb * ab_**2 / 12 * sp.Matrix([1, 1, -2])) == sp.zeros(3, 1))
# 確認問題7.3
P73 = sp.Matrix([[1, -1, 0], [1, 1, 0], [0, 0, sp.sqrt(2)]]) / sp.sqrt(2)
R73 = P73.T
check("7.3 R I Rᵀ = diag(0, 4ma², 4ma²)（7.1(3) と同じ主慣性モーメント）", sp.simplify(R73 * I71 * R73.T - sp.diag(0, 4 * m * aa_**2, 4 * m * aa_**2)) == sp.zeros(3, 3))
dvec = sp.Matrix(sp.symbols("d1:4", real=True))
Ishift = inertia([(m, tuple(sp.Matrix(r) + dvec)) for r in [(1, 0, 0), (-1, 0, 0)]]) - inertia([(m, (1, 0, 0)), (m, (-1, 0, 0))])
check("7 深追い注意：重心から d ずらすと M(|d|²δ − d dᵀ) だけ増える（重心が原点の2点で）", sp.simplify(Ishift - 2 * m * (dvec.dot(dvec) * sp.eye(3) - dvec * dvec.T)) == sp.zeros(3, 3))

# ── 第8節 ──────────────────────────────────────────
I1s, I2s, I3s = sp.symbols("I_1 I_2 I_3", positive=True)
w1s, w2s_, w3s = sp.symbols("omega_1 omega_2 omega_3", real=True)
wv8 = sp.Matrix([w1s, w2s_, w3s]); Lv8 = sp.Matrix([I1s * w1s, I2s * w2s_, I3s * w3s])
check("8 ステップ3：ω × L = ((I3 − I2)ω2ω3, (I1 − I3)ω3ω1, (I2 − I1)ω1ω2)", sp.simplify(wv8.cross(Lv8) - sp.Matrix([(I3s - I2s) * w2s_ * w3s, (I1s - I3s) * w3s * w1s, (I2s - I1s) * w1s * w2s_])) == sp.zeros(3, 1))
wd = [-(I3s - I2s) * w2s_ * w3s / I1s, -(I1s - I3s) * w3s * w1s / I2s, -(I2s - I1s) * w1s * w2s_ / I3s]
check("8 ステップ4：N = 0 で dT/dt = 0、d|L|²/dt = 0", z(I1s * w1s * wd[0] + I2s * w2s_ * wd[1] + I3s * w3s * wd[2]) and z(I1s**2 * w1s * wd[0] + I2s**2 * w2s_ * wd[1] + I3s**2 * w3s * wd[2]))
Om8, e1s, e2s = sp.symbols("Omega epsilon_1 epsilon_2", real=True)
lin1 = (I2s - I3s) * Om8 * e2s / I1s
lin2 = (I3s - I1s) * Om8 * e1s / I2s
check("8 ステップ5：ε̈1 = (I2 − I3)(I3 − I1)Ω²ε1/(I1I2)", z(sp.diff(lin1, e2s) * lin2 - (I2s - I3s) * (I3s - I1s) * Om8**2 * e1s / (I1s * I2s)))
coef = lambda a, b, c: (b - c) * (c - a)   # 軸 c のまわり、ほかが a、b
check("8 ステップ5：I3 が最大・最小なら係数 < 0、中間なら > 0（1, 2, 3 の例）", coef(1, 2, 3) < 0 and coef(2, 3, 1) < 0 and coef(1, 3, 2) > 0)
# 図8.2
solf = solve_ivp(lambda tt, w: [(2 - 3) * w[1] * w[2] / 1, (3 - 1) * w[2] * w[0] / 2, (1 - 2) * w[0] * w[1] / 3], (0, 40), [0.02, 1.0, 0.02], t_eval=np.linspace(0, 40, 401), rtol=1e-11, atol=1e-12)
tsf = np.linspace(0, 40, 401)
flips = tsf[np.where(np.diff(np.sign(solf.y[1])) != 0)[0]]
check("8 図8.2：ω2 の符号の反転は Ωt ≈ 9.71、26.86（およそ 10 と 27。0.1 刻みで拾う）", len(flips) == 2 and close(flips[0], 9.71, 0.15) and close(flips[1], 26.86, 0.15))
src8 = open(__file__.replace("checks/check_v13.py", "sec08.typ")).read()
okf = True
for nm, row in (("w1d", 0), ("w2d", 1), ("w3d", 2)):
    arr = np.array([float(u) for u in src8.split(f"#let {nm} = (")[1].split(")")[0].split(",")])
    okf &= len(arr) == 201 and np.max(np.abs(arr - solf.y[row][::2])) < 0.0011
check("8 図8.2：図に埋めこんだ ω1、ω2、ω3 が数値解と一致（201 点）", okf)
Tf = 0.5 * (solf.y[0]**2 + 2 * solf.y[1]**2 + 3 * solf.y[2]**2)
check("8 ステップ6：数値解で運動エネルギーと |L|² が一定", np.ptp(Tf) < 1e-8 and np.ptp(solf.y[0]**2 + 4 * solf.y[1]**2 + 9 * solf.y[2]**2) < 1e-8)
# ステップ7 対称な物体
Ab, dl, w3c = sp.symbols("A delta omega_3", real=True)
Omb = (I3s - I1s) / I1s * w3c
w1t, w2t = Ab * sp.cos(Omb * t + dl), Ab * sp.sin(Omb * t + dl)
check("8 ステップ7：ω1 = A cos(Ω_b t + δ)、ω2 = A sin(…) が I1 = I2 のオイラーの運動方程式を満たす", z(I1s * D(w1t) + (I3s - I1s) * w2t * w3c) and z(I1s * D(w2t) + (I1s - I3s) * w3c * w1t))
check("8 例題・8.2(1) 周期 = 305 日（Ω_b = ω3/305）", close(2 * math.pi / ((1 / 305) * 2 * math.pi), 305, 1e-9))
# 確認問題8.1
I0 = 1
lam3 = math.sqrt(-coef(1, 2, 3) / (1 * 2))
check("8.1(1) 主軸3のまわり：角振動数 Ω√((3−1)(3−2)/(1·2)) = Ω", close(lam3, 1.0, 1e-12))
e2b, e3b = sp.symbols("e2 e3")
# 軸1のまわり：I2 ε̇2 = (I3 − I1)Ωε3、I3 ε̇3 = (I1 − I2)Ωε2
k1 = (3 - 1) * (1 - 2) / (2 * 3)
check("8.1(2) 主軸1のまわり：ε̈2 = (I3 − I1)(I1 − I2)Ω²ε2/(I2I3) = −Ω²ε2/3、角振動数 Ω/√3", close(k1, -1 / 3, 1e-12))
k2 = (2 - 3) * (1 - 2) / (1 * 3)
check("8.1(3) 主軸2のまわり：ε̈1 = (I2 − I3)(I1 − I2)Ω²ε1/(I1I3) = Ω²ε1/3、λ = Ω/√3", close(k2, 1 / 3, 1e-12))
# 確認問題8.3
L83 = 2 * m * om_ * sp.Matrix([-aa_ * bb_, 0, aa_**2])
N83 = sp.Matrix([0, 0, om_]).cross(L83)
check("8.3(1) N = ω × L = −2mabω² e_y（物体といっしょに回る）", sp.simplify(N83 - sp.Matrix([0, -2 * m * aa_ * bb_ * om_**2, 0])) == sp.zeros(3, 1))
check("8.3(2) |N| = 2 × 0.10 × 0.20 × 0.050 × 50² = 5.0 N·m", close(2 * 0.10 * 0.20 * 0.050 * 50**2, 5.0, 1e-9))
# 深追い注意：ψ のラグランジュ方程式 = オイラーの3つめの式
T8 = Rat(1, 2) * (I1s * wth[0]**2 + I2s * wth[1]**2 + I3s * wth[2]**2)
ELps = sp.diff(dLdqd(T8, [phf, thf2, psf], 2), t) - dLdq(T8, [phf, thf2, psf], 2)
check("8 深追い注意：ψ のラグランジュ方程式 = I3ω̇3 + (I2 − I1)ω1ω2", z(sp.simplify(ELps - (I3s * D(wth[2]) + (I2s - I1s) * wth[0] * wth[1]))))
check("8 深追い注意：∂ω1/∂ψ = ω2、∂ω2/∂ψ = −ω1", z(sp.diff(wth[0], psf) - wth[1]) and z(sp.diff(wth[1], psf) + wth[0]))

# ── 第9節 ──────────────────────────────────────────
I1t, I3t, Mt, gt, dt_ = sp.symbols("I_1 I_3 M g d", positive=True)
qs9 = [phf, thf2, psf]
Ltop = Rat(1, 2) * I1t * (D(thf2)**2 + D(phf)**2 * sp.sin(thf2)**2) + Rat(1, 2) * I3t * (D(psf) + D(phf) * sp.cos(thf2))**2 - Mt * gt * dt_ * sp.cos(thf2)
Tth = Rat(1, 2) * I1t * (wth[0]**2 + wth[1]**2) + Rat(1, 2) * I3t * wth[2]**2
check("9 ステップ1：T = (1/2)I1(ω1² + ω2²) + (1/2)I3ω3² = (1/2)I1(θ̇² + φ̇² sin²θ) + (1/2)I3(ψ̇ + φ̇ cos θ)²", z(sp.simplify(Tth - (Ltop + Mt * gt * dt_ * sp.cos(thf2)))))
pps_ = dLdqd(Ltop, qs9, 2); pph_ = dLdqd(Ltop, qs9, 0)
check("9 ステップ2：φ、ψ は循環座標、p_ψ = I3ω3、p_φ = I1φ̇ sin²θ + I3ω3 cos θ", dLdq(Ltop, qs9, 0) == 0 and dLdq(Ltop, qs9, 2) == 0 and z(pps_ - I3t * wth[2]) and z(pph_ - (I1t * D(phf) * sp.sin(thf2)**2 + I3t * wth[2] * sp.cos(thf2))))
Rtop = Rz(phf) * Rx(thf2) * Rz(psf)
Lspace = Rtop * sp.Matrix([I1t * wth[0], I1t * wth[1], I3t * wth[2]])
check("9.1(1)(2) L·e_z = p_φ、L·e3 = I3ω3 = p_ψ", z(sp.simplify(Lspace[2] - pph_)) and z(sp.simplify(Lspace.dot(Rtop * ez) - pps_)))
check("9.1 e_z の物体の軸の成分 (sin θ sin ψ, sin θ cos ψ, cos θ) を使った式", z(sp.simplify(I1t * wth[0] * sp.sin(thf2) * sp.sin(psf) + I1t * wth[1] * sp.sin(thf2) * sp.cos(psf) + I3t * wth[2] * sp.cos(thf2) - pph_)))
# ステップ3 エネルギー
Pf, Ps, thx, thdx = sp.symbols("p_phi p_psi thetax thetadx", real=True)
phdot = (Pf - Ps * sp.cos(thx)) / (I1t * sp.sin(thx)**2)
Ex_ = Rat(1, 2) * I1t * (thdx**2 + phdot**2 * sp.sin(thx)**2) + Ps**2 / (2 * I3t) + Mt * gt * dt_ * sp.cos(thx)
Ueff = (Pf - Ps * sp.cos(thx))**2 / (2 * I1t * sp.sin(thx)**2) + Mt * gt * dt_ * sp.cos(thx)
check("9 ステップ3：E' = E − p_ψ²/(2I3) = (1/2)I1θ̇² + U_eff(θ)", z(sp.simplify(Ex_ - Ps**2 / (2 * I3t) - (Rat(1, 2) * I1t * thdx**2 + Ueff))))
check("9 ステップ3：(1/2)I1φ̇² sin²θ = (p_φ − p_ψ cos θ)²/(2I1 sin²θ)", z(sp.simplify(Rat(1, 2) * I1t * phdot**2 * sp.sin(thx)**2 - (Pf - Ps * sp.cos(thx))**2 / (2 * I1t * sp.sin(thx)**2))))
ELth = sp.diff(dLdqd(Ltop, qs9, 1), t) - dLdq(Ltop, qs9, 1)
check("9 ステップ6：I1θ̈ = I1φ̇² sin θ cos θ − I3ω3φ̇ sin θ + Mgd sin θ", z(sp.simplify(ELth - (I1t * D(D(thf2)) - I1t * D(phf)**2 * sp.sin(thf2) * sp.cos(thf2) + I3t * wth[2] * D(phf) * sp.sin(thf2) - Mt * gt * dt_ * sp.sin(thf2)))))
# 一定の傾き：2次方程式の解、速いこまの近似
th0s, w3s_, phd_ = sp.symbols("theta_0 omega_3 phidot", positive=True)
quad = I1t * sp.cos(th0s) * phd_**2 - I3t * w3s_ * phd_ + Mt * gt * dt_
roots = [(I3t * w3s_ + sg * sp.sqrt(I3t**2 * w3s_**2 - 4 * I1t * Mt * gt * dt_ * sp.cos(th0s))) / (2 * I1t * sp.cos(th0s)) for sg in (1, -1)]
check("9 ステップ6：φ̇ = (I3ω3 ± √(I3²ω3² − 4I1Mgd cos θ0))/(2I1 cos θ0) は2次方程式の解", all(z(sp.simplify(quad.subs(phd_, r))) for r in roots))
eps_ = sp.symbols("eta", positive=True)   # 1/ω3 を小さくする
slow = roots[1].subs(w3s_, 1 / eps_)
check("9 ステップ7：速いこまで、遅い解 → Mgd/(I3ω3)、速い解 → I3ω3/(I1 cos θ0)", z(sp.limit(slow / eps_, eps_, 0) - Mt * gt * dt_ / I3t) and z(sp.limit(roots[0].subs(w3s_, 1 / eps_) * eps_, eps_, 0) - I3t / (I1t * sp.cos(th0s))))
# 図9.2・9.3（I1 = 1、Mgd = 1、p_ψ = 3、はじめ θ = 50°）
from scipy.optimize import brentq
ppf_c = 3 * math.cos(math.radians(50))
Un = lambda th, ppf=ppf_c: (ppf - 3 * math.cos(th))**2 / (2 * math.sin(th)**2) + math.cos(th)
th2n = brentq(lambda th: Un(th) - Un(math.radians(50)), math.radians(50) + 1e-6, 2.5)
check("9 図9.2：E' = U_eff(50°) との交点 θ2 ≈ 62°、谷の底 ≈ 0.975 rad", close(math.degrees(th2n), 62.0, 0.2) and close(min(np.linspace(0.8, 1.2, 4001), key=Un), 0.9746, 0.002))
def toprun(phd0):
    ppf = 1.0 * phd0 * math.sin(math.radians(50))**2 + 3 * math.cos(math.radians(50))
    def f(tt, y):
        th, thd, ph = y
        phd = (ppf - 3 * math.cos(th)) / math.sin(th)**2
        return [thd, phd**2 * math.sin(th) * math.cos(th) - 3 * phd * math.sin(th) + math.sin(th), phd]
    sol = solve_ivp(f, (0, 12), [math.radians(50), 0, 0], t_eval=np.linspace(0, 12, 241), rtol=1e-11, atol=1e-12)
    th, ph = sol.y[0], sol.y[2]
    phd = (ppf - 3 * np.cos(th)) / np.sin(th)**2
    return th, ph, phd
src9 = open(__file__.replace("checks/check_v13.py", "sec09.typ")).read()
okp = True
types = {}
for nm, phd0 in (("pa", 0.5), ("pb", -0.5), ("pc", 0.0)):
    th, ph, phd = toprun(phd0)
    txt = src9.split(f"#let {nm} = (")[1].split("\n")[0].rstrip(")")
    pts = [tuple(float(u) for u in q.strip("() ").split(",")) for q in txt.split("), (")]
    arr = np.array(pts)
    okp &= len(arr) == 241 and np.max(np.abs(arr[:, 0] - ph)) < 0.002 and np.max(np.abs(arr[:, 1] - np.degrees(th))) < 0.01
    types[nm] = (phd.min(), phd.max(), np.degrees(th.min()), np.degrees(th.max()))
check("9 図9.3：図に埋めこんだ道筋が数値解と一致（3通り、241 点）", okp)
check("9 図9.3：(a) φ̇ はいつも正、(b) φ̇ の符号が変わる、(c) θ1 で φ̇ = 0（最小が 0）", types["pa"][0] > 0.2 and types["pb"][0] < 0 < types["pb"][1] and abs(types["pc"][0]) < 1e-6 and types["pc"][1] > 0)
check("9 図9.3：傾きの範囲 (a) 45〜50°、(b) 50〜77°、(c) 50〜62°", close(types["pa"][2], 45.2, 0.2) and close(types["pb"][3], 77.2, 0.3) and close(types["pc"][3], 62.0, 0.2))
# 確認問題9.2
Mn, dn, I3n, w3n, I1n, gn = 0.10, 0.040, 5.0e-5, 188.0, 2.0e-4, 9.8
an = I3n * w3n; bn = 4 * I1n * Mn * gn * dn * 0.5
slown = (an - math.sqrt(an**2 - bn)) / (2 * I1n * 0.5); fastn = (an + math.sqrt(an**2 - bn)) / (2 * I1n * 0.5)
check("9.2(1) 遅い解 ≈ 4.4 rad/s、速い解 ≈ 90 rad/s", close(slown, 4.37, 0.01) and close(fastn, 89.6, 0.1))
check("9.2(2) 近似 Mgd/(I3ω3) ≈ 4.2 rad/s（約 5% 小さい）", close(Mn * gn * dn / an, 4.17, 0.01) and close(1 - Mn * gn * dn / an / slown, 0.046, 0.005))
check("9.2(3) ω3 ≥ √(4I1Mgd cos θ0)/I3 ≈ 79 rad/s", close(math.sqrt(bn) / I3n, 79.2, 0.1))
# 確認問題9.3
Pp = sp.symbols("p", positive=True)
U93 = (Pp - Pp * sp.cos(thx))**2 / (2 * I1t * sp.sin(thx)**2) + Mt * gt * dt_ * sp.cos(thx)
ser93 = sp.series(U93, thx, 0, 4).removeO()
check("9.3(1) U_eff ≈ Mgd + (p_ψ²/(8I1) − Mgd/2)θ²", z(sp.simplify(ser93 - (Mt * gt * dt_ + (Pp**2 / (8 * I1t) - Mt * gt * dt_ / 2) * thx**2))))
check("9.3(1) (1 − cos θ)/sin θ = tan(θ/2)（いくつかの θ で）", all(close((1 - math.cos(v)) / math.sin(v), math.tan(v / 2), 1e-12) for v in (0.1, 0.7, 1.3, 2.9)))
check("9.3(2)(3) ω3 > 2√(I1Mgd)/I3 ≈ 112 rad/s（おもちゃのこま）", close(2 * math.sqrt(I1n * Mn * gn * dn) / I3n, 112.0, 0.1))

# ── 入口テスト ──────────────────────────
xx, yy, e_ = sp.symbols("x y e_", real=True)
rot = sp.Matrix([[sp.cos(e_), -sp.sin(e_)], [sp.sin(e_), sp.cos(e_)]]) * sp.Matrix([xx, yy])
rot1 = rot.applyfunc(lambda q: sp.series(q, e_, 0, 2).removeO())
check("入口1(1) 角 ε の回転：(x − εy, y + εx)", z(rot1[0] - (xx - e_ * yy)) and z(rot1[1] - (yy + e_ * xx)))
av, bv, cv = sp.Matrix([1, 2, 0]), sp.Matrix([0, 1, 1]), sp.Matrix([1, 0, 1])
check("入口1(2) a×(b×c) = b(a·c) − c(a·b) = (−2, 1, −1)", av.cross(bv.cross(cv)) == sp.Matrix([-2, 1, -1]) == bv * av.dot(cv) - cv * av.dot(bv))
fxy = xx**3 * yy**2
check("入口2(1) ∂²f/∂x∂y = ∂²f/∂y∂x = 6x²y", z(sp.diff(fxy, xx, yy) - 6 * xx**2 * yy) and z(sp.diff(fxy, yy, xx) - 6 * xx**2 * yy))
tt = sp.Symbol("tt")
chain = (sp.diff(fxy, xx) * 1 + sp.diff(fxy, yy) * 2 * tt).subs({xx: tt, yy: tt**2})
check("入口2(2) 連鎖律で df/dt = 7t⁶（直接の微分とも一致）", z(chain - 7 * tt**6) and z(sp.diff((tt**3) * (tt**2)**2, tt) - 7 * tt**6))
rr, phh = fn("r"), fn("phi")
Ue = sp.Function("U")
Lc = Rat(1, 2) * m * (sp.diff(rr, t)**2 + rr**2 * sp.diff(phh, t)**2) - Ue(rr)
check("入口3(1) p_r = mṙ、p_φ = mr²φ̇（φ は循環座標）", z(dLdqd(Lc, [rr, phh], 0) - m * sp.diff(rr, t)) and z(dLdqd(Lc, [rr, phh], 1) - m * rr**2 * sp.diff(phh, t)) and z(dLdq(Lc, [rr, phh], 1)))
check("入口3(2) m r̈ − m r φ̇² + U'(r) = 0", z(EL(Lc, [rr, phh])[0] - (m * sp.diff(rr, t, 2) - m * rr * sp.diff(phh, t)**2 + sp.diff(Ue(rr), rr))))
A4 = sp.Matrix([[2, 1], [1, 2]])
Q4 = sp.Matrix([[1, 1], [-1, 1]]) / sp.sqrt(2)
check("入口4 固有値 1、3、QᵀAQ = diag(1, 3)、正定値", sorted(A4.eigenvals().keys()) == [1, 3] and sp.simplify(Q4.T * A4 * Q4) == sp.diag(1, 3) and (Q4.T * Q4) == sp.eye(2))
aa, bb, ww, MM, LL = sp.symbols("a b omega M L", positive=True)
rv = sp.Matrix([aa, 0, bb]); wv = sp.Matrix([0, 0, ww])
vv = wv.cross(rv)
check("入口5(1) v = (0, aω, 0)、r × mv = m(−abω, 0, a²ω)", vv == sp.Matrix([0, aa * ww, 0]) and sp.simplify(rv.cross(m * vv) - m * sp.Matrix([-aa * bb * ww, 0, aa**2 * ww])) == sp.zeros(3, 1))
xr = sp.Symbol("xr", real=True)
check("入口5(2) 細い棒 Mℓ²/12", z(sp.integrate(MM / LL * xr**2, (xr, -LL / 2, LL / 2)) - MM * LL**2 / 12))

# ── 到達テスト ──────────────────────────
m1t, m2t, gT = sp.symbols("m1 m2 g", positive=True)
X1, Y1, Z1, X2, Y2, Z2 = [fn(nm) for nm in ("X1", "Y1", "Z1", "X2", "Y2", "Z2")]
Ut = sp.Function("U")
LT = Rat(1, 2) * m1t * (sp.diff(X1, t)**2 + sp.diff(Y1, t)**2 + sp.diff(Z1, t)**2) + Rat(1, 2) * m2t * (sp.diff(X2, t)**2 + sp.diff(Y2, t)**2 + sp.diff(Z2, t)**2) - m1t * gT * Z1 - m2t * gT * Z2 - Ut(sp.sqrt((X1 - X2)**2 + (Y1 - Y2)**2 + (Z1 - Z2)**2))
MT = m1t + m2t
# (1) 重心と相対位置
Xc, xr_ = sp.symbols("Xc xr")
Vc, vr = sp.symbols("Vc vr")
ke = Rat(1, 2) * m1t * (Vc + m2t / MT * vr)**2 + Rat(1, 2) * m2t * (Vc - m1t / MT * vr)**2
check("到達1(1) 運動エネルギー = (1/2)MV² + (1/2)μv²（交差項なし）", z(ke - (Rat(1, 2) * MT * Vc**2 + Rat(1, 2) * m1t * m2t / MT * vr**2)))
# (2) z 軸のまわりの回転で δL = 0、x 軸のまわりでは δL = −εMgY
Lz = LT.subs({X1: X1 - eps * Y1, Y1: Y1 + eps * X1, X2: X2 - eps * Y2, Y2: Y2 + eps * X2}, simultaneous=True).doit()
check("到達1(2) z 軸のまわりの回転で δL = 0", z(sp.series(Lz, eps, 0, 2).removeO().coeff(eps, 1)))
Lx = LT.subs({Y1: Y1 - eps * Z1, Z1: Z1 + eps * Y1, Y2: Y2 - eps * Z2, Z2: Z2 + eps * Y2}, simultaneous=True).doit()
check("到達1(2) x 軸のまわりの回転では δL = −εMgY", z(sp.series(Lx, eps, 0, 2).removeO().coeff(eps, 1) + gT * (m1t * Y1 + m2t * Y2)))
# (3) z → z + εt
Lb = LT.subs({Z1: Z1 + eps * t, Z2: Z2 + eps * t}).doit()
ZcT = (m1t * Z1 + m2t * Z2) / MT
LamT = MT * ZcT - Rat(1, 2) * MT * gT * t**2
check("到達1(3) δL = ε dΛ/dt、Λ = MZ − (1/2)Mgt²", z(sp.series(Lb, eps, 0, 2).removeO().coeff(eps, 1) - sp.diff(LamT, t)))
Z0s, V0s = sp.symbols("Z0 V0")
Zs = Z0s + V0s * t - gT * t**2 / 2
QT = MT * sp.diff(Zs, t) * t - MT * Zs + Rat(1, 2) * MT * gT * t**2
check("到達1(4) Q = MŻt − MZ + (1/2)Mgt² = −MZ0（一定）", z(QT + MT * Z0s))
# 到達テスト2
al, Om = sp.symbols("alpha Omega", positive=True)
rT = fn("r")
pos = sp.Matrix([rT * sp.sin(al) * sp.cos(Om * t), rT * sp.sin(al) * sp.sin(Om * t), rT * sp.cos(al)])
TT2 = Rat(1, 2) * m * sp.simplify(sum(sp.diff(q, t)**2 for q in pos))
check("到達2(1) T = (1/2)m(ṙ² + Ω²r² sin²α)", z(TT2 - Rat(1, 2) * m * (sp.diff(rT, t)**2 + Om**2 * rT**2 * sp.sin(al)**2)))
L2 = Rat(1, 2) * m * (sp.diff(rT, t)**2 + Om**2 * rT**2 * sp.sin(al)**2) - m * g * rT * sp.cos(al)
h2 = sp.diff(rT, t) * dLdqd(L2, [rT], 0) - L2
E2 = Rat(1, 2) * m * (sp.diff(rT, t)**2 + Om**2 * rT**2 * sp.sin(al)**2) + m * g * rT * sp.cos(al)
check("到達2(2) E − h = mΩ²r² sin²α", z(E2 - h2 - m * Om**2 * rT**2 * sp.sin(al)**2))
eq2 = EL(L2, [rT])[0]
check("到達2(1) h は運動方程式の上で一定", z(sp.diff(h2, t) - sp.diff(rT, t) * eq2))
r0T = g * sp.cos(al) / (Om**2 * sp.sin(al)**2)
check("到達2(3) r0 = g cos α/(Ω² sin²α)、ずれは ξ̈ = Ω² sin²α ξ（不安定）", z(eq2.subs(rT, r0T).doit()) and z(sp.expand(eq2.subs(rT, r0T + fn("xi")).doit()) - m * sp.diff(fn("xi"), t, 2) + m * Om**2 * sp.sin(al)**2 * fn("xi")))
check("到達2(4) 棒の仕事率 2mΩ²rṙ sin²α = dE/dt（h 一定のとき）", z(2 * m * sp.diff(rT, t) * Om * sp.sin(al) * Om * rT * sp.sin(al) - sp.diff(m * Om**2 * rT**2 * sp.sin(al)**2, t)))
# 到達テスト3（質量 m と 3m）
th1, th2 = sp.symbols("theta1 theta2")
U3 = m * g * l * (1 - sp.cos(th1)) + 3 * m * g * l * (1 - sp.cos(th2)) + Rat(1, 2) * k * l**2 * (sp.sin(th2) - sp.sin(th1))**2
K3 = sp.hessian(U3, (th1, th2)).subs({th1: 0, th2: 0})
M3 = m * l**2 * sp.diag(1, 3)
check("到達3(1) K = [[mgℓ + kℓ², −kℓ²], [−kℓ², 3mgℓ + kℓ²]]", sp.simplify(K3 - sp.Matrix([[m * g * l + k * l**2, -k * l**2], [-k * l**2, 3 * m * g * l + k * l**2]])) == sp.zeros(2, 2))
w2s = sp.Symbol("w2")
sol3 = sp.solve(sp.det(K3 - w2s * M3), w2s)
check("到達3(2) ω² = g/ℓ、g/ℓ + 4k/(3m)", set(sp.simplify(q) for q in sol3) == {g / l, g / l + 4 * k / (3 * m)})
a31, a32 = sp.Matrix([1, 1]), sp.Matrix([3, -1])
check("到達3(2) 形 (1, 1)、(3, −1)", sp.simplify((K3 - g / l * M3) * a31) == sp.zeros(2, 1) and sp.simplify((K3 - (g / l + 4 * k / (3 * m)) * M3) * a32) == sp.zeros(2, 1))
check("到達3(3) M をはさんで直交、ふつうの内積は 2", sp.simplify((a31.T * M3 * a32)[0]) == 0 and (a31.T * a32)[0] == 2)
th0 = sp.Symbol("theta0")
c31 = (a31.T * M3 * sp.Matrix([th0, 0]))[0] / (a31.T * M3 * a31)[0]
c32 = (a32.T * M3 * sp.Matrix([th0, 0]))[0] / (a32.T * M3 * a32)[0]
check("到達3(4) c1 = c2 = θ0/4、θ2 = (θ0/4)(cos ω1t − cos ω2t)", z(c31 - th0 / 4) and z(c32 - th0 / 4) and z(c31 * a31[1] + c32 * a32[1]) and z(c31 + 3 * c32 - th0))
# 到達テスト4（CS2）
m1s, m2s = sp.symbols("m_1 m_2", positive=True)
M4 = sp.diag(m1s, m2s, m1s); K4 = k * sp.Matrix([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
okm = True
for vec, ww2 in (((1, 1, 1), 0), ((1, 0, -1), k / m1s), ((1, -2 * m1s / m2s, 1), k / m1s * (1 + 2 * m1s / m2s))):
    okm &= sp.simplify((K4 - ww2 * M4) * sp.Matrix(vec)) == sp.zeros(3, 1)
w2v = sp.Symbol("w2")
dd = sp.factor(sp.det(K4 - w2v * M4))
check("到達4(2) 3つの基準振動（平行移動、対称、反対称）", okm and z(dd - (k - m1s * w2v) * w2v * (m1s * m2s * w2v - k * (2 * m1s + m2s))))
check("到達4(3) 比 √(19/3) ≈ 2.52", close(math.sqrt(1 + 2 * 8 / 3), 2.52, 0.005))
check("到達4(4) SO2 は 3、C2H2 は 7", 3 * 3 - 6 == 3 and 3 * 4 - 5 == 7)
# 到達テスト5
R5 = Rz(0) * Rx(pi / 3) * Rz(pi / 2)
check("到達5(1) R の列 e1 = (0, 1/2, √3/2)、e2 = (−1, 0, 0)、e3 = (0, −√3/2, 1/2)", sp.simplify(R5 - sp.Matrix([[0, -1, 0], [Rat(1, 2), 0, -sp.sqrt(3) / 2], [sp.sqrt(3) / 2, 0, Rat(1, 2)]])) == sp.zeros(3, 3))
Wn = sp.Symbol("W", positive=True)
th5, ps5 = pi / 3, pi / 2
om5 = sp.Matrix([Wn * sp.sin(th5) * sp.sin(ps5), Wn * sp.sin(th5) * sp.cos(ps5), Wn * sp.cos(th5)])
check("到達5(2) (ω1, ω2, ω3) = (√3Ω/2, 0, Ω/2)、|ω| = Ω", sp.simplify(om5 - sp.Matrix([sp.sqrt(3) * Wn / 2, 0, Wn / 2])) == sp.zeros(3, 1) and z(om5.dot(om5) - Wn**2))
check("到達5(3) 空間の成分で ω = (0, 0, Ω)", sp.simplify(R5 * om5 - sp.Matrix([0, 0, Wn])) == sp.zeros(3, 1))
om5b = om5 + sp.Matrix([0, 0, Wn])
check("到達5(4) φ̇ = ψ̇ = Ω で |ω|² = 3Ω²（2Ω² ではない）", z(om5b.dot(om5b) - 3 * Wn**2))
# 到達テスト6
aS, MS, wS, beS = sp.symbols("a M omega beta", positive=True)
xs_, ys_ = sp.symbols("xs ys", real=True)
sigS = MS / aS**2
I6xx = sp.integrate(sp.integrate(sigS * ys_**2, (xs_, -aS / 2, aS / 2)), (ys_, -aS / 2, aS / 2))
I6zz = sp.integrate(sp.integrate(sigS * (xs_**2 + ys_**2), (xs_, -aS / 2, aS / 2)), (ys_, -aS / 2, aS / 2))
I6xy = sp.integrate(sp.integrate(-sigS * xs_ * ys_, (xs_, -aS / 2, aS / 2)), (ys_, -aS / 2, aS / 2))
check("到達6(1) I = (Ma²/12)diag(1, 1, 2)", z(I6xx - MS * aS**2 / 12) and z(I6zz - MS * aS**2 / 6) and I6xy == 0)
I6 = MS * aS**2 / 12 * sp.diag(1, 1, 2)
w6 = wS / sp.sqrt(2) * sp.Matrix([1, 0, 1]); L6 = I6 * w6
cg = sp.simplify(w6.dot(L6) / (sp.sqrt(w6.dot(w6)) * sp.sqrt(L6.dot(L6))))
check("到達6(2) cos γ = 3/√10、γ ≈ 18.4°", z(cg - 3 / sp.sqrt(10)) and close(math.degrees(math.acos(3 / math.sqrt(10))), 18.4, 0.05))
check("到達6(3) T = Ma²ω²/16", z(w6.dot(L6) / 2 - MS * aS**2 * wS**2 / 16))
check("到達6(4) R_z(β) I R_z(β)ᵀ = I", sp.simplify(Rz(beS) * I6 * Rz(beS).T - I6) == sp.zeros(3, 3))
# 到達テスト7
bS = sp.Symbol("b", positive=True)
xs2, ys2 = sp.symbols("xs2 ys2", real=True)
sig7 = MS / (2 * bS * bS)
I71 = sp.integrate(sp.integrate(sig7 * ys2**2, (xs2, -bS, bS)), (ys2, -bS / 2, bS / 2))
I72 = sp.integrate(sp.integrate(sig7 * xs2**2, (xs2, -bS, bS)), (ys2, -bS / 2, bS / 2))
check("到達7(1) I1 : I2 : I3 = 1 : 4 : 5（長い辺 2b、短い辺 b）", z(I72 - 4 * I71) and z(I71 - MS * bS**2 / 12))
I1_, I2_, I3_ = 1, 4, 5
check("到達7(2) 軸3：ω̈1 = −Ω²ω1（係数 (I3−I2)(I3−I1)/(I1I2) = 1）", Rat((I3_ - I2_) * (I3_ - I1_), I1_ * I2_) == 1)
check("到達7(3) 軸2：ω̈1 = (3/5)Ω²ω1、λ ≈ 0.77Ω", Rat((I3_ - I2_) * (I2_ - I1_), I1_ * I3_) == Rat(3, 5) and close(math.sqrt(0.6), 0.77, 0.005))
# 軸2 のまわりの回転を数値で解き、ずれが e^{λt} で大きくなることを確かめる
def euler7(tq, w):
    return [-(I3_ - I2_) * w[1] * w[2] / I1_, -(I1_ - I3_) * w[2] * w[0] / I2_, -(I2_ - I1_) * w[0] * w[1] / I3_]
sol7 = solve_ivp(euler7, (0, 6), [1e-6, 1.0, 1e-6], rtol=1e-11, atol=1e-14, dense_output=True)
gr = math.log(abs(sol7.sol(6)[0]) / abs(sol7.sol(4)[0])) / 2
check("到達7(3) 数値解でも成長率 ≈ 0.77（Ω = 1）", close(gr, math.sqrt(0.6), 0.01))
check("到達7(4) Ω_b = 0.2 × 10 = 2.0 rad/s、周期 ≈ 3.1 s", close(0.2 * 10, 2.0, 1e-12) and close(2 * math.pi / 2.0, 3.1, 0.05))
# 到達テスト8
M8, d8, I38, I18, w38, g8 = 0.50, 0.050, 1.0e-3, 2.5e-3, 100.0, 9.8
A8 = I18 * 0.5; B8 = I38 * w38; C8 = M8 * g8 * d8
disc8 = B8**2 - 4 * A8 * C8
check("到達8(1) 遅い解 ≈ 2.53、速い解 ≈ 77.5 rad/s（√0.008775 ≈ 0.0937）", close((B8 - math.sqrt(disc8)) / (2 * A8), 2.53, 0.005) and close((B8 + math.sqrt(disc8)) / (2 * A8), 77.5, 0.05) and close(math.sqrt(disc8), 0.0937, 0.00005))
check("到達8(2) 近似 2.45 rad/s、x = 0.1225、違い約 3%", close(C8 / B8, 2.45, 1e-9) and close(4 * A8 * C8 / B8**2, 0.1225, 1e-9) and close(1 - (C8 / B8) / ((B8 - math.sqrt(disc8)) / (2 * A8)), 0.032, 0.002))
check("到達8(3) ω3 > 2√(I1Mgd)/I3 ≈ 49.5 rad/s", close(2 * math.sqrt(I18 * C8) / I38, 49.5, 0.01))
# (4) とがった道筋：はじめ θ̇ = φ̇ = 0 で、φ̇ ≥ 0 のまま、θ は増える
def top8(tq, y):
    th_, thd_ = y
    pps = I38 * w38; pph = pps * math.cos(math.radians(40))
    phd_ = (pph - pps * math.cos(th_)) / (I18 * math.sin(th_)**2)
    thdd = (I18 * phd_**2 * math.sin(th_) * math.cos(th_) - pps * phd_ * math.sin(th_) + M8 * g8 * d8 * math.sin(th_)) / I18
    return [thd_, thdd]
sol8 = solve_ivp(top8, (0, 0.3), [math.radians(40), 0.0], rtol=1e-10, atol=1e-12, dense_output=True)
ts8 = np.linspace(0, 0.3, 3001)
th8 = sol8.sol(ts8)[0]
phd8 = (I38 * w38 * (math.cos(math.radians(40)) - np.cos(th8))) / (I18 * np.sin(th8)**2)
check("到達8(4) はなした角がいちばん小さい θ で、φ̇ ≥ 0（とがった道筋）", th8.min() > math.radians(40) - 1e-6 and phd8.min() > -1e-6 and th8.max() > math.radians(40) + 1e-4)


# ── 審査の案で入った・変わった問い（役7で足した検算）──────────────
# 到達テスト3（台車とおもりとばね）：M = m[[2,1],[1,1]]、K = (mg/2ℓ)[[3,3],[3,5]]
xq, uq, xd, ud = sp.symbols("x u xdot udot", real=True)
kT3 = 3 * m * g / (2 * l)
T3 = Rat(1, 2) * m * xd**2 + Rat(1, 2) * m * (xd + ud)**2 if "Rat" in globals() else sp.Rational(1, 2) * m * xd**2 + sp.Rational(1, 2) * m * (xd + ud)**2
U3 = sp.Rational(1, 2) * kT3 * (xq + uq)**2 - m * g * sp.sqrt(l**2 - uq**2)
M3 = sp.hessian(T3, (xd, ud))
K3 = sp.hessian(U3, (xq, uq)).subs({xq: 0, uq: 0})
check("到達3(1) M = m[[2,1],[1,1]]、K = (mg/2ℓ)[[3,3],[3,5]]", sp.simplify(M3 - m * sp.Matrix([[2, 1], [1, 1]])) == sp.zeros(2) and sp.simplify(K3 - m * g / (2 * l) * sp.Matrix([[3, 3], [3, 5]])) == sp.zeros(2))
w2 = sp.symbols("w2", positive=True)
roots3 = sp.solve(sp.Eq((K3 - w2 * M3).det(), 0), w2)
check("到達3(2) ω² = g/(2ℓ)、3g/ℓ", set(sp.simplify(r_ * l / g) for r_ in roots3) == {sp.Rational(1, 2), 3})
a1v, a2v = sp.Matrix([2, -1]), sp.Matrix([1, -3])
check("到達3(2) 形 (2, −1)、(1, −3)", sp.simplify((K3 - g / (2 * l) * M3) * a1v) == sp.zeros(2, 1) and sp.simplify((K3 - 3 * g / l * M3) * a2v) == sp.zeros(2, 1))
check("到達3(3) M で直交（ふつうの内積は 5）、a_iᵀMa_i = 5m", sp.simplify((a1v.T * M3 * a2v)[0]) == 0 and (a1v.T * a2v)[0] == 5 and sp.simplify((a1v.T * M3 * a1v)[0] - 5 * m) == 0 and sp.simplify((a2v.T * M3 * a2v)[0] - 5 * m) == 0)
c1v = sp.simplify((a1v.T * M3 * sp.Matrix([0, b]))[0] / (5 * m)); c2v = sp.simplify((a2v.T * M3 * sp.Matrix([0, b]))[0] / (5 * m))
check("到達3(4) c1 = b/5、c2 = −2b/5、x(t) = (2b/5)(cos ω1t − cos ω2t)、u(0) = b", c1v == b / 5 and c2v == -2 * b / 5 and sp.simplify(c1v * 2 + c2v * 1) == 0 and sp.simplify(c1v * (-1) + c2v * (-3) - b) == 0)
# 数値：非線形のまま小さな振幅で解くと、x(t) が式に近い
def rhs3(tt, s_):
    gg, ll, mm_ = 9.8, 1.0, 1.0
    kk_ = 3 * mm_ * gg / (2 * ll)
    x_, u_, vx, vu = s_
    # T = m vx² + m vx vu + (1/2) m vu²（線形化の質量行列）、力は −∂U/∂q（U は非線形のまま）
    Fx = -kk_ * (x_ + u_)
    Fu = -kk_ * (x_ + u_) - mm_ * gg * u_ / math.sqrt(ll**2 - u_**2)
    Mm = np.array([[2 * mm_, mm_], [mm_, mm_]])
    acc = np.linalg.solve(Mm, [Fx, Fu])
    return [vx, vu, acc[0], acc[1]]
bb = 0.002
sol3 = solve_ivp(rhs3, (0, 6), [0, bb, 0, 0], rtol=1e-10, atol=1e-13, dense_output=True)
w1n, w2n = math.sqrt(9.8 / 2), math.sqrt(3 * 9.8)
errs = [abs(sol3.sol(tt)[0] - 2 * bb / 5 * (math.cos(w1n * tt) - math.cos(w2n * tt))) for tt in np.linspace(0, 6, 61)]
check("到達3(4) 数値（b = 2 mm）：x(t) が (2b/5)(cos ω1t − cos ω2t) と 1% 以内", max(errs) < 0.01 * bb)
# 到達テスト6(2)：cos γ = 3/√10
Ipl = M_ * a_**2 / 12 * sp.diag(1, 1, 2)
wv = sp.Matrix([1, 0, 1]) / sp.sqrt(2)
Lv = Ipl * wv
check("到達6(2) cos γ = 3/√10 ≈ 0.949（γ ≈ 18.4°）", sp.simplify(Lv.dot(wv) / (Lv.norm() * wv.norm()) - 3 / sp.sqrt(10)) == 0 and close(math.degrees(math.acos(3 / math.sqrt(10))), 18.43, 0.01))
# 確認問題6.1(1)：2行2列の R は成分4、RᵀR = I の独立な条件3、自由度1
r11, r12, r21, r22 = sp.symbols("r11 r12 r21 r22", real=True)
R2 = sp.Matrix([[r11, r12], [r21, r22]])
eqs = [e_ for e_ in set(sp.expand(x_) for x_ in (R2.T * R2 - sp.eye(2))) if e_ != 0]
check("6.1(1) 2行2列の RᵀR = I は3本の式（1行2列と2行1列は同じ）、自由度 4 − 3 = 1", len(eqs) == 3)
# 確認問題8.2：薄い円板 I3 = 2I1 で Ω_b = ω3、433 日には (I3 − I1)/I1 = 1/433
check("8.2(1) 薄い円板で Ω_b = ω3（1倍）、8.2(2) 433 日 ↔ 1/433 < 1/305", (2 - 1) / 1 == 1 and close(1 / 433, 1 / 433, 0) and 1 / 433 < 1 / 305)

print("すべて OK" if ok_all else "NG があります")
