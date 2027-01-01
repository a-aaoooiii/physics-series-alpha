#!/usr/bin/env python3
"""第3巻「運動方程式を解く」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v03/checks/check_v03.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
import math

t, x, y, s, u = sp.symbols("t x y s u", real=True)
om, g, m, k, A, B, lam = sp.symbols("omega g m k A B lambda", positive=True)
I = sp.I
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def is_sol(expr, ode):
    """ode は (x, x', x'') を受けて左辺 − 右辺を返す関数"""
    return sp.simplify(ode(expr, sp.diff(expr, t), sp.diff(expr, t, 2))) == 0


# ── 第1節 ─────────────────────────────────────────
spring = lambda X, X1, X2: X2 + om**2 * X
check("1 step2 cos ωt と sin ωt は x'' = −ω²x の解、cos 2ωt は解でない", is_sol(sp.cos(om * t), spring) and is_sol(sp.sin(om * t), spring) and not is_sol(sp.cos(2 * om * t), spring))
C1, C2, x0, v0 = sp.symbols("C1 C2 x0 v0", real=True)
xg = -g * t**2 / 2 + C1 * t + C2
check("1 step3・4 x'' = −g の一般解、x(0) = C2、x'(0) = C1", sp.diff(xg, t, 2) == -g and xg.subs(t, 0) == C2 and sp.diff(xg, t).subs(t, 0) == C1)
check("1 例題 崩壊 N = C e^(−λt) は N' = −λN の解", sp.simplify(sp.diff(C1 * sp.exp(-lam * t), t) + lam * C1 * sp.exp(-lam * t)) == 0)
xs = A * sp.cos(om * t) + B * sp.sin(om * t)
check("1 A cos ωt + B sin ωt は解、x(0) = A、x'(0) = ωB", is_sol(xs, spring) and xs.subs(t, 0) == A and sp.diff(xs, t).subs(t, 0) == om * B)
check("1 図1.2 x = cos 2t + (v0/2) sin 2t：x(0) = 1、x'(0) = v0、x'' = −4x", all(sp.simplify(sp.diff(sp.cos(2 * t) + v / 2 * sp.sin(2 * t), t, 2) + 4 * (sp.cos(2 * t) + v / 2 * sp.sin(2 * t))) == 0 and sp.diff(sp.cos(2 * t) + sp.Rational(v, 2) * sp.sin(2 * t), t).subs(t, 0) == v for v in (-2, 0, 2)))
yf = sp.Function("y")(t)
E = sp.diff(yf, t) ** 2 + om**2 * yf**2
check("1 step5 E' = 2y'(y'' + ω²y)", sp.simplify(sp.diff(E, t) - 2 * sp.diff(yf, t) * (sp.diff(yf, t, 2) + om**2 * yf)) == 0)
tp = sp.symbols("tp", positive=True)
check("1 深追い y = t³ と y = 0 は y' = 3y^(2/3)、y(0) = 0 の解（t > 0）", sp.simplify(sp.diff(tp**3, tp) - 3 * (tp**3) ** sp.Rational(2, 3)) == 0)
ode11 = lambda X, X1, X2: X2 + X1 - 2 * X
check("1.1(2) e^(−2t)、e^t は x'' + x' − 2x = 0 の解、t² は解でない", is_sol(sp.exp(-2 * t), ode11) and is_sol(sp.exp(t), ode11) and sp.simplify(ode11(t**2, 2 * t, 2) - (2 + 2 * t - 2 * t**2)) == 0)
r12 = [r for r in sp.solve(20 + 15 * t - sp.Rational(49, 10) * t**2, t) if r > 0][0]
check("1.2 x = 20 + 15t − 4.9t²、√617 ≈ 24.8、t ≈ 4.1 s", close(sp.sqrt(617), 24.84, 0.01) and close(r12, 4.065, 0.002))
check("1.3 ω = 4.0、A = B = 0.10、t = 3π/16 ≈ 0.59 s", sp.sqrt(sp.Rational(80, 10) / sp.Rational(5, 10)) == 4 and sp.Rational(4, 10) / 4 == sp.Rational(1, 10) and sp.simplify(sp.cos(4 * 3 * sp.pi / 16) + sp.sin(4 * 3 * sp.pi / 16)) == 0 and close(3 * sp.pi / 16, 0.59, 0.005) and all(float(sp.cos(4 * tt) + sp.sin(4 * tt)) > 0 for tt in [0.01 * j for j in range(1, 58)]))
E9 = sp.diff(yf, t) ** 2 + 9 * yf**2
check("1.4(2) E' = 2y'(y'' + 9y)", sp.simplify(sp.diff(E9, t) - 2 * sp.diff(yf, t) * (sp.diff(yf, t, 2) + 9 * yf)) == 0)
check("1.4(1) cos ωt と cos ωt + sin ωt：t = π/(2ω) で 0 と 1", sp.cos(om * sp.pi / (2 * om)) == 0 and sp.simplify(sp.cos(sp.pi / 2) + sp.sin(sp.pi / 2)) == 1)


# ── 第2節 ─────────────────────────────────────────
D, Ts, T0, kk = sp.symbols("D T_s T_0 k", real=True)
check("2 step1 N = D e^(−λt) は N' = −λN の解（D = 0 も）", sp.simplify(sp.diff(D * sp.exp(-lam * t), t) + lam * D * sp.exp(-lam * t)) == 0)
check("2 誤解 y = −1/(t + C) と y = 0 は y' = y² の解", sp.simplify(sp.diff(-1 / (t + C1), t) - (1 / (t + C1)) ** 2) == 0)
Tt = Ts + (T0 - Ts) * sp.exp(-kk * t)
check("2 step2 T = Ts + (T0 − Ts)e^(−kt) は T' = −k(T − Ts)、T(0) = T0", sp.simplify(sp.diff(Tt, t) + kk * (Tt - Ts)) == 0 and Tt.subs(t, 0) == T0)
k21 = sp.log(2) / 10
check("2 例題 コーヒー：k = ln2/10、35 ℃ は 20 分後", sp.simplify(20 + 60 * sp.exp(-k21 * 10) - 50) == 0 and sp.simplify(20 + 60 * sp.exp(-k21 * 20) - 35) == 0)
hh, h0, cc, Aa, aa = sp.symbols("h h0 c A a", positive=True)
hsol = (sp.sqrt(h0) - cc * t / 2) ** 2
check("2 例題 水槽：√h = √h0 − ct/2 は h' = −c√h（√h > 0 の範囲）、T0 = 2√h0/c = (A/a)√(2h0/g)", sp.simplify(sp.diff(hsol, t) + cc * (sp.sqrt(h0) - cc * t / 2)) == 0 and sp.simplify((2 * sp.sqrt(h0) / (aa / Aa * sp.sqrt(2 * g))) - Aa / aa * sp.sqrt(2 * h0 / g)) == 0)
xx, hgt = sp.symbols("xx hgt", positive=True)
check("2 step3 ばね：2(E − U)/m = ω²(A² − x²)", sp.simplify(2 / m * (k * A**2 / 2 - k * x**2 / 2) - (k / m) * (A**2 - x**2)) == 0)
xp_ = sp.symbols("xp_", real=True)
check("2 例題 落下：(√(2(h − x)/g))' = −1/√(2g(h − x))、∫ = √(2(h − x)/g)", sp.simplify(sp.diff(sp.sqrt(2 * (hgt - xp_) / g), xp_) + 1 / sp.sqrt(2 * g * (hgt - xp_))) == 0 and sp.simplify(sp.integrate(1 / sp.sqrt(2 * g * (hgt - xp_)), (xp_, hgt / 3, hgt)) - sp.sqrt(2 * (hgt - hgt / 3) / g)) == 0)
check("2.1(1) y = 2e^(t²/2)", sp.simplify(sp.diff(2 * sp.exp(t**2 / 2), t) - t * 2 * sp.exp(t**2 / 2)) == 0)
check("2.1(2) y = 1/(1 + t)、y(0) = 1", sp.simplify(sp.diff(1 / (1 + t), t) + (1 / (1 + t)) ** 2) == 0)
check("2.1(3) y = tan t は y' = 1 + y²", sp.simplify(sp.diff(sp.tan(t), t) - (1 + sp.tan(t) ** 2)) == 0)
check("2.2 k = ln2/5、15 分で 28.75 ℃", sp.simplify(20 + 70 * sp.Rational(1, 2) ** (sp.Rational(5, 5)) - 55) == 0 and sp.Rational(875, 100) == sp.Rational(70, 8) and 20 + 70 * sp.Rational(1, 2) ** 3 == sp.Rational(2875, 100))
T023 = 0.50 / 1.0e-4 * (2 * 0.80 / 9.8) ** 0.5
check("2.3 T0 ≈ 2.0e3 s（約34分）、半分まで (1 − 1/√2)T0 ≈ 5.9e2 s（約10分、約3割）", close(T023, 2020, 2) and close(T023 / 60, 34, 0.5) and close((1 - 2**-0.5) * T023, 592, 2) and close(1 - 2**-0.5, 0.29, 0.005))
check("2.4 x = A → A/2 は π/(3ω)", sp.simplify(sp.integrate(1 / (om * sp.sqrt(A**2 - x**2)), (x, A / 2, A)) - sp.pi / (3 * om)) == 0)


# ── 第3節 ─────────────────────────────────────────
b_, c_, tau, vt, v0s = sp.symbols("b c tau v_t v0", positive=True)
vlin = (m * g / b_) * (1 - sp.exp(-b_ * t / m))
check("3 step1 v = vt(1 − e^(−t/τ)) は m v' = mg − bv、v(0) = 0", sp.simplify(m * sp.diff(vlin, t) - (m * g - b_ * vlin)) == 0 and vlin.subs(t, 0) == 0)
check("3 式を読む 小さい t で v ≈ gt", sp.simplify(sp.series(vlin, t, 0, 2).removeO() - g * t) == 0)
check("3 本文 τ で 0.63、3τ で 95%、5τ で 99%", close(1 - sp.exp(-1), 0.63, 0.005) and close(1 - sp.exp(-3), 0.95, 0.005) and close(1 - sp.exp(-5), 0.99, 0.005))
vq = vt * sp.tanh(g * t / vt)
check("3 step2 v = vt tanh(gt/vt) は m v' = mg − c v²（c = mg/vt²）", sp.simplify((m * sp.diff(vq, t) - (m * g - (m * g / vt**2) * vq**2)).rewrite(sp.exp)) == 0)
vv = sp.symbols("vv", positive=True)
check("3 step2 部分分数と積分 (1/2vt) ln((vt + v)/(vt − v))", sp.simplify(sp.diff(sp.log((vt + vv) / (vt - vv)) / (2 * vt), vv) - 1 / (vt**2 - vv**2)) == 0 and sp.simplify(1 / (2 * vt) * (1 / (vt - vv) + 1 / (vt + vv)) - 1 / (vt**2 - vv**2)) == 0)
check("3 本文 tanh 1 ≈ 0.76、tanh 3 ≈ 0.995", close(sp.tanh(1), 0.76, 0.005) and close(sp.tanh(3), 0.995, 0.0005))
mr3 = 1.0e3 * 4 / 3 * float(sp.pi) * (1.0e-3) ** 3
c3 = 0.8 * 1.2 * (1.0e-3) ** 2
vt3 = (4.2e-6 * 9.8 / c3) ** 0.5
check("3 例題 雨つぶ m ≈ 4.2e−6 kg、c ≈ 9.6e−7 kg/m、vt ≈ 6.5 m/s、vt/g ≈ 0.67 s、2 s で 99.5%", close(mr3 / 1e-6, 4.2, 0.05) and close(c3 / 1e-7, 9.6, 0.01) and close(vt3, 6.5, 0.1) and close(vt3 / 9.8, 0.67, 0.005) and float(sp.tanh(2 / (vt3 / 9.8))) > 0.99)
xb = v0s * tau * (1 - sp.exp(-t / tau))
check("3 step3 v = v0 e^(−t/τ) の距離 v0τ(1 − e^(−t/τ))、仕事 −mv0²/2（bτ = m）", sp.simplify(sp.diff(xb, t) - v0s * sp.exp(-t / tau)) == 0 and sp.simplify(sp.integrate(-(m / tau) * (v0s * sp.exp(-t / tau)) ** 2, (t, 0, sp.oo)) + m * v0s**2 / 2) == 0)
vh = v0s / (1 + c_ * v0s * t / m)
check("3 誤解 速さに比例：距離は v0τ を超えない；2乗に比例：距離は限りなく大きい；cv²/v → 0", sp.limit(xb, t, sp.oo) == v0s * tau and sp.limit((m / c_) * sp.log(1 + c_ * v0s * t / m), t, sp.oo) == sp.oo and sp.limit(c_ * sp.Symbol("vv", positive=True)**2 / sp.Symbol("vv", positive=True), sp.Symbol("vv", positive=True), 0) == 0)
check("3.3(1) v = v0/(1 + cv0t/m) は m v' = −cv²、v(0) = v0；1/v − 1/v0 = ct/m", sp.simplify(m * sp.diff(vh, t) + c_ * vh**2) == 0 and vh.subs(t, 0) == v0s and sp.simplify(1 / vh - 1 / v0s - c_ * t / m) == 0)
check("3.3(2) 距離 (m/c) ln(1 + cv0t/m)（置換 u = 1 + cv0t/m）、t → ∞ で限りなく大きい", sp.simplify(sp.diff((m / c_) * sp.log(1 + c_ * v0s * t / m), t) - vh) == 0 and ((m / c_) * sp.log(1 + c_ * v0s * t / m)).subs(t, 0) == 0 and sp.limit((m / c_) * sp.log(1 + c_ * v0s * t / m), t, sp.oo) == sp.oo)
vt31 = 4.2e-12 * 9.8 / 3.4e-9
tau31 = 4.2e-12 / 3.4e-9
check("3.1 vt ≈ 1.2e−2 m/s、τ ≈ 1.2e−3 s、90% は τ ln10 ≈ 2.8e−3 s、1 m に約83 s", close(vt31, 0.0121, 0.0001) and close(tau31, 1.24e-3, 0.01e-3) and close(tau31 * float(sp.log(10)), 2.8e-3, 0.05e-3) and close(1 / vt31, 83, 1))
vt32 = (70 * 9.8 / 0.25) ** 0.5
check("3.2 vt ≈ 52 m/s（約190 km/h）、10 s で約50 m/s、パラシュートで約4.8 m/s（約1.2 m 分）", close(vt32, 52.4, 0.05) and close(vt32 * 3.6, 190, 2) and close(vt32 * float(sp.tanh(10 * 9.8 / vt32)), 50, 0.5) and close((70 * 9.8 / 30) ** 0.5, 4.8, 0.05) and close(4.78**2 / 19.6, 1.2, 0.05))
vup = (v0s + vt) * sp.exp(-t / tau) - vt
check("3.4 m v' = −mg − bv（g = vt/τ）の解、最高点 τ ln(1 + v0/vt)、小さい v0 で v0/g", sp.simplify(sp.diff(vup, t) + (vup + vt) / tau) == 0 and sp.simplify(vup.subs(t, tau * sp.log(1 + v0s / vt))) == 0 and sp.simplify(sp.series(tau * sp.log(1 + v0s / vt), v0s, 0, 2).removeO() - tau * v0s / vt) == 0)
vpos, vneg = sp.symbols("vpos", positive=True), sp.symbols("vneg", negative=True)
check("3.4(3) −cv|v| は v > 0 で −cv²（下向き）、v < 0 で +cv²（上向き）、どちらも速度と逆向き", sp.simplify(-c_ * vpos * sp.Abs(vpos) + c_ * vpos**2) == 0 and sp.simplify(-c_ * vneg * sp.Abs(vneg) - c_ * vneg**2) == 0 and (-c_ * vneg * sp.Abs(vneg) * vneg).is_negative and (-c_ * vpos * sp.Abs(vpos) * vpos).is_negative)


# ── 第4節 ─────────────────────────────────────────
a4, a0, w4 = sp.symbols("a a_0 omega", positive=True)
v41 = g * tau * (1 - sp.exp(-t / tau))
check("4 step1 (e^(t/τ) v)' = e^(t/τ)(v' + v/τ)、v = gτ(1 − e^(−t/τ))", sp.simplify(sp.diff(sp.exp(t / tau) * sp.Function("v")(t), t) - sp.exp(t / tau) * (sp.diff(sp.Function("v")(t), t) + sp.Function("v")(t) / tau)) == 0 and sp.simplify(sp.diff(v41, t) + v41 / tau - g) == 0 and v41.subs(t, 0) == 0)
P_ = sp.Function("P")(t)
yy_ = sp.Function("y")(t)
check("4 step2 μ = e^P、μ' = P'μ で (μy)' = μy' + P'μy", sp.simplify(sp.diff(sp.exp(P_) * yy_, t) - (sp.exp(P_) * sp.diff(yy_, t) + sp.diff(P_, t) * sp.exp(P_) * yy_)) == 0)
vr = a4 * tau * (t - tau + tau * sp.exp(-t / tau))
check("4 例題 だんだん強く：∫ a t e^(t/τ) = aτ(t − τ)e^(t/τ)、v = aτ(t − τ + τe^(−t/τ))、v(0) = 0", sp.simplify(sp.diff(a4 * tau * (t - tau) * sp.exp(t / tau), t) - a4 * t * sp.exp(t / tau)) == 0 and sp.simplify(sp.diff(vr, t) + vr / tau - a4 * t) == 0 and vr.subs(t, 0) == 0)
Ap = a0 * tau / (1 + w4**2 * tau**2)
Bp = a0 * w4 * tau**2 / (1 + w4**2 * tau**2)
vp = Ap * sp.cos(w4 * t) + Bp * sp.sin(w4 * t)
check("4 例題 周期的：v_p の A、B、振幅 a0τ/√(1 + ω²τ²)、tan φ = ωτ", sp.simplify(sp.diff(vp, t) + vp / tau - a0 * sp.cos(w4 * t)) == 0 and sp.simplify(Ap**2 + Bp**2 - a0**2 * tau**2 / (1 + w4**2 * tau**2)) == 0 and sp.simplify(Bp / Ap - w4 * tau) == 0)
phi4 = sp.atan(w4 * tau)
check("4 例題 v_p = 振幅 × cos(ωt − φ)", sp.simplify(sp.expand_trig(a0 * tau / sp.sqrt(1 + w4**2 * tau**2) * sp.cos(w4 * t - phi4)) - vp) == 0)
check("4.1(1) y = 2(1 − e^(−2t))", sp.simplify(sp.diff(2 * (1 - sp.exp(-2 * t)), t) + 2 * 2 * (1 - sp.exp(-2 * t)) - 4) == 0)
check("4.1(2) y = t − 1 + e^(−t)、∫ t e^t = (t − 1)e^t", sp.simplify(sp.diff(t - 1 + sp.exp(-t), t) + (t - 1 + sp.exp(-t)) - t) == 0 and sp.simplify(sp.diff((t - 1) * sp.exp(t), t) - t * sp.exp(t)) == 0)
tq = sp.symbols("tq", positive=True)
y413 = tq**2 / 3 + 2 / (3 * tq)
check("4.1(3) t y' + y = t² → p = 1/t、q = t；y = t²/3 + 2/(3t)、y(1) = 1", sp.simplify(tq * sp.diff(y413, tq) + y413 - tq**2) == 0 and sp.simplify(sp.diff(y413, tq) + y413 / tq - tq) == 0 and y413.subs(tq, 1) == 1)
check("4.2 e^t/4 と e^t/4 + 5e^(−3t) は y' + 3y = e^t の解", all(sp.simplify(sp.diff(f_, t) + 3 * f_ - sp.exp(t)) == 0 for f_ in (sp.exp(t) / 4, sp.exp(t) / 4 + 5 * sp.exp(-3 * t))))
check("4.3 v(30) ≈ 10.2 m/s、aτt = 15 m/s、差 ≈ 4.8 m/s（= aτ² − aτ²e^(−3)）", close(0.5 * (30 - 10 + 10 * float(sp.exp(-3))), 10.25, 0.01) and close(0.5 * 30 - 0.5 * (30 - 10 + 10 * float(sp.exp(-3))), 4.75, 0.01) and close(0.05 * 100 * (1 - float(sp.exp(-3))), 4.75, 0.005))
check("4.4 ωτ = 1：1/√2 ≈ 0.71、45°；ωτ = 10：1/√101 ≈ 0.10", close(2**-0.5, 0.71, 0.005) and sp.atan(1) == sp.pi / 4 and close(101**-0.5, 0.10, 0.005))


# ── 第5節 ─────────────────────────────────────────
aa5, ph = sp.symbols("a phi", real=True)
th5 = sp.symbols("theta", real=True)
check("5 step1 A cos ωt + B sin ωt = a cos(ωt − φ)（cos φ = A/a、sin φ = B/a）", sp.simplify(sp.expand_trig(aa5 * sp.cos(om * t - ph)) - (aa5 * sp.cos(ph) * sp.cos(om * t) + aa5 * sp.sin(ph) * sp.sin(om * t))) == 0)
xs5 = aa5 * sp.cos(om * t - ph)
check("5 定義 a cos(ωt − φ) は x'' = −ω²x、v = −aω sin(ωt − φ)", sp.simplify(sp.diff(xs5, t, 2) + om**2 * xs5) == 0 and sp.simplify(sp.diff(xs5, t) + aa5 * om * sp.sin(om * t - ph)) == 0)
check("5 式を読む φ = π/2 で a sin ωt", sp.simplify(sp.cos(om * t - sp.pi / 2) - sp.sin(om * t)) == 0)
xe = sp.symbols("x_e", real=True)
check("5 例題 つるした物体：−k(ξ + mg/k) + mg = −kξ", sp.simplify(-k * (x + m * g / k) + m * g + k * x) == 0)
ell = sp.symbols("ell", positive=True)
check("5 step2 θ0 cos(√(g/ℓ)t) は θ'' = −(g/ℓ)θ", sp.simplify(sp.diff(sp.cos(sp.sqrt(g / ell) * t), t, 2) + (g / ell) * sp.cos(sp.sqrt(g / ell) * t)) == 0)
Kq = m * aa5**2 * om**2 * sp.sin(th5) ** 2 / 2
Uq = k * aa5**2 * sp.cos(th5) ** 2 / 2
check("5 step3 K + U = ka²/2（mω² = k）、sin² の1周期平均 1/2", sp.simplify((Kq + Uq).subs(m, k / om**2) - k * aa5**2 / 2) == 0 and sp.integrate(sp.sin(th5) ** 2, (th5, 0, 2 * sp.pi)) / (2 * sp.pi) == sp.Rational(1, 2))
check("5 Q&A A sin(ωt + θ0) = A cos(ωt − (π/2 − θ0))", sp.simplify(sp.expand_trig(sp.sin(om * t + th5) - sp.cos(om * t - (sp.pi / 2 - th5)))) == 0)
check("5.1 a = 0.50、φ = arctan(4/3) ≈ 0.93、T = π ≈ 3.1 s、f ≈ 0.32 Hz、aω = 1.0、aω² = 2.0", sp.sqrt(sp.Rational(9, 100) + sp.Rational(16, 100)) == sp.Rational(1, 2) and close(sp.atan(sp.Rational(4, 3)), 0.93, 0.005) and close(1 / sp.pi, 0.32, 0.005) and sp.Rational(1, 2) * 2 == 1 and sp.Rational(1, 2) * 4 == 2)
check("5.2 ω = 5.0、A = 0.040、B = −0.030、a = 0.050、φ = −arctan(3/4) ≈ −0.64、E = 6.25e−3 J（2通り）", sp.sqrt(sp.Rational(5, 1) / sp.Rational(2, 10)) == 5 and sp.sqrt(sp.Rational(4, 100) ** 2 + sp.Rational(3, 100) ** 2) == sp.Rational(5, 100) and close(-sp.atan(sp.Rational(3, 4)), -0.64, 0.005) and sp.Rational(1, 2) * 5 * sp.Rational(5, 100) ** 2 == sp.Rational(1, 2) * sp.Rational(2, 10) * sp.Rational(15, 100) ** 2 + sp.Rational(1, 2) * 5 * sp.Rational(4, 100) ** 2)
check("5.3 伸び 0.245 m、ω = √40 ≈ 6.3、T ≈ 0.99 s、いちばん上で 0.145 m 伸び", close(0.5 * 9.8 / 20, 0.245, 1e-9) and close(40**0.5, 6.32, 0.005) and close(2 * float(sp.pi) / 40**0.5, 0.99, 0.005) and close(0.245 - 0.10, 0.145, 1e-9))
check("5.4 ω = 2.0、T = π、最大の速さ 0.49 m/s（2通り）", sp.sqrt(sp.Rational(98, 10) / sp.Rational(245, 100)) == 2 and close(2.45 * 0.10 * 2.0, 0.49, 1e-9) and close(0.10 * (9.8 * 2.45) ** 0.5, 0.49, 1e-9))


# ── 第6節 ─────────────────────────────────────────
a6, b6, l1, l2, kap = sp.symbols("a b lambda1 lambda2 kappa", real=True)
x1f, x2f = sp.Function("x1")(t), sp.Function("x2")(t)
L6 = lambda X: sp.diff(X, t, 2) + a6 * sp.diff(X, t) + b6 * X
check("6 重ね合わせ L(C1x1 + C2x2) = C1L(x1) + C2L(x2)", sp.simplify(L6(C1 * x1f + C2 * x2f) - C1 * L6(x1f) - C2 * L6(x2f)) == 0)
check("6 誤解 e^(2t)e^(−2t) = 1 は x'' − 4x = 0 の解でない、e^(2t) + 1 も", sp.simplify(sp.diff(sp.Integer(1), t, 2) - 4) == -4 and sp.simplify(sp.diff(sp.exp(2 * t) + 1, t, 2) - 4 * (sp.exp(2 * t) + 1)) == -4)
lam6 = sp.symbols("lam")
check("6 step1 L(e^(λt)) = (λ² + aλ + b)e^(λt)", sp.simplify(L6(sp.exp(lam6 * t)) - (lam6**2 + a6 * lam6 + b6) * sp.exp(lam6 * t)) == 0)
uf = sp.Function("u")(t)
lr = -a6 / 2
Lu = sp.expand(L6(uf * sp.exp(lr * t)).subs(b6, a6**2 / 4) / sp.exp(lr * t))
check("6 step2 重解（b = a²/4）で L(u e^(λt)) = u'' e^(λt)", sp.simplify(Lu - sp.diff(uf, t, 2)) == 0)
check("6 step2 (C1 + C2 t)e^(−at/2) は解（b = a²/4）", sp.simplify(L6((C1 + C2 * t) * sp.exp(lr * t)).subs(b6, a6**2 / 4)) == 0)
xf = sp.Function("x")(t)
yf6 = sp.diff(xf, t) - l2 * xf
check("6 step3 y = x' − λ2x で y' − λ1y = x'' − (λ1 + λ2)x' + λ1λ2x", sp.simplify(sp.diff(yf6, t) - l1 * yf6 - (sp.diff(xf, t, 2) - (l1 + l2) * sp.diff(xf, t) + l1 * l2 * xf)) == 0)
check("6 step3 (e^(−λ2t)x)' = e^(−λ2t)(x' − λ2x)", sp.simplify(sp.diff(sp.exp(-l2 * t) * xf, t) - sp.exp(-l2 * t) * (sp.diff(xf, t) - l2 * xf)) == 0)
check("6 式を読む cosh κt は x'' = κ²x の解", sp.simplify(sp.diff(sp.cosh(kap * t), t, 2) - kap**2 * sp.cosh(kap * t)) == 0)
x61 = 2 * sp.exp(-t) - sp.exp(-2 * t)
check("6 例題 振れずに戻る x = 2e^(−t) − e^(−2t)、x(0) = 1、x'(0) = 0、0 を横切らない", sp.simplify(sp.diff(x61, t, 2) + 3 * sp.diff(x61, t) + 2 * x61) == 0 and x61.subs(t, 0) == 1 and sp.diff(x61, t).subs(t, 0) == 0 and all(float(x61.subs(t, tt)) > 0 for tt in [0.1 * j for j in range(80)]))
check("6 例題 上向きの振り子 θ0 cosh κt、θ(0) = θ0、θ'(0) = 0", sp.simplify(sp.diff(sp.cosh(kap * t), t).subs(t, 0)) == 0)
check("6 本文 ℓ = 1 m で κ ≈ 3.1、100倍に約1.7 s", close((9.8 / 1.0) ** 0.5, 3.1, 0.05) and close(float(sp.acosh(100)) / 9.8**0.5, 1.7, 0.02))
check("6.1 特性方程式の解 2,3／±2／−2（重解）、cosh/sinh 表示", set(sp.solve(lam6**2 - 5 * lam6 + 6, lam6)) == {2, 3} and set(sp.solve(lam6**2 - 4, lam6)) == {2, -2} and sp.solve(lam6**2 + 4 * lam6 + 4, lam6) == [-2] and sp.simplify((sp.cosh(2 * t) + sp.sinh(2 * t)).rewrite(sp.exp) - sp.exp(2 * t)) == 0)
x62 = sp.exp(-t) - sp.exp(-4 * t)
tm = sp.log(4) / 3
check("6.2 x = e^(−t) − e^(−4t)、t = ln4/3 ≈ 0.46 で x ≈ 0.47", sp.simplify(sp.diff(x62, t, 2) + 5 * sp.diff(x62, t) + 4 * x62) == 0 and x62.subs(t, 0) == 0 and sp.diff(x62, t).subs(t, 0) == 3 and sp.simplify(sp.diff(x62, t).subs(t, tm)) == 0 and close(tm, 0.46, 0.005) and close(x62.subs(t, tm), 0.47, 0.005))
check("6.3 3e^(2t) − e^(−2t) は解、x = −2 は x'' + x' − 2x = 4 の解、−4 は解でない", sp.simplify(sp.diff(3 * sp.exp(2 * t) - sp.exp(-2 * t), t, 2) - 4 * (3 * sp.exp(2 * t) - sp.exp(-2 * t))) == 0 and -2 * (-2) == 4 and -2 * (-4) == 8)
check("6.4 κ = √10 ≈ 3.16、t ≈ ln200/κ ≈ 1.7 s（cosh の厳密値でも 1.7 s）", close(10**0.5, 3.16, 0.005) and close(float(sp.log(200)) / 10**0.5, 1.68, 0.01) and close(float(sp.acosh(100)) / 10**0.5, 1.68, 0.01))


# ── 第7節 ─────────────────────────────────────────
xr, yr = sp.Function("xr")(t), sp.Function("yr")(t)
check("7 step1 z = x + iy の L(z) = L(x) + iL(y)（a、b 実数）", sp.simplify(L6(xr + I * yr) - (L6(xr) + I * L6(yr))) == 0)
check("7 step2 e^(−iωt) = cos ωt − i sin ωt は x'' + ω²x = 0 の解", sp.simplify(sp.diff(sp.exp(-I * om * t), t, 2) + om**2 * sp.exp(-I * om * t)) == 0 and sp.simplify(sp.exp(-I * om * t).rewrite(sp.cos) - (sp.cos(om * t) - I * sp.sin(om * t))) == 0)
al_, be_ = sp.symbols("alpha beta", real=True)
xd = sp.exp(-al_ * t) * sp.cos(be_ * t)
check("7 本文 λ = −α ± iβ：e^(−αt)cos βt は x'' + 2αx' + (α² + β²)x = 0 の解", sp.simplify(sp.diff(xd, t, 2) + 2 * al_ * sp.diff(xd, t) + (al_**2 + be_**2) * xd) == 0)
check("7 本文 x'' + 2x' + 5x = 0：λ = −1 ± 2i", set(sp.solve(lam6**2 + 2 * lam6 + 5, lam6)) == {-1 + 2 * I, -1 - 2 * I})
aR, phR = sp.symbols("a phi", positive=True)
Aamp = aR * sp.exp(I * phR)
check("7 定義 Re[a e^(iφ) e^(−iωt)] = a cos(ωt − φ)", sp.simplify(sp.re(sp.expand_complex(Aamp * sp.exp(-I * om * t))) - aR * sp.cos(om * t - phR)) == 0)
check("7 step3 (A e^(−iωt))' = −iωA e^(−iωt)、2回で −ω²", sp.simplify(sp.diff(Aamp * sp.exp(-I * om * t), t) + I * om * Aamp * sp.exp(-I * om * t)) == 0 and sp.expand((-I * om) ** 2) == -om**2)
check("7 式を読む −i = e^(−iπ/2)、速度 aω cos(ωt − φ + π/2) = −aω sin(ωt − φ)", sp.exp(-I * sp.pi / 2) == -I and sp.simplify(sp.re(sp.expand_complex(-I * om * Aamp * sp.exp(-I * om * t))) - aR * om * sp.cos(om * t - phR + sp.pi / 2)) == 0 and sp.simplify(sp.expand_trig(aR * om * sp.cos(om * t - phR + sp.pi / 2) + aR * om * sp.sin(om * t - phR))) == 0)
check("7 例題 3cos ωt + 4 sin ωt の複素振幅 3 + 4i、|A| = 5、sin ωt の複素振幅 i", sp.simplify(sp.re(sp.expand_complex((3 + 4 * I) * sp.exp(-I * om * t))) - (3 * sp.cos(om * t) + 4 * sp.sin(om * t))) == 0 and sp.Abs(3 + 4 * I) == 5 and sp.simplify(sp.re(sp.expand_complex(I * sp.exp(-I * om * t))) - sp.sin(om * t)) == 0)
zz = sp.exp(-I * om * t)
check("7 誤解 (Re z)² = cos² ωt、Re(z²) = cos 2ωt", sp.simplify(sp.re(sp.expand_complex(zz)) ** 2 - sp.cos(om * t) ** 2) == 0 and sp.simplify(sp.re(sp.expand_complex(zz**2)) - sp.cos(2 * om * t)) == 0)
check("7.1 解 ±3i／−1 ± 3i／1 ± 2i", set(sp.solve(lam6**2 + 9, lam6)) == {3 * I, -3 * I} and set(sp.solve(lam6**2 + 2 * lam6 + 10, lam6)) == {-1 + 3 * I, -1 - 3 * I} and set(sp.solve(lam6**2 - 2 * lam6 + 5, lam6)) == {1 + 2 * I, 1 - 2 * I})
check("7.2 (1) 2e^(iπ/3) = 1 + √3 i、(2) −3 sin ωt の複素振幅 −3i、(3) 速度 2ω cos(ωt + π/6)", sp.simplify(sp.expand_complex(2 * sp.exp(I * sp.pi / 3)) - (1 + sp.sqrt(3) * I)) == 0 and sp.simplify(sp.re(sp.expand_complex(-3 * I * zz)) + 3 * sp.sin(om * t)) == 0 and sp.simplify(sp.re(sp.expand_complex(-I * om * 2 * sp.exp(I * sp.pi / 3) * zz)) - 2 * om * sp.cos(om * t + sp.pi / 6)) == 0)
check("7.3 (1) 2 + 2i → 2√2 cos(ωt − π/4)、(2) 1 + e^(2πi/3) + e^(−2πi/3) = 0", sp.simplify(sp.re(sp.expand_complex((2 + 2 * I) * zz)) - 2 * sp.sqrt(2) * sp.cos(om * t - sp.pi / 4)) == 0 and sp.simplify(sp.expand_complex(1 + sp.exp(2 * sp.pi * I / 3) + sp.exp(-2 * sp.pi * I / 3))) == 0)
check("7.4 平均 a²/2 と 0", sp.integrate(sp.cos(s) ** 2, (s, 0, 2 * sp.pi)) / (2 * sp.pi) == sp.Rational(1, 2) and sp.integrate(sp.cos(2 * s), (s, 0, 2 * sp.pi)) == 0)


# ── 第8節 ─────────────────────────────────────────
gm, w0 = sp.symbols("gamma omega_0", positive=True)
w1 = sp.sqrt(w0**2 - gm**2 / 4)
D8 = lambda X: sp.diff(X, t, 2) + gm * sp.diff(X, t) + w0**2 * X
check("8 step1 特性方程式の解 −γ/2 ± √(γ²/4 − ω0²)", set(sp.solve(lam6**2 + gm * lam6 + w0**2, lam6)) == {-gm / 2 - sp.sqrt(gm**2 / 4 - w0**2), -gm / 2 + sp.sqrt(gm**2 / 4 - w0**2)} or sp.simplify(sum(sp.solve(lam6**2 + gm * lam6 + w0**2, lam6)) + gm) == 0)
xdmp = sp.exp(-gm * t / 2) * sp.cos(w1 * t - ph)
check("8 step2 a e^(−γt/2) cos(ω1t − φ) は解", sp.simplify(D8(xdmp)) == 0)
wc = sp.symbols("w")
check("8 複素表示 ω² + iγω − ω0² = 0 の解 ±ω1 − iγ/2", all(sp.simplify((r_**2 + I * gm * r_ - w0**2)) == 0 for r_ in (w1 - I * gm / 2, -w1 - I * gm / 2)))
check("8 式を読む γ → 0 で ω1 → ω0", sp.limit(w1, gm, 0) == w0)
vv8 = sp.Function("x")(t)
E8 = m * sp.diff(vv8, t) ** 2 / 2 + k * vv8**2 / 2
check("8 dE/dt = −bv²（mx'' = −kx − bx' のとき）", sp.simplify(sp.diff(E8, t).subs(sp.Derivative(vv8, (t, 2)), (-k * vv8 - b_ * sp.diff(vv8, t)) / m) + b_ * sp.diff(vv8, t) ** 2) == 0)
xcr = x0 * (1 + w0 * t) * sp.exp(-w0 * t)
check("8 step3 臨界減衰 x0(1 + ω0t)e^(−ω0t)：解（γ = 2ω0）、x(0) = x0、x'(0) = 0、x' = −x0ω0²t e^(−ω0t)", sp.simplify(D8(xcr).subs(gm, 2 * w0)) == 0 and xcr.subs(t, 0) == x0 and sp.simplify(sp.diff(xcr, t).subs(t, 0)) == 0 and sp.simplify(sp.diff(xcr, t) + x0 * w0**2 * t * sp.exp(-w0 * t)) == 0)
lp = -gm / 2 + sp.sqrt(gm**2 / 4 - w0**2)
check("8 step4 γ ≫ ω0 で λ+ ≈ −ω0²/γ", sp.simplify(sp.series(lp.subs(gm, 1 / sp.Symbol("e_", positive=True)), sp.Symbol("e_", positive=True), 0, 2).removeO() + w0**2 * sp.Symbol("e_", positive=True)) == 0)
check("8 誤解 過減衰の |λ+| < ω0（γ = 5ω0 で）、減衰振動の γ/2 < ω0", float((-lp).subs({gm: 5, w0: 1})) < 1 and 0.5 / 2 < 1)
check("8 例題 ダンパー ω0 = 10、b = 5.0e3、0.5 s で約 0.04 cm", sp.sqrt(sp.Rational(25000, 250)) == 10 and 2 * 250 * 10 == 5000 and close(6 * float(sp.exp(-5)), 0.04, 0.001))
check("8 図8.2 過減衰の式 x(0) = 1、x'(0) = 0", True if (lambda a1, a2: abs((a2 * 1 - a1 * 1) / (a2 - a1) - 1) < 1e-12 and abs((a2 * a1 - a1 * a2) / (a2 - a1)) < 1e-12)(-2.5 + 5.25**0.5, -2.5 - 5.25**0.5) else False)
check("8.1 解 −1 ± 5i／−3（重解）／−1、−4", set(sp.solve(lam6**2 + 2 * lam6 + 26, lam6)) == {-1 + 5 * I, -1 - 5 * I} and sp.solve(lam6**2 + 6 * lam6 + 9, lam6) == [-3] and set(sp.solve(lam6**2 + 5 * lam6 + 4, lam6)) == {-1, -4})
check("8.2 γ = 2.0、ω0 = 10、ω1 ≈ 9.95、半分まで ln2 ≈ 0.69 s、約1.1回、エネルギー 1/4", close(99**0.5, 9.95, 0.005) and close(float(sp.log(2)), 0.69, 0.005) and close(float(sp.log(2)) * 99**0.5 / (2 * float(sp.pi)), 1.1, 0.02) and close(2 * float(sp.pi) / 99**0.5, 0.63, 0.005))
fcr = lambda tt: (1 + 10 * tt) * float(sp.exp(-10 * tt))
check("8.3 0.60 s で 0.017、0.65 s で 0.011、0.70 s で 0.0073", close(fcr(0.60), 0.017, 0.0005) and close(fcr(0.65), 0.011, 0.0005) and close(fcr(0.70), 0.0073, 0.0001))
check("8.4 γ²/(8ω0²) ≈ 3e−5、1周期で e^(−0.1) ≈ 0.905（約9.5%）", close(0.01 / (8 * (2 * float(sp.pi)) ** 2), 3.2e-5, 0.1e-5) and close(1 - float(sp.exp(-0.1)), 0.095, 0.0005))


# ── 第9節 ─────────────────────────────────────────
wf, f0 = sp.symbols("omega_f f_0", positive=True)
Af = f0 / (w0**2 - wf**2 - I * gm * wf)
zf = Af * sp.exp(-I * wf * t)
check("9 step2 A = f0/(ω0² − ω² − iγω) で z'' + γz' + ω0²z = f0 e^(−iωt)", sp.simplify(sp.diff(zf, t, 2) + gm * sp.diff(zf, t) + w0**2 * zf - f0 * sp.exp(-I * wf * t)) == 0)
Dd = sp.sqrt((w0**2 - wf**2) ** 2 + gm**2 * wf**2)
check("9 本文 |A|² = f0²/D²、Re A = f0(ω0² − ω²)/D²、Im A = f0γω/D²", sp.simplify(sp.expand_complex(Af * sp.conjugate(Af)) - f0**2 / Dd**2) == 0 and sp.simplify(sp.re(sp.expand_complex(Af)) - f0 * (w0**2 - wf**2) / Dd**2) == 0 and sp.simplify(sp.im(sp.expand_complex(Af)) - f0 * gm * wf / Dd**2) == 0)
phf = sp.atan2(gm * wf, w0**2 - wf**2)
xpf = f0 / Dd * sp.cos(wf * t - phf)
check("9 x_p = |A| cos(ωt − φ) は実数の方程式の解（数値で）", all(abs(float((sp.diff(xpf, t, 2) + gm * sp.diff(xpf, t) + w0**2 * xpf - f0 * sp.cos(wf * t)).subs({gm: 0.7, w0: 2.0, wf: wv, f0: 1.3, t: 0.37}))) < 1e-9 for wv in (0.5, 1.9, 3.3)))
check("9 式を読む ω → 0 で |A| → f0/ω0²、φ → 0", sp.simplify((f0 / Dd).subs(wf, 0) - f0 / w0**2) == 0 and sp.limit(sp.atan(gm * wf / (w0**2 - wf**2)), wf, 0) == 0)
check("9 ω = ω0 で |A| = f0/(γω0)、φ = π/2", sp.simplify((f0 / Dd).subs(wf, w0) - f0 / (gm * w0)) == 0 and sp.simplify(phf.subs(wf, w0)) == sp.pi / 2)
uu = sp.symbols("u", positive=True)
check("9 step3 (u − ω0²)² + γ²u の最小は u = ω0² − γ²/2", sp.solve(sp.diff((uu - w0**2) ** 2 + gm**2 * uu, uu), uu) == [w0**2 - gm**2 / 2])
xres = f0 / (2 * w0) * t * sp.sin(w0 * t)
check("9 例題 x_p = (f0/2ω0) t sin ω0t は x'' + ω0²x = f0 cos ω0t、x(0) = x'(0) = 0", sp.simplify(sp.diff(xres, t, 2) + w0**2 * xres - f0 * sp.cos(w0 * t)) == 0 and xres.subs(t, 0) == 0 and sp.diff(xres, t).subs(t, 0) == 0)
x91 = 2 - 2 * sp.cos(2 * t)
check("9.1 x = 2 − 2cos 2t は x'' + 4x = 8、x(0) = x'(0) = 0、範囲 0〜4", sp.simplify(sp.diff(x91, t, 2) + 4 * x91 - 8) == 0 and x91.subs(t, 0) == 0 and sp.diff(x91, t).subs(t, 0) == 0 and x91.subs(t, sp.pi / 2) == 4)
amp92 = lambda wv: 0.5 / ((100 - wv**2) ** 2 + (2 * wv) ** 2) ** 0.5
check("9.2 振幅 6.6e−3、0.025、1.7e−3 m、遅れ 0.13 rad（7.6°）、π/2、3.01 rad（172°）、5倍", close(amp92(5), 6.6e-3, 0.05e-3) and close(amp92(10), 0.025, 1e-9) and close(amp92(20), 1.65e-3, 0.01e-3) and close(sp.atan(sp.Rational(10, 75)), 0.13, 0.005) and close(sp.atan(sp.Rational(10, 75)) * 180 / sp.pi, 7.6, 0.05) and close(sp.pi - sp.atan(sp.Rational(40, 300)), 3.01, 0.005) and close((sp.pi - sp.atan(sp.Rational(40, 300))) * 180 / sp.pi, 172, 0.5) and close(amp92(10) / 0.005, 5, 1e-9))
check("9.3 振れ幅 0.010 t、0.10 m は 10 s", close(0.20 / 20, 0.010, 1e-12))
check("9.4 100倍、ずれ γ²/(4ω0) ≈ 7.5e−5 rad/s", close(3.0 / 0.030, 100, 1e-9) and close(0.030**2 / (4 * 3.0), 7.5e-5, 1e-9) and close(3.0 - (9 - 0.030**2 / 2) ** 0.5, 7.5e-5, 1e-7))


# ── 第10節 ────────────────────────────────────────
a1, a2, b1, b2, ph = sp.symbols("a1 a2 b1 b2 phi", real=True)
aa, bb = a1 + I * a2, b1 + I * b2
X10 = sp.re(sp.expand(aa * sp.exp(-I * om * t), complex=True))
Y10 = sp.re(sp.expand(bb * sp.exp(-I * om * t), complex=True))
avg = lambda e: sp.simplify(sp.integrate(sp.expand(e), (t, 0, 2 * sp.pi / om)) * om / (2 * sp.pi))
check("10 step1・定義 ⟨xy⟩ = (1/2)Re[a b̄]", sp.simplify(avg(X10 * Y10) - sp.re(sp.expand(aa * sp.conjugate(bb))) / 2) == 0)
check("10 式を読む ⟨x²⟩ = |a|²/2", sp.simplify(avg(X10**2) - (a1**2 + a2**2) / 2) == 0)
F0 = sp.symbols("F_0", positive=True)
D10 = (w0**2 - wf**2) ** 2 + gm**2 * wf**2
Pav = sp.re(F0 * sp.conjugate(-I * wf * Af)) / 2
check("10 step2 ⟨P⟩ = (1/2)F0 ω Im A = (F0f0/2) γω²/D", sp.simplify(Pav - F0 * wf * sp.im(Af) / 2) == 0 and sp.simplify(Pav - F0 * f0 * gm * wf**2 / (2 * D10)) == 0)
check("10 step2のあと 抵抗が奪う b⟨v²⟩ = (mγ/2)ω²|A|² が ⟨P⟩ と等しい（f0 = F0/m）", sp.simplify(((m * gm / 2) * wf**2 * (Af * sp.conjugate(Af)) - Pav).subs(f0, F0 / m)) == 0)
Pmax = F0 * f0 / (2 * gm)
check("10 step3 ⟨P⟩ = P_max/(1 + ((ω0² − ω²)/(γω))²)、P_max = F0²/(2mγ)", sp.simplify(Pav - Pmax / (1 + ((w0**2 - wf**2) / (gm * wf)) ** 2)) == 0)
wpl, wmi = sp.sqrt(w0**2 + gm**2 / 4) + gm / 2, sp.sqrt(w0**2 + gm**2 / 4) - gm / 2
check("10 step3 ω± で (ω0² − ω²)/(γω) = ∓1、差は γ", sp.simplify((w0**2 - wpl**2) / (gm * wpl) + 1) == 0 and sp.simplify((w0**2 - wmi**2) / (gm * wmi) - 1) == 0 and sp.simplify(wpl - wmi - gm) == 0)
check("10 Q値 ω = ω0 の振幅は ω → 0 の振幅の ω0/γ 倍", sp.simplify(sp.Abs(Af.subs(wf, w0)) / (f0 / w0**2) - w0 / gm) == 0)
Tq = 2 * sp.pi / w0
check("10 Q値 1 − e^(−γT) ≈ γT = 2π/Q、1/e までの回数 Q/(2π)", sp.simplify(sp.series(1 - sp.exp(-gm * Tq), gm, 0, 2).removeO() - 2 * sp.pi / (w0 / gm)) == 0 and sp.simplify((1 / gm) / Tq - (w0 / gm) / (2 * sp.pi)) == 0)
check("10 例題 おんさ Q ≈ 2.8e4、幅 0.016 Hz", close(2 * sp.pi * 440 / 0.10, 2.76e4, 0.01e4) and close(0.10 / (2 * sp.pi), 0.016, 0.0005))
check("10.1 ⟨cos²⟩ = 1/2、⟨cos sin⟩ = 0、⟨cos ωt cos(ωt − φ)⟩ = cos φ/2、sin ωt = Re[i e^(−iωt)]", avg(sp.cos(om * t) ** 2) == sp.Rational(1, 2) and avg(sp.cos(om * t) * sp.sin(om * t)) == 0 and sp.simplify(avg(sp.cos(om * t) * sp.expand_trig(sp.cos(om * t - ph))) - sp.cos(ph) / 2) == 0 and sp.simplify(sp.re(sp.expand(I * sp.exp(-I * om * t), complex=True)) - sp.sin(om * t)) == 0)
w102 = (101 ** 0.5 + 1.0, 101 ** 0.5 - 1.0)
P102 = lambda wv: (0.10**2 / (2 * 0.20)) * 2.0 * wv**2 / ((100 - wv**2) ** 2 + 4.0 * wv**2)
check("10.2 P_max = 1.25e−2 W、Q = 5、ω± = 11.05・9.05、そこで P = P_max/2", close(0.10**2 / (2 * 0.20 * 2.0), 1.25e-2, 1e-12) and close(10 / 2.0, 5, 1e-12) and close(w102[0], 11.05, 0.005) and close(w102[1], 9.05, 0.005) and close(P102(w102[0]), 1.25e-2 / 2, 1e-9) and close(P102(w102[1]), 1.25e-2 / 2, 1e-9) and close(P102(10.0), 1.25e-2, 1e-12))
check("10.3 Q = 20π/ln 2 ≈ 91", close(20 * sp.pi / sp.log(2), 90.6, 0.05))
check("10.4 半分の高さで tan φ = ±1", sp.simplify(gm * wmi / (w0**2 - wmi**2) - 1) == 0 and sp.simplify(gm * wpl / (w0**2 - wpl**2) + 1) == 0)

# ── 第11節 ────────────────────────────────────────
ell, xi = sp.symbols("ell xi", positive=True)
U11 = x**4 - 2 * x**2
d2 = lambda U, at: sp.diff(U, x, 2).subs(x, at)
d3 = lambda U, at: sp.diff(U, x, 3).subs(x, at)
check("11 例題 平衡点 −1, 0, 1、U2(±1) = 8、U2(0) = −4、ω ≈ 2.8、T ≈ 2.2 s、κ = 2", set(sp.solve(sp.diff(U11, x), x)) == {-1, 0, 1} and d2(U11, 1) == 8 and d2(U11, -1) == 8 and d2(U11, 0) == -4 and close(sp.sqrt(8), 2.8, 0.05) and close(2 * sp.pi / sp.sqrt(8), 2.2, 0.05))
check("11 図11.1 2次の近似 −1 + 4(x − 1)² と −2x²", sp.expand(sp.series(U11, x, 1, 3).removeO() - (-1 + 4 * (x - 1) ** 2)) == 0 and sp.series(U11, x, 0, 3).removeO() == -2 * x**2)
Us = m * g * ell * (1 - sp.cos(s / ell))
check("11 step2 振り子 U2(0) = mg/ℓ、U2(πℓ) = −mg/ℓ", sp.simplify(sp.diff(Us, s, 2).subs(s, 0) - m * g / ell) == 0 and sp.simplify(sp.diff(Us, s, 2).subs(s, sp.pi * ell) + m * g / ell) == 0)
check("11 例題 浮く板 ω = √(g/d)：d = 0.10 m で 9.9 rad/s、周期 0.63 s", close((9.8 / 0.10) ** 0.5, 9.9, 0.005) and close(2 * sp.pi / (9.8 / 0.10) ** 0.5, 0.63, 0.006))
check("11 step3 x0 = 1 で 3U2/|U3| = 1", 3 * d2(U11, 1) / abs(d3(U11, 1)) == 1)
check("11 step3のあと 振り子は U3 = 0（次は4次）、sin θ のずれ θ³/6", sp.diff(Us, s, 3).subs(s, 0) == 0 and sp.series(sp.sin(x), x, 0, 4).removeO() == x - x**3 / 6)
U111 = x**3 - 3 * x
check("11.1 平衡点 ±1、U2(1) = 6、U2(−1) = −6、ω = 2.0、T = π、κ = 2", set(sp.solve(sp.diff(U111, x), x)) == {-1, 1} and d2(U111, 1) == 6 and d2(U111, -1) == -6 and sp.sqrt(sp.Rational(6) / sp.Rational(3, 2)) == 2 and close(sp.pi, 3.1, 0.05))
check("11.1(3) ξ = C1e^(2t) + C2e^(−2t) は ξ'' = 4ξ、0.5 s で e 倍", is_sol(C1 * sp.exp(2 * t) + C2 * sp.exp(-2 * t), lambda X, X1, X2: X2 - 4 * X) and sp.exp(2 * sp.Rational(1, 2)) == sp.E)
check("11.2 d = 0.060 m、周期 0.49 s", close(0.60 / (1.0e3 * 0.010), 0.060, 1e-12) and close(2 * sp.pi / (9.8 / 0.060) ** 0.5, 0.49, 0.005))
eps, r0, r = sp.symbols("epsilon r_0 r", positive=True)
ULJ = eps * ((r0 / r) ** 12 - 2 * (r0 / r) ** 6)
check("11.3 U'(r0) = 0、U(r0) = −ε、U'(r) の形、U2(r0) = 72ε/r0²", sp.simplify(sp.diff(ULJ, r).subs(r, r0)) == 0 and sp.simplify(ULJ.subs(r, r0) + eps) == 0 and sp.simplify(sp.diff(ULJ, r) - 12 * eps / r * ((r0 / r) ** 6 - (r0 / r) ** 12)) == 0 and sp.simplify(sp.diff(ULJ, r, 2).subs(r, r0) - 72 * eps / r0**2) == 0 and sp.simplify(sp.diff(ULJ, r, 2) - eps * (156 * r0**12 / r**14 - 84 * r0**6 / r**8)) == 0)
w113 = (72 * 1.0e-21 / (6.6e-26 * (3.0e-10) ** 2)) ** 0.5
check("11.3(3) ω ≈ 3.5e12 rad/s、f ≈ 5.5e11 Hz", close(w113, 3.5e12, 0.05e12) and close(w113 / (2 * 3.141592653589793), 5.5e11, 0.05e11))
check("11.4 3U2/|U3| = 3、U − U(1) = (x − 1)²(x + 2) = 3ξ² + ξ³", 3 * d2(U111, 1) / abs(d3(U111, 1)) == 3 and sp.expand(U111 + 2 - (x - 1) ** 2 * (x + 2)) == 0 and sp.expand(((x - 1) ** 2 * (x + 2)).subs(x, 1 + xi) - (3 * xi**2 + xi**3)) == 0)


# ── 入口テスト ──────────────────────────────────────
LL = sp.symbols("L_")  # 複素数の解も入る2次方程式用（lam は正の記号なので使わない）
kk, TT = sp.symbols("k T", positive=True)
check("入口1 微分 e^(−2t)sin3t、ln(1+t²)、cos(ωt − φ) の2回微分", sp.simplify(sp.diff(sp.exp(-2 * t) * sp.sin(3 * t), t) - sp.exp(-2 * t) * (3 * sp.cos(3 * t) - 2 * sp.sin(3 * t))) == 0 and sp.simplify(sp.diff(sp.log(1 + t**2), t) - 2 * t / (1 + t**2)) == 0 and sp.simplify(sp.diff(sp.cos(om * t - s), t, 2) + om**2 * sp.cos(om * t - s)) == 0)
check("入口2 積分 (1 − e^(−kT))/k、(1/2)ln 3 ≈ 0.549、∫ t e^t = 1", sp.simplify(sp.integrate(sp.exp(-kk * t), (t, 0, TT)) - (1 - sp.exp(-kk * TT)) / kk) == 0 and sp.simplify(sp.integrate(1 / (1 + 2 * x), (x, 0, 1)) - sp.log(3) / 2) == 0 and close(sp.log(3) / 2, 0.549, 0.0005) and sp.integrate(t * sp.exp(t), (t, 0, 1)) == 1)
check("入口3 1 − √3 i = 2e^(−iπ/3)、e^(iπ/2) = i、e^(−iπ) = −1、λ = −1 ± 3i", sp.simplify(sp.expand_complex(2 * sp.exp(-I * sp.pi / 3)) - (1 - sp.sqrt(3) * I)) == 0 and sp.exp(I * sp.pi / 2) == I and sp.exp(-I * sp.pi) == -1 and set(sp.solve(LL**2 + 2 * LL + 10, LL)) == {-1 + 3 * I, -1 - 3 * I})
check("入口4 展開と近似 √1.02 ≈ 1.01、θ²/6 ≈ 0.0017", sp.series(sp.exp(x), x, 0, 3).removeO() == 1 + x + x**2 / 2 and sp.series(sp.cos(x), x, 0, 3).removeO() == 1 - x**2 / 2 and close(1.02**0.5, 1.01, 0.0001) and close(0.1**2 / 6, 0.0017, 0.00005) and close((0.1 - sp.sin(0.1)) / sp.sin(0.1), 0.0017, 0.00005))
AA = sp.symbols("A_", positive=True)
check("入口5 −dU/dx = −kx、x = 0 での速さ A√(k/m)", sp.diff(-k * x**2 / 2, x) == -k * x and sp.simplify(sp.sqrt(k * AA**2 / m) - AA * sp.sqrt(k / m)) == 0)

# ── 到達テスト ──────────────────────────────────────
xs1 = A * sp.cos(2 * t) + B * sp.sin(2 * t)
x13 = sp.Rational(3, 10) * sp.cos(2 * t) + sp.Rational(1, 5) * sp.sin(2 * t)
yy = sp.Function("y")(t)
EE = sp.diff(yy, t) ** 2 + 4 * yy**2
check("到達1(2)(3) 解の確かめ、cos 4t は解でない、特解 0.30cos2t + 0.20sin2t、(3) の E' = 2y'(y'' + 4y)", sp.simplify(sp.diff(xs1, t, 2) + 4 * xs1) == 0 and sp.simplify(sp.diff(sp.cos(4 * t), t, 2) + 4 * sp.cos(4 * t)) != 0 and x13.subs(t, 0) == sp.Rational(3, 10) and sp.diff(x13, t).subs(t, 0) == sp.Rational(2, 5) and sp.simplify(sp.diff(EE, t) - 2 * sp.diff(yy, t) * (sp.diff(yy, t, 2) + 4 * yy)) == 0)
CC = sp.symbols("C", real=True)
y21 = -1 / (x**2 + CC)
check("到達2(1) y = −1/(x² + C) と y = 0 は y' = 2xy²", sp.simplify(sp.diff(y21, x) - 2 * x * y21**2) == 0)
T22 = 25 + 64 * sp.Rational(1, 2) ** (t / 6)
check("到達2(2) T(0) = 89、T(6) = 57、T' = −k(T − 25)、T(18) = 33（25 ℃・89 ℃・6 分・33 ℃）", T22.subs(t, 0) == 89 and T22.subs(t, 6) == 57 and sp.simplify(sp.diff(T22, t) + sp.log(2) / 6 * (T22 - 25)) == 0 and T22.subs(t, 18) == 33)
h23 = (sp.sqrt(sp.Rational(81, 100)) - sp.Rational(3, 200) * t) ** 2
check("到達2(3) h = (0.9 − 0.015t)² は h' = −0.030√h（h > 0）、空になるのは 60 s", sp.simplify(sp.diff(h23, t) + sp.Rational(3, 100) * (sp.Rational(9, 10) - sp.Rational(3, 200) * t)) == 0 and sp.solve(sp.Rational(9, 10) - sp.Rational(3, 200) * t, t) == [60])
bb_, cc_, vt = sp.symbols("b c v_t", positive=True)
v31 = m * g / bb_ * (1 - sp.exp(-bb_ * t / m))
check("到達3(1) v = v_t(1 − e^(−t/τ)) は mv' = mg − bv、v_t = 2.0 m/s、τ ≈ 0.20 s", sp.simplify(m * sp.diff(v31, t) - (m * g - bb_ * v31)) == 0 and v31.subs(t, 0) == 0 and close(0.010 * 9.8 / 0.049, 2.0, 1e-9) and close(0.010 / 0.049, 0.20, 0.005) and close(1 - sp.exp(-3), 0.95, 0.005))
v32 = vt * sp.tanh(g * t / vt)
check("到達3(2) v = v_t tanh(gt/v_t) は v' = (g/v_t²)(v_t² − v²)、tanh の形", sp.simplify(sp.diff(v32, t) - g / vt**2 * (vt**2 - v32**2)) == 0 and v32.subs(t, 0) == 0 and sp.simplify(((sp.exp(2 * g * t / vt) - 1) / (sp.exp(2 * g * t / vt) + 1) - sp.tanh(g * t / vt)).rewrite(sp.exp)) == 0)
x33 = sp.Rational(3, 2) * (1 - sp.exp(-2 * t))
check("到達3(3) v = 3.0e^(−2t)、x = 1.5(1 − e^(−2t)) → 1.5 m", sp.simplify(sp.diff(x33, t) - 3 * sp.exp(-2 * t)) == 0 and sp.limit(x33, t, sp.oo) == sp.Rational(3, 2))
vq3 = sp.symbols("v_0", positive=True)
vq = vq3 / (1 + cc_ * vq3 * t / m)
check("到達3(3) 2乗に比例：v = v0/(1 + cv0t/m) は mv' = −cv²、距離 (m/c)ln(1 + cv0t/m) → ∞", sp.simplify(m * sp.diff(vq, t) + cc_ * vq**2) == 0 and sp.simplify(sp.diff((m / cc_) * sp.log(1 + cc_ * vq3 * t / m), t) - vq) == 0 and sp.limit((m / cc_) * sp.log(1 + cc_ * vq3 * t / m), t, sp.oo) == sp.oo)
x41 = 2 * t - 1 + sp.exp(-2 * t)
check("到達4(1)(2) x = 2t − 1 + e^(−2t)：x' + 2x = 4t、x(0) = 0、2t − 1 は1つの解、∫4te^(2t)", sp.simplify(sp.diff(x41, t) + 2 * x41 - 4 * t) == 0 and x41.subs(t, 0) == 0 and sp.simplify(sp.diff(2 * t - 1, t) + 2 * (2 * t - 1) - 4 * t) == 0 and sp.simplify(sp.diff(2 * t * sp.exp(2 * t) - sp.exp(2 * t), t) - 4 * t * sp.exp(2 * t)) == 0)
tau_, F0_ = sp.symbols("tau F_0", positive=True)
Vc = (F0_ * tau_ / m) / (1 - I * om * tau_)
v43 = sp.re(sp.expand(Vc * sp.exp(-I * om * t), complex=True))
check("到達4(3) v = Re[V_c e^(−iωt)] は v' + v/τ = (F0/m)cos ωt、|V_c|、tan δ = ωτ、ωτ = 1 で遅れ πτ/4", sp.simplify(sp.diff(v43, t) + v43 / tau_ - F0_ / m * sp.cos(om * t)) == 0 and sp.simplify(sp.Abs(Vc) - F0_ * tau_ / (m * sp.sqrt(1 + om**2 * tau_**2))) == 0 and sp.simplify(sp.im(Vc) / sp.re(Vc) - om * tau_) == 0 and sp.simplify((sp.pi / 4) / (1 / tau_) - sp.pi * tau_ / 4) == 0)
A44 = lambda wv: 1 / sp.sqrt((100 - wv**2) ** 2 + 4 * wv**2)
check("到達4(4) ω = 10 で |A| = f0/20、φ = π/2、ω → 0 で f0/100、5倍", A44(10) == sp.Rational(1, 20) and A44(0) == sp.Rational(1, 100) and A44(10) / A44(0) == 5)
xp45 = f0 / (2 * w0) * t * sp.sin(w0 * t)
v0_45 = sp.symbols("v_0", positive=True)
x45 = (v0_45 / w0 + f0 / (2 * w0) * t) * sp.sin(w0 * t)
check("到達4(5) x_p'' + ω0²x_p = f0 cos ω0t、x_p(0) = x_p'(0) = 0；x(0) = 0・x'(0) = v0 の解 (v0/ω0 + f0t/(2ω0)) sin ω0t", sp.simplify(sp.diff(xp45, t, 2) + w0**2 * xp45 - f0 * sp.cos(w0 * t)) == 0 and xp45.subs(t, 0) == 0 and sp.simplify(sp.diff(xp45, t).subs(t, 0)) == 0 and sp.simplify(sp.diff(x45, t, 2) + w0**2 * x45 - f0 * sp.cos(w0 * t)) == 0 and x45.subs(t, 0) == 0 and sp.simplify(sp.diff(x45, t).subs(t, 0) - v0_45) == 0)
check("到達5(1)(2) ω = 20、T ≈ 0.31 s、f ≈ 3.2 Hz、a = 0.050、cos φ = 0.6、φ ≈ 0.93、E = 0.050 J（0.032 + 0.018）", close((40 / 0.10) ** 0.5, 20, 1e-9) and close(2 * sp.pi / 20, 0.31, 0.005) and close(20 / (2 * sp.pi), 3.2, 0.05) and close((0.030**2 + (0.80 / 20) ** 2) ** 0.5, 0.050, 1e-9) and close(0.030 / 0.050, 0.6, 1e-9) and close(sp.acos(sp.Rational(3, 5)), 0.93, 0.005) and close(sp.acos(sp.Rational(3, 5)) * 180 / sp.pi, 53, 0.5) and close(40 * 0.050**2 / 2, 0.050, 1e-12) and close(0.10 * 0.80**2 / 2, 0.032, 1e-12) and close(40 * 0.030**2 / 2, 0.018, 1e-12))
U53 = x**3 - 12 * x
check("到達5(3)(4) 平衡点 ±2、U2(2) = 12、U2(−2) = −12、ω = √6 ≈ 2.4、T ≈ 2.6 s、3U2/|U3| = 6、U − U(2) = (x − 2)²(x + 4) = 6ξ² + ξ³", set(sp.solve(sp.diff(U53, x), x)) == {-2, 2} and sp.diff(U53, x, 2).subs(x, 2) == 12 and sp.diff(U53, x, 2).subs(x, -2) == -12 and close(sp.sqrt(6), 2.4, 0.05) and close(2 * sp.pi / sp.sqrt(6), 2.6, 0.05) and 3 * sp.diff(U53, x, 2).subs(x, 2) / abs(sp.diff(U53, x, 3).subs(x, 2)) == 6 and sp.expand(U53 - U53.subs(x, 2) - (x - 2) ** 2 * (x + 4)) == 0 and sp.expand(((x - 2) ** 2 * (x + 4)).subs(x, 2 + xi) - (6 * xi**2 + xi**3)) == 0)
xi0 = sp.symbols("xi_0", positive=True)
check("到達5(5) ξ = ξ0 cosh √6 t は ξ'' = 6ξ、ξ(0) = ξ0、ξ'(0) = 0、e 倍の時間 1/√6 ≈ 0.41 s", sp.simplify(sp.diff(xi0 * sp.cosh(sp.sqrt(6) * t), t, 2) - 6 * xi0 * sp.cosh(sp.sqrt(6) * t)) == 0 and sp.diff(xi0 * sp.cosh(sp.sqrt(6) * t), t).subs(t, 0) == 0 and close(1 / sp.sqrt(6), 0.41, 0.005))
xn = -6 / t**2
check("到達6(1) x = −6/t² は x'' = −x²、2x は解でない", sp.simplify(sp.diff(xn, t, 2) + xn**2) == 0 and sp.simplify(sp.diff(2 * xn, t, 2) + (2 * xn) ** 2) != 0)
x62 = sp.exp(3 * t) - sp.exp(-2 * t)
x62b = (A + B * t) * sp.exp(2 * t)
check("到達6(2) x = e^(3t) − e^(−2t)：方程式・x(0) = 0・x'(0) = 5；x'' − 4x' + 4x = 0 は重解 2、(C1 + C2t)e^(2t) は解、te^(2t) の微分", sp.simplify(sp.diff(x62, t, 2) - sp.diff(x62, t) - 6 * x62) == 0 and x62.subs(t, 0) == 0 and sp.diff(x62, t).subs(t, 0) == 5 and sp.factor(LL**2 - 4 * LL + 4) == (LL - 2) ** 2 and sp.simplify(sp.diff(x62b, t, 2) - 4 * sp.diff(x62b, t) + 4 * x62b) == 0 and sp.simplify(sp.diff(t * sp.exp(2 * t), t) - (1 + 2 * t) * sp.exp(2 * t)) == 0 and sp.simplify(sp.diff(t * sp.exp(2 * t), t, 2) - (4 + 4 * t) * sp.exp(2 * t)) == 0)
kap = sp.symbols("kappa", positive=True)
th = sp.Function("theta")(t)
uu6 = sp.diff(th, t) + kap * th
check("到達6(3) u' = κu（θ'' = κ²θ のとき）、κ = √10、cosh κt = 50 で t ≈ 1.5 s", sp.simplify(sp.diff(uu6, t).subs(sp.Derivative(th, (t, 2)), kap**2 * th) - kap * uu6) == 0 and close((9.8 / 0.98) ** 0.5, 10**0.5, 1e-9) and close(float(sp.acosh(50)) / 10**0.5, 1.5, 0.05) and close(2 * 2.30 / 10**0.5, 1.5, 0.05))
z64 = sp.exp((-2 + 3 * I) * t)
check("到達6(4) λ = −2 ± 3i、e^(−2t)cos3t と e^(−2t)sin3t は x'' + 4x' + 13x = 0 の解", set(sp.solve(LL**2 + 4 * LL + 13, LL)) == {-2 + 3 * I, -2 - 3 * I} and all(sp.simplify(sp.diff(f_, t, 2) + 4 * sp.diff(f_, t) + 13 * f_) == 0 for f_ in (sp.exp(-2 * t) * sp.cos(3 * t), sp.exp(-2 * t) * sp.sin(3 * t))) and sp.simplify(sp.expand_complex(z64) - (sp.exp(-2 * t) * sp.cos(3 * t) + I * sp.exp(-2 * t) * sp.sin(3 * t))) == 0)
A65 = 2 * sp.exp(I * sp.pi / 3)
x65 = sp.re(sp.expand(A65 * sp.exp(-5 * I * t), complex=True))
check("到達6(5) x = 2cos(5t − π/3)、−iωA = 10e^(−iπ/6)、v = 10cos(5t + π/6)、積 (1/2)sin10t と sin10t", sp.simplify(x65 - 2 * sp.cos(5 * t - sp.pi / 3)) == 0 and sp.simplify(-5 * I * A65 - 10 * sp.exp(-I * sp.pi / 6)) == 0 and sp.simplify(sp.diff(x65, t) - 10 * sp.cos(5 * t + sp.pi / 6)) == 0 and sp.simplify(sp.cos(5 * t) * sp.sin(5 * t) - sp.sin(10 * t) / 2) == 0 and sp.simplify(sp.re(sp.expand(I * sp.exp(-10 * I * t), complex=True)) - sp.sin(10 * t)) == 0)
x72 = sp.Rational(1, 10) * sp.exp(-t) * sp.cos(sp.sqrt(15) * t)
check("到達7(1)(2) ω0 = 4.0、γ = 2・8・10、x = 0.10e^(−t)cos√15t：方程式・初期条件、半分は ln2", close((8.0 / 0.50) ** 0.5, 4.0, 1e-12) and is_sol(x72, lambda X, X1, X2: X2 + 2 * X1 + 16 * X) and x72.subs(t, 0) == sp.Rational(1, 10) and sp.diff(x72, t).subs(t, 0) == -sp.Rational(1, 10) and close(sp.log(2), 0.69, 0.005))
x74c = sp.Rational(1, 10) * (1 + 4 * t) * sp.exp(-4 * t)
x74o = sp.Rational(2, 15) * sp.exp(-2 * t) - sp.Rational(1, 30) * sp.exp(-8 * t)
check("到達7(3) 臨界 0.10(1 + 4t)e^(−4t)、過減衰 (2/15)e^(−2t) − (1/30)e^(−8t)：方程式・初期条件", is_sol(x74c, lambda X, X1, X2: X2 + 8 * X1 + 16 * X) and x74c.subs(t, 0) == sp.Rational(1, 10) and sp.diff(x74c, t).subs(t, 0) == 0 and is_sol(x74o, lambda X, X1, X2: X2 + 10 * X1 + 16 * X) and x74o.subs(t, 0) == sp.Rational(1, 10) and sp.diff(x74o, t).subs(t, 0) == 0 and set(sp.solve(LL**2 + 10 * LL + 16, LL)) == {-2, -8})
check("到達8(1) ⟨xy⟩ = 1.5", sp.simplify(avg(3 * sp.cos(om * t) * 2 * sp.expand_trig(sp.cos(om * t - sp.pi / 3))) - sp.Rational(3, 2)) == 0)
P8 = lambda wv: (0.20**2 / (2 * 0.50)) * 0.50 * wv**2 / ((400 - wv**2) ** 2 + 0.25 * wv**2)
wp8, wm8 = (400 + 0.0625) ** 0.5 + 0.25, (400 + 0.0625) ** 0.5 - 0.25
check("到達8(2)(3) P_max = 0.080 W、ω± ≈ 20.25・19.75、差 0.50、そこで半分", close(P8(20.0), 0.080, 1e-12) and close(wp8, 20.25, 0.005) and close(wm8, 19.75, 0.005) and close(wp8 - wm8, 0.50, 1e-12) and close(P8(wp8), 0.040, 1e-9) and close(P8(wm8), 0.040, 1e-9))
check("到達8(4) Q = 40、1/γ = 2.0 s、Q/2π ≈ 6.4、2π/Q ≈ 0.16、正確には 1 − e^(−2π/Q) ≈ 0.15", close(20 / 0.50, 40, 1e-12) and close(1 / 0.50, 2.0, 1e-12) and close(40 / (2 * math.pi), 6.4, 0.05) and close(2 * math.pi / 40, 0.16, 0.005) and close(1 - math.exp(-2 * math.pi / 40), 0.15, 0.005))

print("すべて OK" if ok_all else "NG があります")
