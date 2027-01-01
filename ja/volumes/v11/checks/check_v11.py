#!/usr/bin/env python3
"""第11巻「粒子から場へ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v11/checks/check_v11.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
import math
import numpy as np

x, t, y, s_ = sp.symbols("x t y s", real=True)
a, v, lam, w, L, h = sp.symbols("a v lambda omega L h", positive=True)
k = sp.symbols("k", real=True)
n = sp.symbols("n", integer=True, positive=True)
I_ = sp.I
pi = sp.pi
R = sp.Rational
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(p, q, tol):
    return abs(float(p) - float(q)) <= tol


def d2diff(f, aa):
    return sp.expand((f.subs(x, x + aa) - 2 * f + f.subs(x, x - aa)) / aa**2)


# ── 第1節 ──────────────────────────────────────────
u = sp.Function("u")
# ステップ2：2階差分の展開（一般の関数で、a の4次まで）
f = sp.Function("f")
expr = (f(x + a) - 2 * f(x) + f(x - a)) / a**2
tay = sp.series(expr, a, 0, 4).removeO().doit()
check("1 ステップ2：2階差分 = f'' + (a²/12) f'''' + O(a⁴)",
      sp.simplify(tay - (sp.diff(f(x), x, 2) + a**2 / 12 * sp.diff(f(x), x, 4))) == 0)
check("1 式を読む：u = x² の2階差分はちょうど2", sp.simplify(d2diff(x**2, a) - 2) == 0)
check("1 ステップ3：m/a · u'' = ka · (2階差分)/a²（mΩ² = k）、v = √(ka/ρ) = aΩ",
      sp.simplify(sp.sqrt(sp.Symbol("K", positive=True) * a / (sp.Symbol("m", positive=True) / a)) - a * sp.sqrt(sp.Symbol("K", positive=True) / sp.Symbol("m", positive=True))) == 0)
uu = sp.sin(2 * pi * x / lam) * sp.cos(w * t)
check("1 ステップ4：sin(2πx/λ)cos ωt が波動方程式の解 ⇔ ω² = (2πv/λ)²",
      sp.simplify((sp.diff(uu, t, 2) - v**2 * sp.diff(uu, x, 2)).subs(w, 2 * pi * v / lam)) == 0)
th = sp.symbols("theta", positive=True)
check("1 ステップ4：比 sin(θ/2)/(θ/2) ≈ 1 − θ²/24", sp.simplify(sp.series(sp.sin(th / 2) / (th / 2), th, 0, 4).removeO() - (1 - th**2 / 24)) == 0)
check("1 ステップ4：θ = 0.2π で比 0.984（2%未満）", close(math.sin(0.1 * math.pi) / (0.1 * math.pi), 0.984, 0.0005))
th_s = 2 * math.pi * 3e-10 / 5
check("1 例題：θ ≈ 3.8×10⁻¹⁰、θ²/24 ≈ 6×10⁻²¹", close(th_s, 3.8e-10, 0.05e-10) and close(th_s**2 / 24 / 1e-21, 6, 0.5))
# 確認問題
check("1.1(1) x³ の2階差分 = 6x", sp.simplify(d2diff(x**3, a) - 6 * x) == 0)
check("1.1(2) x⁴ の2階差分 = 12x² + 2a²、誤差の項 (a²/12)·24 = 2a²", sp.simplify(d2diff(x**4, a) - (12 * x**2 + 2 * a**2)) == 0 and a**2 / 12 * 24 == 2 * a**2)
m12, a12, k12 = 0.015, 0.030, 150.0
rho12 = m12 / a12; Om12 = math.sqrt(k12 / m12); v12 = a12 * Om12
check("1.2(1) ρ = 0.50 kg/m、Ω = 100 rad/s、v = 3.0 m/s（= √(ka/ρ)）", close(rho12, 0.5, 1e-12) and close(Om12, 100, 1e-9) and close(v12, 3.0, 1e-12) and close(math.sqrt(k12 * a12 / rho12), 3.0, 1e-12))
lat = lambda lm: 2 * Om12 * math.sin(math.pi * a12 / lm)
cont = lambda lm: 2 * math.pi * v12 / lm
check("1.2(2) λ = 0.60 m：列 31.3、連続 31.4 rad/s（0.4%）", close(lat(0.6), 31.3, 0.05) and close(cont(0.6), 31.4, 0.05) and close(1 - lat(0.6) / cont(0.6), 0.004, 0.0005))
check("1.2(2) λ = 0.060 m：列 200、連続 314 rad/s", close(lat(0.06), 200, 1e-9) and close(cont(0.06), 314, 0.5))
uq = (x - v * t)**2
check("1.3(2) (x − vt)² は波動方程式を満たす", sp.simplify(sp.diff(uq, t, 2) - v**2 * sp.diff(uq, x, 2)) == 0)
kk, F_, d_ = sp.symbols("k_s F d", positive=True)
check("1.4 2本直列：伸び 2F/k = d → F = (k/2)d", sp.simplify(sp.solve(sp.Eq(2 * F_ / kk, d_), F_)[0] - kk / 2 * d_) == 0)

# ── 第2節 ──────────────────────────────────────────
S_, rho_, dx_, al_ = sp.symbols("S rho Delta_x alpha", positive=True)
check("2 ステップ2：sin α ≈ tan α の誤差は α²/2 の割合（tan − sin ≈ α³/2）", sp.simplify(sp.series(sp.tan(al_) - sp.sin(al_), al_, 0, 4).removeO() - al_**3 / 2) == 0)
check("2 ステップ3：横の力 S cos α(x+Δx) − S cos α(x) に α の1次の項はない", sp.series(sp.cos(al_), al_, 0, 2).removeO() == 1)
check("2 手が止まり：傾き 0.05 で長さの違い 0.13%", close(math.sqrt(1 + 0.05**2) - 1, 0.00125, 0.00002))
check("2 例題：S = 90 N、ρ = 1.0×10⁻³ kg/m で v = 300 m/s、ρ 4倍で 150 m/s", close(math.sqrt(90 / 1e-3), 300, 1e-9) and close(math.sqrt(90 / 4e-3), 150, 1e-9))
check("2 ステップ4：傾き 0.003/0.33 ≈ 0.01、α²/2 ≈ 5×10⁻⁵", close(0.003 / 0.325, 0.0092, 0.0002) and close((0.01)**2 / 2, 5e-5, 1e-12))
check("2 ステップ4：たるみ ρgL²/(8S) ≈ 6×10⁻⁶ m（ギター）", close(1e-3 * 9.8 * 0.65**2 / (8 * 90), 5.75e-6, 0.05e-6))
# ステップ5：ビーズの列 k = S/a、v² = ka/ρ = S/ρ
mb, ab = sp.symbols("m_b a_b", positive=True)
check("2 ステップ5：k = S/a として v² = ka/ρ = S/ρ（ρ = m/a）", sp.simplify((S_ / ab) * ab / (mb / ab) - S_ / (mb / ab)) == 0)
# 確認問題
check("2.1 v = 200 m/s、2倍には 160 N", close(math.sqrt(40 / 1e-3), 200, 1e-9) and close(math.sqrt(160 / 1e-3), 400, 1e-9))
rho22 = 7.9e3 * math.pi * (0.25e-3)**2
check("2.2 ρ ≈ 1.55×10⁻³ kg/m、v ≈ 2.5×10² m/s", close(rho22, 1.55e-3, 0.01e-3) and close(math.sqrt(100 / rho22), 254, 1))
g_ = sp.symbols("g", positive=True)
usag = rho_ * g_ / (2 * S_) * x * (x - L)
check("2.3 u = (ρg/2S)x(x − L) が Su'' = ρg、両端0を満たし、まん中で −ρgL²/(8S)",
      sp.simplify(S_ * sp.diff(usag, x, 2) - rho_ * g_) == 0 and usag.subs(x, 0) == 0 and sp.simplify(usag.subs(x, L)) == 0 and sp.simplify(usag.subs(x, L / 2) + rho_ * g_ * L**2 / (8 * S_)) == 0)
uc = sp.Function("u")(x, t)
lhs = rho_ * sp.diff(uc, t, 2)
rhs = sp.diff(rho_ * g_ * x * sp.diff(uc, x), x)
check("2.4 ρ u_tt = ∂/∂x(ρgx u_x) を ρ で割ると u_tt = g ∂/∂x(x u_x)", sp.simplify(rhs / rho_ - g_ * sp.diff(x * sp.diff(uc, x), x)) == 0)

# ── 第3節 ──────────────────────────────────────────
F3 = sp.Function("F"); G3 = sp.Function("G")
u3 = F3(x - v * t) + G3(x + v * t)
check("3 ステップ1・定理：f(x − vt) + g(x + vt) は波動方程式を満たす", sp.simplify(sp.diff(u3, t, 2) - v**2 * sp.diff(u3, x, 2)) == 0)
xi, eta = sp.symbols("xi eta", real=True)
check("3 ステップ2：x = (ξ + η)/2、t = (η − ξ)/(2v) が ξ = x − vt、η = x + vt の逆", sp.simplify(((xi + eta) / 2) - v * ((eta - xi) / (2 * v)) - xi) == 0 and sp.simplify(((xi + eta) / 2) + v * ((eta - xi) / (2 * v)) - eta) == 0)
# 連鎖律の2階：任意の U(ξ, η) で u_tt − v² u_xx = −4v² U_ξη
Uf = sp.Function("U")
ux = Uf(x - v * t, x + v * t)
diff_expr = sp.diff(ux, t, 2) - v**2 * sp.diff(ux, x, 2)
p_, q_ = sp.symbols("p q")
test = sp.exp(p_) * sp.sin(2 * q_) + p_**3 * q_**2  # 具体的な U で確かめる
uxt = test.subs({p_: x - v * t, q_: x + v * t})
lhs3 = sp.diff(uxt, t, 2) - v**2 * sp.diff(uxt, x, 2)
rhs3 = (-4 * v**2 * sp.diff(test, p_, q_)).subs({p_: x - v * t, q_: x + v * t})
check("3 ステップ2：u_tt − v²u_xx = −4v² ∂²U/∂ξ∂η（具体的な U で）", sp.simplify(lhs3 - rhs3) == 0)
# ステップ4：ダランベールの公式が初期条件を満たし、波動方程式の解
u0 = sp.Function("u0"); w0 = sp.Function("w0")
sv = sp.symbols("sv", real=True)
udA = (u0(x - v * t) + u0(x + v * t)) / 2 + sp.Integral(w0(sv), (sv, x - v * t, x + v * t)) / (2 * v)
check("3 ステップ4：公式は t = 0 で u0、∂u/∂t は w0", sp.simplify(udA.subs(t, 0).doit() - u0(x)) == 0 and sp.simplify(sp.diff(udA, t).doit().subs(t, 0) - w0(x)) == 0)
check("3 ステップ4：公式は波動方程式を満たす", sp.simplify((sp.diff(udA, t, 2) - v**2 * sp.diff(udA, x, 2)).doit()) == 0)
# 例題：三角の山。t < b/v で u(0,t) = h(1 − vt/b)、t ≥ b/v で 0
def tri(X, hh=1.0, bb=1.0):
    return hh * max(0.0, 1 - abs(X) / bb)
vv, bb_, hh_ = 2.0, 0.5, 0.3
ok = all(close(0.5 * tri(-vv * tt, hh_, bb_) + 0.5 * tri(vv * tt, hh_, bb_), hh_ * max(0.0, 1 - vv * tt / bb_), 1e-12) for tt in np.linspace(0, 1, 41))
check("3 例題：u(0, t) = h(1 − vt/b)（t < b/v）、そのあと0", ok)
# 時刻 b/(2v) で上が平ら：|x| < b/2 で h/2
ok2 = all(close(0.5 * tri(X - vv * bb_ / (2 * vv), hh_, bb_) + 0.5 * tri(X + bb_ / 2, hh_, bb_), hh_ / 2, 1e-12) for X in np.linspace(-0.24, 0.24, 13))
check("3 例題：時刻 b/(2v) では |x| < b/2 で高さ h/2 の平ら", ok2)
# 確認問題
check("3.1(2) 1/(1 + (2x + 6t)²) = 1/(1 + 4(x + 3t)²)", sp.simplify(1 / (1 + (2 * x + 6 * t)**2) - 1 / (1 + 4 * (x + 3 * t)**2)) == 0)
check("3.1(3) sin x cos 5t = (sin(x + 5t) + sin(x − 5t))/2", sp.simplify(sp.sin(x) * sp.cos(5 * t) - (sp.sin(x + 5 * t) + sp.sin(x - 5 * t)) / 2) == 0)
bq = sp.symbols("b_q", positive=True)
u32 = h / 2 * (sp.exp(-(x - v * t)**2 / bq**2) + sp.exp(-(x + v * t)**2 / bq**2))
check("3.2 u(0, t) = h e^{−v²t²/b²}、1/e になるのは t = b/v", sp.simplify(u32.subs(x, 0) - h * sp.exp(-v**2 * t**2 / bq**2)) == 0 and sp.simplify(u32.subs({x: 0, t: bq / v}) - h / sp.E) == 0)
Wq = 1.3
def u33(tt, vv=2.0, bb=0.5):
    lo, hi = -vv * tt, vv * tt
    ov = max(0.0, min(hi, bb) - max(lo, -bb))
    return Wq * ov / (2 * vv)
check("3.3 u(0, t) = Wt（vt ≤ b）、Wb/v（vt ≥ b）", all(close(u33(tt), Wq * min(tt, 0.5 / 2.0), 1e-12) for tt in np.linspace(0, 1, 21)))
check("3.4 (10 − 0.10)/200 ≈ 0.050 s", close((10 - 0.10) / 200, 0.0495, 1e-12))

# ── 第4節 ──────────────────────────────────────────
aa, kp, ph1, ph2 = sp.symbols("a k_p phi_1 phi_2", real=True)
check("4 ステップ1：a cos(k(x − vt) + φ) = a cos(kx − ωt + φ)（ω = vk）", sp.simplify(sp.cos(kp * (x - v * t) + ph1) - sp.cos(kp * x - v * kp * t + ph1)) == 0)
check("4 式を読む：ω/k = fλ（ω = 2πf、k = 2π/λ）", sp.simplify((2 * pi * sp.Symbol("f", positive=True)) / (2 * pi / lam) - sp.Symbol("f", positive=True) * lam) == 0)
ex = sp.exp(I_ * (kp * x - w * t))
check("4 ステップ3：e^{i(kx−ωt)} の x 微分で ik、t 微分で −iω", sp.simplify(sp.diff(ex, x) - I_ * kp * ex) == 0 and sp.simplify(sp.diff(ex, t) + I_ * w * ex) == 0)
check("4 ステップ3：Re[a e^{iφ} e^{i(kx−ωt)}] = a cos(kx − ωt + φ)", sp.simplify(sp.re(sp.expand_complex(sp.Symbol("a", positive=True) * sp.exp(I_ * ph1) * sp.exp(I_ * (kp * x - w * t)))) - sp.Symbol("a", positive=True) * sp.cos(kp * x - w * t + ph1)) == 0)
ap = sp.Symbol("a", positive=True)
amp2 = sp.expand_complex((ap * sp.exp(I_ * ph1) + ap * sp.exp(I_ * ph2)) * sp.conjugate(ap * sp.exp(I_ * ph1) + ap * sp.exp(I_ * ph2)))
check("4 例題：|a e^{iφ1} + a e^{iφ2}|² = 2a²(1 + cos(φ1 − φ2))", sp.simplify(sp.trigsimp(amp2 - 2 * ap**2 * (1 + sp.cos(ph1 - ph2)))) == 0)
check("4 ステップ4：aω/v = ak（ω = vk）= 傾きの最大", sp.simplify(ap * v * kp / v - ap * kp) == 0)
lam_g = 300 / 440; k_g = 2 * math.pi / lam_g; w_g = 2 * math.pi * 440
check("4 例題：λ ≈ 0.68 m、k ≈ 9.2 rad/m、ω ≈ 2.8×10³、aω ≈ 2.8 m/s、ak ≈ 0.009", close(lam_g, 0.68, 0.005) and close(k_g, 9.2, 0.05) and close(w_g, 2.76e3, 0.01e3) and close(1e-3 * w_g, 2.8, 0.05) and close(1e-3 * k_g, 0.0092, 0.0001))
# 確認問題
check("4.1 λ = 2π/3 ≈ 2.1 m、f ≈ 9.5 Hz、v_p = 20 m/s、aω = 1.2、ak = 0.060", close(2 * math.pi / 3, 2.09, 0.005) and close(60 / (2 * math.pi), 9.55, 0.01) and close(60 / 3.0, 20, 1e-12) and close(0.02 * 60, 1.2, 1e-12) and close(0.02 * 3, 0.06, 1e-12))
r = sp.exp(2 * pi * I_ / 3)
check("4.2 1 + r + r² = 0（r = e^{2πi/3}）", sp.simplify(sp.expand_complex(1 + r + r**2)) == 0)
check("4.3 a cos(kx − ωt) + a cos(kx + ωt) = 2a cos kx cos ωt", sp.simplify(sp.expand_trig(ap * sp.cos(kp * x - w * t) + ap * sp.cos(kp * x + w * t) - 2 * ap * sp.cos(kp * x) * sp.cos(w * t))) == 0)
check("4.4 v = 200 m/s、λ = 2.0 m、k = π、ak ≈ 6.3×10⁻³、aω ≈ 1.3 m/s", close(math.sqrt(40 / 1e-3), 200, 1e-9) and close(2e-3 * math.pi, 6.28e-3, 0.01e-3) and close(2e-3 * 2 * math.pi * 100, 1.26, 0.005))

# ── 第5節 ──────────────────────────────────────────
check("5 ステップ1：a cos(kx − ωt) − a cos(kx + ωt) = 2a sin kx sin ωt", sp.simplify(sp.expand_trig(ap * sp.cos(kp * x - w * t) - ap * sp.cos(kp * x + w * t) - 2 * ap * sp.sin(kp * x) * sp.sin(w * t))) == 0)
nn_ = sp.symbols("n_", integer=True, positive=True)
un = sp.sin(nn_ * pi * x / L) * sp.cos(nn_ * pi * v * t / L)
check("5 ステップ3：sin(nπx/L) cos(nπvt/L) は波動方程式の解で、両端0", sp.simplify(sp.diff(un, t, 2) - v**2 * sp.diff(un, x, 2)) == 0 and un.subs(x, 0) == 0 and sp.simplify(un.subs(x, L)) == 0)
check("5 例題：f1 = 300/1.3 ≈ 231 Hz、2f1 ≈ 462、3f1 ≈ 692、440 Hz には L ≈ 0.34 m", close(300 / 1.3, 230.8, 0.05) and close(600 / 1.3, 461.5, 0.05) and close(900 / 1.3, 692.3, 0.05) and close(300 / 880, 0.341, 0.0005))
# ステップ4：おもりの列の形 sin(njπ/(N+1)) = sin(jπ x_n/L)、a = L/(N+1)
NN4, jj = 9, 3
check("5 ステップ4：sin(njπ/(N+1)) = sin(jπ x_n/L)（N = 9、j = 3）", all(abs(math.sin(n * jj * math.pi / (NN4 + 1)) - math.sin(jj * math.pi * (n / (NN4 + 1)))) < 1e-12 for n in range(1, NN4 + 1)))
# ステップ5：固定端・自由端
uf = sp.sin((nn_ - R(1, 2)) * pi * x / L)
check("5 ステップ5：sin((n − 1/2)πx/L) は x = L で傾き0、λ = 4L/(2n − 1)", sp.simplify(sp.diff(uf, x).subs(x, L)) == 0 and sp.simplify(2 * pi / ((nn_ - R(1, 2)) * pi / L) - 4 * L / (2 * nn_ - 1)) == 0)
# 確認問題
v51 = math.sqrt(100 / 2.5e-3)
check("5.1 v = 200 m/s、f = 200, 400, 600 Hz、220 Hz には 121 N", close(v51, 200, 1e-9) and all(close(n * v51 / (2 * 0.5), 200 * n, 1e-9) for n in (1, 2, 3)) and close(2.5e-3 * (2 * 0.5 * 220)**2, 121, 1e-9))
check("5.2 節 0、0.63、1.26 m、腹 0.31、0.94 m、v = 60 m/s", close(math.pi / 5, 0.628, 0.001) and close(2 * math.pi / 5, 1.257, 0.001) and close(math.pi / 10, 0.314, 0.001) and close(3 * math.pi / 10, 0.942, 0.001) and close(300 / 5, 60, 1e-12))
check("5.2 0.010 sin 5x cos 300t = 0.005 sin(5x − 300t) + 0.005 sin(5x + 300t)", sp.simplify(sp.expand_trig(R(1, 100) * sp.sin(5 * x) * sp.cos(300 * t) - R(1, 200) * (sp.sin(5 * x - 300 * t) + sp.sin(5 * x + 300 * t)))) == 0)
check("5.3 25、75、125 Hz、n = 2 の節は x = 0 と 2/3 m", [(2 * n - 1) * 100 / 4.0 for n in (1, 2, 3)] == [25, 75, 125] and abs(math.sin(1.5 * math.pi * 2 / 3)) < 1e-12)
check("5.4 比 0.98（j = 1）、0.76（j = 4）", close(math.sin(math.pi / 10) / (math.pi / 10), 0.984, 0.001) and close(math.sin(2 * math.pi / 5) / (2 * math.pi / 5), 0.757, 0.001))

# ── 第6節 ──────────────────────────────────────────
Lp = sp.symbols("L_p", positive=True)
def bn_sine(f, nn, a0=0, a1=None):
    a1 = Lp if a1 is None else a1
    return sp.simplify(2 / Lp * sp.integrate(f * sp.sin(nn * pi * x / Lp), (x, a0, a1)))
tri_c = sp.Piecewise((2 * h * x / Lp, x < Lp / 2), (2 * h * (Lp - x) / Lp, True))
check("6 例題：中央をつまんだ形の b_n = (8h/(n²π²)) sin(nπ/2)（n = 1〜6）", all(sp.simplify(2 / Lp * (sp.integrate(2 * h * x / Lp * sp.sin(nn * pi * x / Lp), (x, 0, Lp / 2)) + sp.integrate(2 * h * (Lp - x) / Lp * sp.sin(nn * pi * x / Lp), (x, Lp / 2, Lp))) - 8 * h / (nn**2 * pi**2) * sp.sin(nn * pi / 2)) == 0 for nn in range(1, 7)))
# t = L/v で u = −u0（奇数のモードだけ、cos(nπ) = −1）
vv6 = 1.0; LL6 = 1.0; hh6 = 1.0
def u_series(X, T, N=401):
    return sum(8 * hh6 / (n * n * math.pi**2) * math.sin(n * math.pi / 2) * math.sin(n * math.pi * X / LL6) * math.cos(n * math.pi * vv6 * T / LL6) for n in range(1, N, 2))
def tri_num(X):
    return 2 * hh6 * X / LL6 if X < LL6 / 2 else 2 * hh6 * (LL6 - X) / LL6
check("6 例題：t = L/v で u = −u0（数値）", all(close(u_series(X, 1.0), -tri_num(X), 2e-3) for X in (0.1, 0.3, 0.5, 0.7)))
# 図6.1：級数の和 = (F(x − vt) + F(x + vt))/2（F は奇関数・周期 2L に広げた形）
def Fext(sv):
    r = sv - 2 * LL6 * math.floor(sv / (2 * LL6))
    return tri_num(r) if r <= LL6 else -tri_num(2 * LL6 - r)
check("6 図6.1：級数の和 = (F(x − vt) + F(x + vt))/2（t = L/(4v)、L/(2v)）", all(close(u_series(X, T), (Fext(X - T) + Fext(X + T)) / 2, 2e-3) for X in (0.1, 0.3, 0.5, 0.8) for T in (0.25, 0.5)))
# 変数分離：X q'' = v² X'' q
Xf = sp.Function("X"); qf = sp.Function("q")
check("6 ステップ1：u = X q を入れると X q'' = v² X'' q", sp.simplify(sp.diff(Xf(x) * qf(t), t, 2) - Xf(x) * sp.diff(qf(t), t, 2)) == 0)
# ステップ4・確認問題6.4：たたいた弦
Wd, dd = sp.symbols("W d", positive=True)
for nn in (1, 3, 5):
    wn = nn * pi * v / Lp
    Bn = sp.simplify(2 / (Lp * wn) * sp.integrate(Wd * sp.sin(nn * pi * x / Lp), (x, Lp / 2 - dd / 2, Lp / 2 + dd / 2)))
    target = 4 * Wd / (nn * pi * wn) * sp.sin(nn * pi / 2) * sp.sin(nn * pi * dd / (2 * Lp))
    check(f"6.4(1) B_{nn} = (4W/(nπω_n)) sin(nπ/2) sin(nπd/(2L))", sp.simplify(sp.expand_trig(Bn - target)) == 0)
check("6.4(2) 小さい d で B_n ≈ (2Wd/(Lω_n)) sin(nπ/2) = (2Wd/(nπv)) sin(nπ/2)", sp.simplify(sp.limit(4 * Wd / (3 * pi * (3 * pi * v / Lp)) * sp.sin(3 * pi * dd / (2 * Lp)) / dd, dd, 0) - 2 * Wd / (Lp * (3 * pi * v / Lp))) == 0)
# 確認問題
pp = sp.symbols("p", positive=True); Cc = sp.symbols("C")
check("6.1(1) C(e^{pL} − e^{−pL}) = 0 なら C = 0", sp.solve(sp.Eq(Cc * (sp.exp(pp * Lp) - sp.exp(-pp * Lp)), 0), Cc) == [0])
u62 = ap * sp.sin(pi * x / Lp) * sp.cos(pi * v * t / Lp) + ap / 2 * sp.sin(3 * pi * x / Lp) * sp.cos(3 * pi * v * t / Lp)
check("6.2(2) t = L/(3v) で (a/2) sin(πx/L) − (a/2) sin(3πx/L)", sp.simplify(u62.subs(t, Lp / (3 * v)) - (ap / 2 * sp.sin(pi * x / Lp) - ap / 2 * sp.sin(3 * pi * x / Lp))) == 0)
check("6.2(3) t = 2L/v ではじめの形", sp.simplify(u62.subs(t, 2 * Lp / v) - u62.subs(t, 0)) == 0)
tri_q = sp.Piecewise((h * x / (Lp / 4), x < Lp / 4), (h * (Lp - x) / (3 * Lp / 4), True))
check("6.3 b_n = (32h/(3π²n²)) sin(nπ/4)（n = 1〜8）", all(sp.simplify(2 / Lp * (sp.integrate(h * x / (Lp / 4) * sp.sin(nn * pi * x / Lp), (x, 0, Lp / 4)) + sp.integrate(h * (Lp - x) / (3 * Lp / 4) * sp.sin(nn * pi * x / Lp), (x, Lp / 4, Lp))) - 32 * h / (3 * pi**2 * nn**2) * sp.sin(nn * pi / 4)) == 0 for nn in range(1, 9)))
check("6.3 b_2/b_1 = √2/4 ≈ 0.35、n = 4, 8 で0", close((math.sin(math.pi / 2) / 4) / math.sin(math.pi / 4), math.sqrt(2) / 4, 1e-12) and abs(math.sin(math.pi)) < 1e-12)

# ── 第7節 ──────────────────────────────────────────
uu7 = sp.Function("u")(x, t)
e7 = R(1, 2) * rho_ * sp.diff(uu7, t)**2 + R(1, 2) * S_ * sp.diff(uu7, x)**2
P7 = -S_ * sp.diff(uu7, x) * sp.diff(uu7, t)
cons = sp.diff(e7, t) + sp.diff(P7, x)
cons_sub = cons.subs(sp.Derivative(uu7, (t, 2)), S_ / rho_ * sp.Derivative(uu7, (x, 2)))
check("7 ステップ4：運動方程式を使うと ∂e/∂t + ∂P/∂x = 0", sp.simplify(cons_sub) == 0)
fF = sp.Function("f")
uT = fF(x - v * t)
eK = R(1, 2) * rho_ * sp.diff(uT, t)**2; eU = R(1, 2) * S_ * sp.diff(uT, x)**2
check("7 ステップ5：進行波で e_K = e_U（ρv² = S）、P = v e", sp.simplify((eK - eU).subs(S_, rho_ * v**2)) == 0 and sp.simplify((-S_ * sp.diff(uT, x) * sp.diff(uT, t) - v * (eK + eU)).subs(S_, rho_ * v**2)) == 0)
uS = ap * sp.cos(kp * x - w * t)
eS = (R(1, 2) * rho_ * sp.diff(uS, t)**2 + R(1, 2) * S_ * sp.diff(uS, x)**2).subs(S_, rho_ * w**2 / kp**2)
check("7 例題：正弦波の e = ρω²a² sin²(kx − ωt)、平均 ρω²a²/2", sp.simplify(eS - rho_ * w**2 * ap**2 * sp.sin(kp * x - w * t)**2) == 0 and sp.simplify(sp.integrate(sp.sin(y)**2, (y, 0, 2 * pi)) / (2 * pi) - R(1, 2)) == 0)
check("7 例題：ρv = √(ρS)、⟨P⟩ ≈ 1.1 W（ギター）", sp.simplify(rho_ * sp.sqrt(S_ / rho_) - sp.sqrt(rho_ * S_)) == 0 and close(0.5 * 1e-3 * 300 * (2 * math.pi * 440)**2 * 1e-6, 1.15, 0.01))
uSt = 2 * ap * sp.sin(kp * x) * sp.cos(w * t)
PSt = -S_ * sp.diff(uSt, x) * sp.diff(uSt, t)
check("7 ステップ6：定在波の P = S a² k ω sin 2kx sin 2ωt、平均0", sp.simplify(PSt - S_ * ap**2 * kp * w * sp.sin(2 * kp * x) * sp.sin(2 * w * t)) == 0)
# ステップ7：モードのエネルギー（2つのモードで確かめる）
q1f, q2f = sp.Function("q1")(t), sp.Function("q2")(t)
k1, k2 = pi / Lp, 2 * pi / Lp
um = q1f * sp.sin(k1 * x) + q2f * sp.sin(k2 * x)
Etot = sp.integrate(R(1, 2) * rho_ * sp.diff(um, t)**2 + R(1, 2) * S_ * sp.diff(um, x)**2, (x, 0, Lp))
Emodes = rho_ * Lp / 4 * (sp.diff(q1f, t)**2 + (S_ / rho_) * k1**2 * q1f**2) + rho_ * Lp / 4 * (sp.diff(q2f, t)**2 + (S_ / rho_) * k2**2 * q2f**2)
check("7 ステップ7：E = Σ (ρL/4)(q'² + ω²q²)（2つのモードで、交差項が消える）", sp.simplify(sp.expand(Etot - Emodes)) == 0)
# 確認問題
w71 = 2 * math.pi * 100
e71 = 0.5 * 1e-3 * w71**2 * (2e-3)**2
check("7.1 ⟨e⟩ ≈ 7.9×10⁻⁴ J/m、⟨P⟩ ≈ 0.16 W、2倍には振幅 √2 倍 ≈ 2.8 mm", close(e71, 7.9e-4, 0.05e-4) and close(200 * e71, 0.158, 0.002) and close(2.0 * math.sqrt(2), 2.83, 0.01))
check("7.2 仕事率の比 2、速さの比 1/2", close(math.sqrt(4), 2, 1e-12) and close(1 / math.sqrt(4), 0.5, 1e-12))
hq, Sq, Lq = 1.0, 1.0, 1.0
check("7.3(1) E = 2Sh²/L", sp.simplify(sp.integrate(R(1, 2) * S_ * (2 * h / Lp)**2, (x, 0, Lp)) - 2 * S_ * h**2 / Lp) == 0)
En_sum = sum(16 * Sq * hq**2 / (math.pi**2 * Lq) / n**2 for n in range(1, 200001, 2))
check("7.3(2) Σ E_n = (16Sh²/(π²L))·π²/8 = 2Sh²/L（数値）", close(En_sum, 2 * Sq * hq**2 / Lq, 1e-5))
kpos = sp.symbols("k_pos", positive=True)
uStp = 2 * ap * sp.sin(kpos * x) * sp.cos(w * t)
Eseg = sp.integrate(R(1, 2) * rho_ * sp.diff(uStp, t)**2 + R(1, 2) * S_ * sp.diff(uStp, x)**2, (x, 0, pi / kpos))
check("7.4(1) 節のあいだのエネルギー = πa²ρω²/k（S k² = ρω²）で一定", sp.simplify(Eseg.subs(S_, rho_ * w**2 / kpos**2) - pi * ap**2 * rho_ * w**2 / kpos) == 0)

# ── 第8節 ──────────────────────────────────────────
A8, B8, C8 = sp.symbols("A B C")
k1_, k2_ = sp.symbols("k_1 k_2", positive=True)
sol8 = sp.solve([sp.Eq(A8 + B8, C8), sp.Eq(I_ * k1_ * (A8 - B8), I_ * k2_ * C8)], [B8, C8], dict=True)[0]
check("8 ステップ2：B/A = (k1 − k2)/(k1 + k2)、C/A = 2k1/(k1 + k2)", sp.simplify(sol8[B8] / A8 - (k1_ - k2_) / (k1_ + k2_)) == 0 and sp.simplify(sol8[C8] / A8 - 2 * k1_ / (k1_ + k2_)) == 0)
r1, r2 = sp.symbols("rho_1 rho_2", positive=True)
check("8 ステップ3：k = (ω/S)√(ρS) なので k1/k2 = Z1/Z2", sp.simplify((w * sp.sqrt(r1 / S_)) / (w * sp.sqrt(r2 / S_)) - sp.sqrt(r1 * S_) / sp.sqrt(r2 * S_)) == 0)
check("8 定義：Z = √(ρS) = ρv = S/v", sp.simplify(sp.sqrt(rho_ * S_) - rho_ * sp.sqrt(S_ / rho_)) == 0 and sp.simplify(sp.sqrt(rho_ * S_) - S_ / sp.sqrt(S_ / rho_)) == 0)
Z1, Z2 = sp.symbols("Z_1 Z_2", positive=True)
Rr = ((Z1 - Z2) / (Z1 + Z2))**2; Tt = Z2 * (2 * Z1 / (Z1 + Z2))**2 / Z1
check("8 ステップ4：R + T = 1、T = 4Z1Z2/(Z1 + Z2)²", sp.simplify(Rr + Tt - 1) == 0 and sp.simplify(Tt - 4 * Z1 * Z2 / (Z1 + Z2)**2) == 0)
check("8 例題：Z2 = 2Z1 で −1/3、2/3、R = 1/9、T = 8/9", sp.simplify(((Z1 - Z2) / (Z1 + Z2)).subs(Z2, 2 * Z1) + R(1, 3)) == 0 and sp.simplify((2 * Z1 / (Z1 + Z2)).subs(Z2, 2 * Z1) - R(2, 3)) == 0 and sp.simplify(Rr.subs(Z2, 2 * Z1) - R(1, 9)) == 0 and sp.simplify(Tt.subs(Z2, 2 * Z1) - R(8, 9)) == 0)
check("8 ステップ5：Z2 → ∞ で B/A → −1、Z2 → 0 で B/A → 1", sp.limit((Z1 - Z2) / (Z1 + Z2), Z2, sp.oo) == -1 and sp.limit((Z1 - Z2) / (Z1 + Z2), Z2, 0) == 1)
uim = fF(x - v * t) - fF(-x - v * t)
check("8 ステップ5：f(x − vt) − f(−x − vt) は解で、x = 0 で0", sp.simplify(sp.diff(uim, t, 2) - v**2 * sp.diff(uim, x, 2)) == 0 and sp.simplify(uim.subs(x, 0)) == 0)
# 確認問題
v1_81, v2_81 = math.sqrt(40 / 1e-3), math.sqrt(40 / 9e-3)
Z1_81, Z2_81 = math.sqrt(1e-3 * 40), math.sqrt(9e-3 * 40)
check("8.1 v = 200、67 m/s、Z = 0.20、0.60 kg/s、B/A = −1/2、C/A = 1/2、R = 1/4、T = 3/4", close(v1_81, 200, 1e-9) and close(v2_81, 66.7, 0.05) and close(Z1_81, 0.20, 1e-9) and close(Z2_81, 0.60, 1e-9) and close((Z1_81 - Z2_81) / (Z1_81 + Z2_81), -0.5, 1e-9) and close(4 * Z1_81 * Z2_81 / (Z1_81 + Z2_81)**2, 0.75, 1e-9))
check("8.2 Z2/Z1 = 1/3、v2/v1 = 3、B/A = 1/2、C/A = 3/2、R = 1/4、T = 3/4", sp.simplify(((1 - R(1, 3)) / (1 + R(1, 3))) - R(1, 2)) == 0 and sp.simplify(2 / (1 + R(1, 3)) - R(3, 2)) == 0 and sp.simplify(4 * R(1, 3) / (1 + R(1, 3))**2 - R(3, 4)) == 0)
Zs = sp.symbols("Z_s", positive=True)
check("8.3 ⟨Z V²⟩ = Z a²ω²/2（V = aω sin ωt）", sp.simplify(sp.integrate(Zs * (ap * w * sp.sin(w * t))**2, (t, 0, 2 * pi / w)) / (2 * pi / w) - Zs * ap**2 * w**2 / 2) == 0)
ufree = fF(x - v * t) + fF(-x - v * t)
check("8.4 f(x − vt) + f(−x − vt) は x = 0 で傾き0", sp.simplify(sp.diff(ufree, x).subs(x, 0)) == 0)

# ── 第9節 ──────────────────────────────────────────
kk9 = sp.symbols("k", positive=True)
Om, a9, wc, gq = sp.symbols("Omega a_9 omega_c g", positive=True)
wl = 2 * Om * sp.sin(kk9 * a9 / 2)
check("9 例題：おもりの列の v_g = aΩ cos(ka/2)", sp.simplify(sp.diff(wl, kk9) - a9 * Om * sp.cos(kk9 * a9 / 2)) == 0)
check("9 例題：ka = π/2 で v_p = 2√2aΩ/π ≈ 0.90aΩ、v_g = aΩ/√2 ≈ 0.71aΩ", close(2 * math.sqrt(2) / math.pi, 0.900, 0.001) and close(1 / math.sqrt(2), 0.707, 0.001) and sp.simplify((wl / kk9).subs(kk9, pi / (2 * a9)) - 2 * sp.sqrt(2) * a9 * Om / pi) == 0)
wf = sp.sqrt(v**2 * kk9**2 + wc**2)
uf9 = sp.exp(I_ * (kk9 * x - w * t))
check("9 ステップ1：u_tt = v²u_xx − ω_c²u に e^{i(kx−ωt)} で ω² = v²k² + ω_c²", sp.simplify(((sp.diff(uf9, t, 2) - v**2 * sp.diff(uf9, x, 2) + wc**2 * uf9) / uf9).subs(w, wf)) == 0)
vg9 = sp.diff(wf, kk9)
check("9 式を読む：ばねの床の v_g = v²k/ω、v_p v_g = v²、v_g < v < v_p", sp.simplify(vg9 - v**2 * kk9 / wf) == 0 and sp.simplify(vg9 * wf / kk9 - v**2) == 0 and sp.simplify(wf / kk9 - v) .subs({v: 1, wc: 1, kk9: 2}) > 0)
k1s, k2s, w1s, w2s = sp.symbols("k_1 k_2 omega_1 omega_2", real=True)
lhs9 = sp.cos(k1s * x - w1s * t) + sp.cos(k2s * x - w2s * t)
rhs9 = 2 * sp.cos((k1s - k2s) / 2 * x - (w1s - w2s) / 2 * t) * sp.cos((k1s + k2s) / 2 * x - (w1s + w2s) / 2 * t)
check("9 ステップ2：うなりの式（和 = 2cos(Δk x/2 − Δω t/2) cos(k̄x − ω̄t)）", sp.simplify(sp.expand_trig(lhs9 - rhs9)) == 0)
check("9 手が止まり：ω = ck² なら v_g = 2v_p", sp.simplify(sp.diff(sp.Symbol("c") * kk9**2, kk9) - 2 * (sp.Symbol("c") * kk9**2 / kk9)) == 0)
# ステップ4：波束の包絡線が v_g で進む（ガウスの A(k)、数値）
k0n, dkn, w0n, vgn = 20.0, 1.0, 50.0, 2.0
def packet(X, T):
    ks = np.linspace(k0n - 6 * dkn, k0n + 6 * dkn, 3001)
    A = np.exp(-(ks - k0n)**2 / (2 * dkn**2))
    ph = ks * X - (w0n + vgn * (ks - k0n)) * T
    return np.trapezoid(A * np.exp(1j * ph), ks) / (2 * np.pi)
env0 = abs(packet(0.0, 0.0)); env1 = abs(packet(vgn * 3.0, 3.0))
check("9 ステップ4：1次の分散関係では、包絡線は v_g で形を変えずに進む（数値）", close(env0, env1, 1e-9))
# 確認問題
check("9.1 v_g = v_p/2、λ = 10 m で v_p ≈ 3.9、v_g ≈ 2.0 m/s", sp.simplify(sp.diff(sp.sqrt(gq * kk9), kk9) - sp.sqrt(gq * kk9) / kk9 / 2) == 0 and close(math.sqrt(9.8 / (2 * math.pi / 10)), 3.95, 0.01) and close(math.sqrt(9.8 / (2 * math.pi / 10)) / 2, 1.97, 0.01))
check("9.3 ka = π/3 で v_p = 3aΩ/π ≈ 0.95aΩ、v_g = (√3/2)aΩ ≈ 0.87aΩ", sp.simplify((wl / kk9).subs(kk9, pi / (3 * a9)) - 3 * a9 * Om / pi) == 0 and sp.simplify(sp.diff(wl, kk9).subs(kk9, pi / (3 * a9)) - sp.sqrt(3) / 2 * a9 * Om) == 0)
# 9.4：⟨P⟩/⟨e⟩ = v²k/ω
th9 = sp.symbols("th", real=True)
eavg = sp.integrate(R(1, 2) * rho_ * (ap * w * sp.sin(th9))**2 + R(1, 2) * S_ * (ap * kk9 * sp.sin(th9))**2 + R(1, 2) * rho_ * wc**2 * (ap * sp.cos(th9))**2, (th9, 0, 2 * pi)) / (2 * pi)
Pavg = sp.integrate(S_ * ap**2 * kk9 * w * sp.sin(th9)**2, (th9, 0, 2 * pi)) / (2 * pi)
sub9 = {S_: rho_ * v**2, w: sp.sqrt(v**2 * kk9**2 + wc**2)}
check("9.4 ⟨P⟩/⟨e⟩ = v²k/ω（= 群速度）", sp.simplify((Pavg / eavg).subs(sub9) - (v**2 * kk9 / w).subs(sub9)) == 0)

# ── 第10節 ──────────────────────────────────────────
X_, Y_, Z_ = sp.symbols("X Y Z", real=True)
kx_, ky_, kz_ = sp.symbols("k_x k_y k_z", real=True)
upw = sp.cos(kx_ * X_ + ky_ * Y_ + kz_ * Z_ - w * t)
lap = lambda f: sp.diff(f, X_, 2) + sp.diff(f, Y_, 2) + sp.diff(f, Z_, 2)
check("10 ステップ2：平面波は ω² = v²|k|² のとき3次元の波動方程式を満たす", sp.simplify((sp.diff(upw, t, 2) - v**2 * lap(upw)).subs(w, v * sp.sqrt(kx_**2 + ky_**2 + kz_**2))) == 0)
check("10 例題：|k| = 5、λ ≈ 1.26 m、ω = 1700、f ≈ 271 Hz、53°、2π/k_x ≈ 2.1 m", close(2 * math.pi / 5, 1.257, 0.001) and close(340 * 5, 1700, 1e-9) and close(1700 / (2 * math.pi), 270.6, 0.1) and close(math.degrees(math.atan2(4, 3)), 53.1, 0.1) and close(2 * math.pi / 3, 2.09, 0.005))
rr = sp.sqrt(X_**2 + Y_**2 + Z_**2)
check("10 ステップ3：∂r/∂x = x/r", sp.simplify(sp.diff(rr, X_) - X_ / rr) == 0)
fr = sp.Function("f")
usph = fr(rr - v * t) / rr
check("10 ステップ3：f(r − vt)/r は（r > 0 で）3次元の波動方程式を満たす", sp.simplify(sp.diff(usph, t, 2) - v**2 * lap(usph)) == 0)
rs = sp.symbols("r", positive=True)
gr = sp.Function("g")(rs)
check("10 ステップ3：∂²u/∂r² + (2/r)∂u/∂r = (1/r)∂²(ru)/∂r²", sp.simplify(sp.diff(gr, rs, 2) + 2 / rs * sp.diff(gr, rs) - sp.diff(rs * gr, rs, 2) / rs) == 0)
# 確認問題
check("10.1 |k| = 3.0、λ ≈ 2.1 m、ω = 9.0 rad/s", close(math.sqrt(4 + 4 + 1), 3.0, 1e-12) and close(2 * math.pi / 3, 2.09, 0.005) and close(3.0 * 3.0, 9.0, 1e-12))
check("10.3 10 m で 4.0×10⁻⁵ W/m²、仕事率 ≈ 5.0×10⁻² W", close((2 / 10)**2 * 1e-3, 4e-5, 1e-12) and close(4 * math.pi * 4 * 1e-3, 0.0503, 0.0001))
u104 = sp.sin(kp * rs - w * t) / rs
check("10.4 sin(kr − ωt)/r は ω = vk で解", sp.simplify((sp.diff(rs * u104, t, 2) - v**2 * sp.diff(rs * u104, rs, 2)).subs(w, v * kp)) == 0)

# ── 第11節 ──────────────────────────────────────────
a1_, a2_, p1_, p2_ = sp.symbols("a_1 a_2 phi_1 phi_2", real=True)
A1c = a1_ * sp.exp(I_ * p1_); A2c = a2_ * sp.exp(I_ * p2_)
Iexpr = sp.expand_complex((A1c + A2c) * sp.conjugate(A1c + A2c)) / 2
check("11 ステップ1：|A1 + A2|²/2 = I1 + I2 + 2√(I1I2) cos Δφ", sp.simplify(sp.trigsimp(Iexpr - (a1_**2 / 2 + a2_**2 / 2 + a1_ * a2_ * sp.cos(p1_ - p2_)))) == 0)
# 時間平均の公式で確かめる
Ttot = 2 * pi / w
uu11 = sp.re(sp.expand_complex(A1c * sp.exp(-I_ * w * t))) + sp.re(sp.expand_complex(A2c * sp.exp(-I_ * w * t)))
avg = sp.integrate(sp.expand(uu11**2), (t, 0, Ttot)) / Ttot
check("11 ステップ1：⟨u²⟩ を直接平均しても同じ", sp.simplify(sp.trigsimp(avg - (a1_**2 / 2 + a2_**2 / 2 + a1_ * a2_ * sp.cos(p1_ - p2_)))) == 0)
I0 = sp.symbols("I_0", positive=True); dph = sp.symbols("dphi", real=True)
check("11 式を読む：2I0(1 + cos Δφ) = 4I0 cos²(Δφ/2)、Δφ の平均 2I0", sp.simplify(2 * I0 * (1 + sp.cos(dph)) - 4 * I0 * sp.cos(dph / 2)**2) == 0 and sp.simplify(sp.integrate(2 * I0 * (1 + sp.cos(dph)), (dph, 0, 2 * pi)) / (2 * pi) - 2 * I0) == 0)
# ステップ3：遠くで r2 − r1 ≈ d sin θ（数値）
dd3, th3, Rf = 1.0, 0.4, 1000.0
P3 = (Rf * math.cos(th3), Rf * math.sin(th3))
r1n = math.hypot(P3[0], P3[1] - dd3 / 2); r2n = math.hypot(P3[0], P3[1] + dd3 / 2)
check("11 ステップ3：遠くで r2 − r1 ≈ d sin θ（数値）", close(r2n - r1n, dd3 * math.sin(th3), 1e-3))
check("11 図11.2：d = 2.5λ で強め合う sin θ = 0、±0.4、±0.8", all(abs(math.cos(math.pi * 2.5 * q))**2 > 0.999999 for q in (0, 0.4, 0.8, -0.4, -0.8)))
check("11 例題：λ = 0.50 m、強め合う 0°、30°、90°、弱め合う ≈ 14°、49°", close(340 / 680, 0.5, 1e-12) and close(math.degrees(math.asin(0.5)), 30, 1e-9) and close(math.degrees(math.asin(0.25)), 14.5, 0.05) and close(math.degrees(math.asin(0.75)), 48.6, 0.05))
al = sp.symbols("alpha", positive=True)
k1v = sp.Matrix([kp, 0, 0]); k2v = sp.Matrix([kp * sp.cos(al), kp * sp.sin(al), 0])
check("11 ステップ4：|k1 − k2| = 2k sin(α/2)", sp.simplify(sp.sqrt(sp.expand((k1v - k2v).dot(k1v - k2v))) - 2 * sp.Abs(kp) * sp.sin(al / 2)).subs(kp, 1).subs(al, 1.0) == 0 or close(float(sp.sqrt(((k1v - k2v).dot(k1v - k2v))).subs({kp: 1.3, al: 1.1})), 2 * 1.3 * math.sin(0.55), 1e-12))
# 確認問題
check("11.1 強め合う向き7つ、最初の弱め合いは 7.2°", len([m for m in range(-10, 11) if abs(m * 0.5 / 2.0) < 1]) == 7 and close(math.degrees(math.asin(0.125)), 7.18, 0.01))
check("11.2 最大 9I0、最小 I0、平均 5I0", (1 + 2)**2 == 9 and (2 - 1)**2 == 1 and sp.simplify(sp.integrate(5 * I0 + 4 * I0 * sp.cos(dph), (dph, 0, 2 * pi)) / (2 * pi) - 5 * I0) == 0)
check("11.3 間隔 0.68/√2 ≈ 0.48 m", close(0.68 / (2 * math.sin(math.pi / 4)), 0.481, 0.001))
check("11.4 位相 π ずれると θ = 0 で弱め合う（cos²(π/2) = 0）、うなり 1 Hz", abs(math.cos(math.pi / 2)) < 1e-12 and 441 - 440 == 1)

# ── 入口テスト ─────────────────────────────────────
ue = sp.sin(2 * x - 3 * t)
check("入口1 ∂u/∂x = 2cos(2x − 3t)、∂²u/∂x² = −4 sin、∂²u/∂t² = −9 sin", sp.simplify(sp.diff(ue, x) - 2 * sp.cos(2 * x - 3 * t)) == 0 and sp.simplify(sp.diff(ue, x, 2) + 4 * ue) == 0 and sp.simplify(sp.diff(ue, t, 2) + 9 * ue) == 0)
check("入口2 cos(x + h) ≈ cos x − h sin x − (h²/2) cos x、tan 0.1 − sin 0.1 ≈ 5.0×10⁻⁴", sp.simplify(sp.series(sp.cos(x + y), y, 0, 3).removeO() - (sp.cos(x) - y * sp.sin(x) - y**2 / 2 * sp.cos(x))) == 0 and close(math.tan(0.1) - math.sin(0.1), 5.0e-4, 0.05e-4))
check("入口3 2 + 2i = 2√2 e^{iπ/4}、⟨cos²⟩ = 1/2", close(abs(2 + 2j), 2 * math.sqrt(2), 1e-12) and close(math.atan2(2, 2), math.pi / 4, 1e-12) and sp.integrate(sp.cos(y)**2, (y, 0, 2 * pi)) / (2 * pi) == R(1, 2))
Kq = sp.Matrix([[2, -1], [-1, 2]])
check("入口4 固有値 1, 3（角振動数 √(k/m)、√(3k/m)）、形 (1,1)、(1,−1)", Kq * sp.Matrix([1, 1]) == sp.Matrix([1, 1]) and Kq * sp.Matrix([1, -1]) == 3 * sp.Matrix([1, -1]))
check("入口5 θ = π/3 で √(k/m)、θ = π で 2√(k/m)", close(2 * math.sin(math.pi / 6), 1, 1e-12) and close(2 * math.sin(math.pi / 2), 2, 1e-12))
check("入口6(1) sin³α = (3 sin α − sin 3α)/4", sp.simplify(sp.expand_trig(sp.sin(y)**3 - (3 * sp.sin(y) - sp.sin(3 * y)) / 4)) == 0)
check("入口6(2) a を4倍：x の幅 1/2 倍、k の幅 2 倍", close(1 / math.sqrt(2 * 4), 0.5 / math.sqrt(2), 1e-12) and close(math.sqrt(2 * 4), 2 * math.sqrt(2), 1e-12))
# ── 到達テスト ─────────────────────────────────────
qq = sp.symbols("q", positive=True)
d2c = sp.simplify(sp.expand_trig((sp.cos(qq * (x + a)) - 2 * sp.cos(qq * x) + sp.cos(qq * (x - a))) / a**2))
check("到達1(1) cos qx の2階差分 = −(4/a²) sin²(qa/2) cos qx", sp.simplify(d2c + 4 / a**2 * sp.sin(qq * a / 2)**2 * sp.cos(qq * x)) == 0)
check("到達1(1) 比 ≈ 1 − (πa/λ)²/3 = 1 − (2πa/λ)²/12", sp.simplify(sp.series((sp.sin(y) / y)**2, y, 0, 4).removeO() - (1 - y**2 / 3)) == 0)
m_t1, a_t1, k_t1 = 0.020, 0.040, 200.0
Om_t1 = math.sqrt(k_t1 / m_t1); v_t1 = a_t1 * Om_t1
check("到達1(3) ρ = 0.50、v = 4.0 m/s、λ = 0.40 m で列 61.8、連続 62.8 rad/s", close(m_t1 / a_t1, 0.5, 1e-12) and close(v_t1, 4.0, 1e-12) and close(2 * Om_t1 * math.sin(math.pi * a_t1 / 0.4), 61.8, 0.05) and close(2 * math.pi * v_t1 / 0.4, 62.8, 0.05) and close(1 - 2 * Om_t1 * math.sin(math.pi * a_t1 / 0.4) / (2 * math.pi * v_t1 / 0.4), 0.016, 0.0005))
check("到達2(2)(3) v ≈ 3.2×10² m/s、⟨P⟩ ≈ 0.45 W", close(math.sqrt(600 / 6e-3), 316.2, 0.1) and close(0.5 * math.sqrt(6e-3 * 600) * (2 * math.pi * 220)**2 * (0.5e-3)**2, 0.453, 0.003))
def u_t3(X, T, W=1.0, b=1.0, vv=1.0):
    lo, hi = X - vv * T, X + vv * T
    return W * max(0.0, min(hi, b) - max(lo, -b)) / (2 * vv)
check("到達3(2) x = 3b で t = 2b/v に0、t = 4b/v に Wb/v", close(u_t3(3, 2), 0, 1e-12) and close(u_t3(3, 4), 1.0, 1e-12) and close(u_t3(3, 2.01), 0.005, 1e-9))
check("到達4 v = 400 m/s、250, 500, 750 Hz、自由端で 125 Hz、比 sin(π/8)/(π/8) ≈ 0.97", close(math.sqrt(160 / 1e-3), 400, 1e-9) and [n * 400 / (2 * 0.8) for n in (1, 2, 3)] == [250, 500, 750] and close(400 / (4 * 0.8), 125, 1e-9) and close(math.sin(math.pi / 8) / (math.pi / 8), 0.974, 0.001))
check("到達4(2) a sin 3kx cos ωt = (a/2)[sin(kx − ωt) + sin(kx + ωt)]", sp.simplify(sp.expand_trig(ap * sp.sin(kp * x) * sp.cos(w * t) - ap / 2 * (sp.sin(kp * x - w * t) + sp.sin(kp * x + w * t)))) == 0)
u_t5 = 3 * h / 4 * sp.sin(pi * x / Lp) * sp.cos(pi * v * t / Lp) - h / 4 * sp.sin(3 * pi * x / Lp) * sp.cos(3 * pi * v * t / Lp)
check("到達5(2) t = 0 で h sin³(πx/L)、波動方程式の解", sp.simplify(sp.expand_trig(u_t5.subs(t, 0) - h * sp.sin(pi * x / Lp)**3)) == 0 and sp.simplify(sp.diff(u_t5, t, 2) - v**2 * sp.diff(u_t5, x, 2)) == 0)
check("到達5(3) t = L/(3v) で (3h/8) sin(πx/L) + (h/4) sin(3πx/L)", sp.simplify(u_t5.subs(t, Lp / (3 * v)) - (3 * h / 8 * sp.sin(pi * x / Lp) + h / 4 * sp.sin(3 * pi * x / Lp))) == 0)
check("到達5(4) E1 = E3（ω3² A3² = 9ω1² h²/16 = ω1² A1²）", sp.simplify((3 * pi * v / Lp)**2 * (h / 4)**2 - (pi * v / Lp)**2 * (3 * h / 4)**2) == 0)
check("到達6 Z2 = Z1/2：B/A = 1/3、C/A = 4/3、R = 1/9、T = 8/9、v2 = 2v1", sp.simplify(((Z1 - Z2) / (Z1 + Z2)).subs(Z2, Z1 / 2) - R(1, 3)) == 0 and sp.simplify((2 * Z1 / (Z1 + Z2)).subs(Z2, Z1 / 2) - R(4, 3)) == 0 and sp.simplify(Tt.subs(Z2, Z1 / 2) - R(8, 9)) == 0 and close(math.sqrt(4), 2, 1e-12))
w_t7 = lambda kk: math.sqrt(400 * kk * kk + 900)
check("到達7 ω = 50、v_p = 25、v_g = 16、(ω(2.1) − ω(2.0))/0.1 ≈ 16、ω = 20 では k² < 0", close(w_t7(2.0), 50, 1e-12) and close(w_t7(2.0) / 2.0, 25, 1e-12) and close(400 * 2.0 / 50, 16, 1e-12) and close((w_t7(2.1) - w_t7(2.0)) / 0.1, 16.1, 0.05) and (400 - 900) / 400 < 0)
check("到達8(1) |k| = 10、λ ≈ 0.63、ω = 3400、f ≈ 541 Hz", close(math.hypot(6, 8), 10, 1e-12) and close(2 * math.pi / 10, 0.628, 0.001) and close(3400 / (2 * math.pi), 541.1, 0.1))
check("到達8(3) 強め合う 0、19.5、41.8°、弱め合う 9.6、30、56.4°", all(close(math.degrees(math.asin(m / 3)), tgt, 0.05) for m, tgt in ((0, 0), (1, 19.47), (2, 41.81))) and all(close(math.degrees(math.asin((m + 0.5) / 3)), tgt, 0.05) for m, tgt in ((0, 9.59), (1, 30.0), (2, 56.44))))

# ── 審査のあとに足した検算（審査役の申し送り） ──────────────────
X_ = sp.symbols("X", real=True)
lam_ = sp.symbols("lambda_", positive=True)
# 第1節：誤差の割合 (2πa/λ)²/12、Ω ∝ 1/a で v = aΩ は一定
qq = sp.symbols("q", positive=True)
ratio = sp.series((sp.sin(qq / 2) / (qq / 2))**2, qq, 0, 4).removeO()
check("1 案1-1：正弦関数の2階差分と2階微分の比 1 − (ka)²/12（ka = 2πa/λ）", sp.simplify(ratio - (1 - qq**2 / 12)) == 0)
rho0, K0 = sp.symbols("rho_0 K_0", positive=True)
mm_, kk_ = rho0 * a, K0 / a
check("1 案1-2：m ∝ a、k ∝ 1/a で Ω ∝ 1/a、v = aΩ = √(K/ρ) は a によらない", sp.simplify(a * sp.sqrt(kk_ / mm_) - sp.sqrt(K0 / rho0)) == 0)
# 第2節：2.1(3) の傾き、S = T0/cos α、u = u_s + w
al = 0.0020 / 0.25
check("2 2.1(3)：傾き 0.0080、α²/2 = 3.2×10⁻⁵", close(al, 0.0080, 1e-12) and close(al**2 / 2, 3.2e-5, 1e-9))
alpha_ = sp.symbols("alpha", positive=True)
check("2 手が止まり：S cos α = T0 なら S = T0(1 + α²/2 + …)", sp.simplify(sp.series(1 / sp.cos(alpha_), alpha_, 0, 4).removeO() - (1 + alpha_**2 / 2)) == 0)
ws = sp.Function("w")(x, t); us = sp.Function("u_s")(x)
gg, SS, rr = sp.symbols("g S rho", positive=True)
eq_full = rr * sp.diff(us + ws, t, 2) - SS * sp.diff(us + ws, x, 2) + rr * gg
check("2 案2-3：S u_s'' = ρg なら ρu_tt = S u_xx − ρg は ρw_tt = S w_xx になる", sp.simplify(eq_full.subs(sp.Derivative(us, (x, 2)), rr * gg / SS) - (rr * sp.diff(ws, t, 2) - SS * sp.diff(ws, x, 2))) == 0)
# 第5節：5.4（与えた sin の値）、f1 = v/(4L) の奇数倍
check("5 5.4：与えた値で比 0.98、0.76", close(10 * 0.309 / pi.evalf(), 0.98, 0.005) and close(10 * 0.951 / (4 * pi.evalf()), 0.76, 0.005))
check("5 自由端の弦：f_n = (2n − 1) v/(4L) は f1 = v/(4L) の奇数倍", all(sp.simplify((2 * nn - 1) * v / (4 * L) / (v / (4 * L)) - (2 * nn - 1)) == 0 for nn in range(1, 5)))
# 第6節：たたいた弦（幅 d の速度）の係数、つまむ点 x0 の係数、飛ぶ点で平均
d_, x0_, W_ = sp.symbols("d x_0 W", positive=True)
Bn_struck = 2 / L * sp.integrate(W_ * sp.sin(n * pi * x / L), (x, x0_ - d_ / 2, x0_ + d_ / 2)) / (n * pi * v / L)
target = 4 * W_ * L / (n**2 * pi**2 * v) * sp.sin(n * pi * x0_ / L) * sp.sin(n * pi * d_ / (2 * L))
check("6 案6-1：たたいた弦の B_n = 4WL sin(nπx0/L) sin(nπd/2L)/(n²π²v)", sp.simplify(sp.expand_trig(Bn_struck - target)) == 0)
small = sp.limit(target.subs(n, sp.Symbol("N")) * sp.Symbol("N") / d_, d_, 0)
check("6 案6-1：n ≪ L/d では n B_n が一定（B_n ∝ 1/n）、n ≫ L/d では n²B_n が有界（1/n²）", sp.simplify(small - 2 * W_ * sp.sin(sp.Symbol("N") * pi * x0_ / L) / (pi * v)) == 0)
hh = sp.symbols("h", positive=True)
pl = sp.Piecewise((hh * x / x0_, x <= x0_), (hh * (L - x) / (L - x0_), True))
bn_pl = 2 / L * (sp.integrate(hh * x / x0_ * sp.sin(n * pi * x / L), (x, 0, x0_)) + sp.integrate(hh * (L - x) / (L - x0_) * sp.sin(n * pi * x / L), (x, x0_, L)))
check("6 案6-5：つまむ点 x0 の三角の形の係数は sin(nπx0/L) に比例", sp.simplify(bn_pl - 2 * hh * L**2 * sp.sin(n * pi * x0_ / L) / (n**2 * pi**2 * x0_ * (L - x0_))) == 0)
xs = np.linspace(0, 1, 2001)
partial = sum(2 * (np.cos(nn * np.pi * 0.5) - np.cos(nn * np.pi * 0.7)) / (nn * np.pi) * np.sin(nn * np.pi * 0.7) for nn in range(1, 20001))
check("6 案6-2：値が飛ぶ形（0.5 < x < 0.7 で1）の級数は、飛ぶ点 x = 0.7 で 1/2", close(partial, 0.5, 0.002))
# 第7節：P = Sv(f'² − g'²)、張力の増えは傾きの2乗
fF2, gG2 = sp.Function("f"), sp.Function("g")
uu = fF2(x - v * t) + gG2(x + v * t)
P_ = -SS * sp.diff(uu, x) * sp.diff(uu, t)
check("7 案8-1：u = f(x − vt) + g(x + vt) なら P = Sv(f'² − g'²)", sp.simplify(sp.expand(P_ - SS * v * (sp.diff(fF2(x - v * t), x)**2 - sp.diff(gG2(x + v * t), x)**2))) == 0)
sl = sp.symbols("s", positive=True)
check("7 案7-1：伸びは傾き s の2乗（(1/2)s²Δx）、仕事の違いは s の4乗", sp.simplify(sp.series(sp.sqrt(1 + sl**2) - 1, sl, 0, 5).removeO() - (sl**2 / 2 - sl**4 / 8)) == 0)
# 第8節：1 < C/A < 2（Z2 < Z1）
check("8 よくある誤解：Z2 < Z1 なら 1 < C/A = 2Z1/(Z1 + Z2) < 2", all(1 < 2 * 1.0 / (1.0 + z) < 2 for z in (0.01, 0.3, 0.9)))
# 第9節：おもりの列のエネルギーの速さ = 群速度、曲げの棒で v_g = 2v_p
OmegaS, kk = sp.symbols("Omega k", positive=True)
wchain = 2 * OmegaS * sp.sin(kk * a / 2)
check("9 案9-2：おもりの列の群速度 dω/dk = aΩ cos(ka/2)", sp.simplify(sp.diff(wchain, kk) - a * OmegaS * sp.cos(kk * a / 2)) == 0)
cc = sp.symbols("c", positive=True)
check("9 案9-1：ω = ck² なら v_g = 2 v_p", sp.simplify(sp.diff(cc * kk**2, kk) / (cc * kk**2 / kk) - 2) == 0)
check("9 案9-3：Δω/Δk = 6(√2 − 1)aΩ/π ≈ 0.79aΩ", close(6 * (math.sqrt(2) - 1) / math.pi, 0.79, 0.005))
# テスト（前後の審査の案）
check("到達2(2)：ピアノ線のたるみ ρgL²/(8S) ≈ 1.2×10⁻⁵ m", close(6.0e-3 * 9.8 * 1.0**2 / (8 * 600), 1.2e-5, 0.05e-5))
wc_ = sp.symbols("omega_c", nonnegative=True)
om_ = sp.sqrt(v**2 * kk**2 + wc_**2)
check("到達7(1)：ω_c = 0 で v_p = v_g = v（20 m/s）", sp.simplify((om_ / kk).subs(wc_, 0) - v) == 0 and sp.simplify(sp.diff(om_, kk).subs(wc_, 0) - v) == 0)
check("到達4(4)：比 sin(π/8)/(π/8) ≈ 0.97", close(math.sin(math.pi / 8) / (math.pi / 8), 0.97, 0.005))
check("入口6(1)：(3/4) sin(πx/L) − (1/4) sin(3πx/L) = sin³(πx/L)", sp.simplify(sp.expand_trig(R(3, 4) * sp.sin(x) - R(1, 4) * sp.sin(3 * x) - sp.sin(x)**3)) == 0)

print("すべて OK" if ok_all else "NG があります")
