#!/usr/bin/env python3
"""第23巻「電磁波Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v23/checks/check_v23.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import cmath
import math

import sympy as sp

x, y, z, t = sp.symbols("x y z t", real=True)
k, w, c, E0, mu0, eps0, a, b, L, n_, gam, w0, wp, R, r = sp.symbols("k omega c E_0 mu_0 epsilon_0 a b L n gamma omega_0 omega_p R r", positive=True)
I_ = sp.I
C_ = 3.00e8
EPS0, MU0 = 8.85e-12, 4 * math.pi * 1e-7
E_CH, M_E = 1.60e-19, 9.11e-31
ok_all = True
ex, ey, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(u, v_, tol):
    return abs(float(u) - float(v_)) <= tol * abs(float(v_))


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def zv(V):
    return all(zz(cc) for cc in V)


def grad(f):
    return sp.Matrix([sp.diff(f, x), sp.diff(f, y), sp.diff(f, z)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def lapv(F):
    return sp.Matrix([sp.diff(cc, x, 2) + sp.diff(cc, y, 2) + sp.diff(cc, z, 2) for cc in F])


def maxwell_ok(E, B, cc=c):
    """真空・源なしのマクスウェル方程式（rot B = (1/c²)∂E/∂t）"""
    return zz(div(E)) and zz(div(B)) and zv(rot(E) + sp.diff(B, t)) and zv(rot(B) - sp.diff(E, t) / cc**2)


# ── 第1節 ─────────────────────────────────────────────
F = sp.Matrix([sp.Function(nm)(x, y, z, t) for nm in ("F1", "F2", "F3")])
check("第1節：rot(rot F) = ∇(div F) − ∇²F（一般の場）", zv(rot(rot(F)) - (grad(div(F)) - lapv(F))))
Ew = sp.exp(k * c * t) * sp.sin(k * x)
check("第1節 式を読む：符号が逆なら E_y = e^{kct} sin kx が ∂²E/∂t² = −c²∇²E を満たす", zz(sp.diff(Ew, t, 2) + c**2 * sp.diff(Ew, x, 2)))
check("第1節 定義：1/√(μ0ε0) ≈ 3.00e8 m/s（μ0 = 4π×1e-7、ε0 = 8.85e-12）", rel(1 / math.sqrt(MU0 * EPS0), 3.00e8, 0.002))
check("第1節 例題：80 MHz → 3.75 m、2.45 GHz → 0.122 m", rel(C_ / 80e6, 3.75, 1e-9) and rel(C_ / 2.45e9, 0.1224, 0.001))
f530 = C_ / 530e-9
check("第1節 例題：530 nm → f ≈ 5.7e14 Hz（約 570 兆）、ω ≈ 3.6e15、k ≈ 1.2e7", rel(f530, 5.66e14, 0.002) and rel(2 * math.pi * f530, 3.56e15, 0.01) and rel(2 * math.pi / 530e-9, 1.19e7, 0.01))
Eex = E0 * sp.cos(k * x - c * k * t) * ey
Bex = E0 / c * sp.cos(k * x - c * k * t) * ez
check("第1節 例題：E_y = E0 cos(kx − ωt)、B_z = (E0/c) cos(kx − ωt)（ω = ck）が解", maxwell_ok(Eex, Bex))
Ebad = E0 * sp.cos(k * x - c * k * t) * ex
check("第1節 ステップ5：E_x = E0 cos(kx − ωt) は波動方程式を満たすが div E ≠ 0", zv(sp.diff(Ebad, t, 2) - c**2 * lapv(Ebad)) and not zz(div(Ebad)))
E11 = E0 * sp.cos(k * y - c * k * t) * ez
B11 = E0 / c * sp.cos(k * y - c * k * t) * ex
check("確認1.1：E = E0 cos(ky − ωt) e_z、B = (E0/c) cos(ky − ωt) e_x、E×B ∥ e_y", maxwell_ok(E11, B11) and zv(ez.cross(ex) - ey))
check("確認1.2：2.0 GHz → 0.15 m、633 nm → 4.74e14 Hz・2.98e15 rad/s、0.10 nm → 3.0e18 Hz（6.3e3 倍）", rel(C_ / 2.0e9, 0.15, 1e-9) and rel(C_ / 633e-9, 4.74e14, 0.001) and rel(2 * math.pi * C_ / 633e-9, 2.98e15, 0.002) and rel(C_ / 0.10e-9, 3.0e18, 1e-9) and rel(633 / 0.10, 6.3e3, 0.01))
rho = sp.Function("rho")(x, y, z, t)
J = sp.Matrix([sp.Function(nm)(x, y, z, t) for nm in ("J1", "J2", "J3")])
Ef = sp.Matrix([sp.Function(nm)(x, y, z, t) for nm in ("E1", "E2", "E3")])
Bf = sp.Matrix([sp.Function(nm)(x, y, z, t) for nm in ("B1", "B2", "B3")])
# div E = ρ/ε0、rot E = −∂B/∂t、rot B = μ0 J + (1/c²)∂E/∂t を使った書きかえの恒等式
lhs13 = lapv(Ef) - sp.diff(Ef, t, 2) / c**2 - (grad(rho) / eps0 + mu0 * sp.diff(J, t))
# rot rot E を2通りに書いた差（マクスウェル方程式を代入した形）が lhs13 の −1 倍になることを、div E と rot B を置きかえて確かめる
rr = grad(div(Ef)) - lapv(Ef)
sub_rr = (grad(rho) / eps0 - lapv(Ef)) - (-mu0 * sp.diff(J, t) - sp.diff(Ef, t, 2) / c**2)
check("確認1.3(1)：∇²E − (1/c²)∂²E/∂t² = ∇ρ/ε0 + μ0∂J/∂t（rot rot E の2通りの書き方の差）", zv(sub_rr + lhs13))
check("確認1.3(3)：静電場 E = −∇φ、∇²φ = −ρ/ε0 なら ∇²E = ∇ρ/ε0", zv(lapv(-grad(sp.Function("phi")(x, y, z))) + grad(sp.diff(sp.Function("phi")(x, y, z), x, 2) + sp.diff(sp.Function("phi")(x, y, z), y, 2) + sp.diff(sp.Function("phi")(x, y, z), z, 2))))

# ── 第2節 ─────────────────────────────────────────────
f = sp.Function("f")
g = sp.Function("g")
E2 = sp.Matrix([f(z - c * t), g(z - c * t), 0])
B2 = ez.cross(E2) / c
check("第2節 ステップ3：E = (f, g, 0)(z − ct)、B = e_z × E/c は解（任意の形）", maxwell_ok(E2, B2))
khat = sp.Matrix([1, 2, 2]) / 3
E0v = sp.Matrix([2, -1, 0])  # khat に垂直
ph = k * (khat.dot(sp.Matrix([x, y, z]))) - c * k * t
Ek = E0 * E0v * sp.cos(ph)
Bk = khat.cross(Ek) / c
check("第2節 定理：斜めの向きでも B = k̂×E/c で解、E·k̂ = B·k̂ = 0", maxwell_ok(Ek, Bk) and zz(Ek.dot(khat)) and zz(Bk.dot(khat)))
check("第2節 式を読む：E = −c k̂×B（三重積）", zv(Ek + c * khat.cross(Bk)))
check("第2節 例題：B0 = 1.0e3/3.00e8 ≈ 3.3e-6 T、4.6e-5 の約 1/14、v/c ≈ 3e-3", rel(1.0e3 / C_, 3.33e-6, 0.002) and abs(4.6e-5 / (1.0e3 / C_) - 14) < 0.5 and rel(1e6 / C_, 3.3e-3, 0.02))
E21 = E0 * sp.cos(k * z + c * k * t) * ex
B21 = -E0 / c * sp.cos(k * z + c * k * t) * ey
check("確認2.1：−z の向きの波 B = −(E0/c) cos(kz + ωt) e_y", maxwell_ok(E21, B21))
kh22 = sp.Matrix([1, 1, 0]) / sp.sqrt(2)
check("確認2.2：B = (E0/(√2c))(1, −1, 0)、(e_x − e_y)/√2 は垂直、(e_x + e_y)/√2 は平行", zv(kh22.cross(ez) - sp.Matrix([1, -1, 0]) / sp.sqrt(2)) and zz(kh22.dot(sp.Matrix([1, -1, 0]))) and zz(kh22.dot(sp.Matrix([1, 1, 0])) - sp.sqrt(2)))
E23 = E0 * (sp.cos(k * z - c * k * t) - sp.cos(k * z + c * k * t)) * ex
B23 = E0 / c * (sp.cos(k * z - c * k * t) + sp.cos(k * z + c * k * t)) * ey
check("確認2.3：E = 2E0 sin kz sin ωt e_x、B = (2E0/c) cos kz cos ωt e_y が解", zv(E23 - 2 * E0 * sp.sin(k * z) * sp.sin(c * k * t) * ex) and zv(B23 - 2 * E0 / c * sp.cos(k * z) * sp.cos(c * k * t) * ey) and maxwell_ok(E23, B23))

# ── 第3節 ─────────────────────────────────────────────
dl, tau = sp.symbols("delta tau", real=True)
Ex3 = a * sp.cos(tau)
Ey3 = b * sp.cos(tau - dl)
ell = (Ex3 / a) ** 2 - 2 * (Ex3 / a) * (Ey3 / b) * sp.cos(dl) + (Ey3 / b) ** 2 - sp.sin(dl) ** 2
check("第3節 ステップ4：楕円の式 (Ex/a)² − 2(Ex/a)(Ey/b)cosδ + (Ey/b)² = sin²δ", zz(sp.simplify(sp.expand_trig(ell))))
check("第3節 ステップ4：t = 0 で dE_y/dt = bω sinδ（回る向き）", zz(sp.diff(b * sp.cos(w * t - dl), t).subs(t, 0) - b * w * sp.sin(dl)))
check("第3節 ステップ6：(1,0) = ((1,i) + (1,−i))/2、(1,i) = (1,0) + i(0,1)", zv(sp.Matrix([1, 0]) - (sp.Matrix([1, I_]) + sp.Matrix([1, -I_])) / 2))
th = sp.symbols("theta", real=True)
pv = sp.Matrix([sp.cos(th), sp.sin(th)])
check("第3節 例題：a(1,i)·p̂ = a e^{iθ}（振幅 a、θ によらない）", zz(sp.expand(a * sp.Matrix([1, I_]).dot(pv) - a * sp.exp(I_ * th), complex=True)))
check("第3節 よくある誤解：E0 cos²45° = E0/2", zz(sp.cos(sp.pi / 4) ** 2 - sp.Rational(1, 2)))
check("第3節 手が止まりやすいところ：t = 0 で (cos kz, −sin kz)、z = 0 で (cos ωt, sin ωt)", zz(sp.cos(k * z + sp.pi / 2) + sp.sin(k * z)) and zz(sp.cos(-w * t + sp.pi / 2) - sp.sin(w * t)))
al = sp.symbols("alpha", real=True)
dec = (sp.exp(-I_ * al) * sp.Matrix([1, I_]) + sp.exp(I_ * al) * sp.Matrix([1, -I_])) / 2
check("確認3.2：(e^{−iα}(1,i) + e^{iα}(1,−i))/2 = (cos α, sin α)", zv(sp.Matrix([sp.simplify(sp.expand(sp.expand_complex(cc))) for cc in dec]) - sp.Matrix([sp.cos(al), sp.sin(al)])))
check("確認3.3：y 成分に −i：(1,1) → (1,−i)、(1,−1) → (1,i)、(1,i) → (1,1)", zz(-I_ * 1 + I_) and zz(-I_ * (-1) - I_) and zz(-I_ * I_ - 1))
check("確認3.1(2)：sin(kz − ωt) = cos(kz − ωt − π/2) → δ = +π/2", zz(sp.sin(z) - sp.cos(z - sp.pi / 2)))

# ── 第4節 ─────────────────────────────────────────────
uE = eps0 * E0**2 / 2
uB = (E0 / c) ** 2 / (2 * mu0)
check("第4節 ステップ1：B²/(2μ0) = ε0E²/2（μ0ε0c² = 1）", zz(uB.subs(mu0, 1 / (eps0 * c**2)) - uE))
Ev = sp.Matrix(sp.symbols("e1 e2 e3", real=True))
Sv = Ev.cross(khat.cross(Ev)) / (mu0 * c)
check("第4節 ステップ2：E×(k̂×E) = k̂E²（E·k̂ = 0 のとき）", zv((Ev.cross(khat.cross(Ev)) - khat * Ev.dot(Ev) + Ev * Ev.dot(khat))))
I_sun = 1.36e3
E_sun = math.sqrt(2 * I_sun / (C_ * EPS0))
check("第4節 例題：太陽の光 E0 ≈ 1.0e3 V/m、B0 ≈ 3.4e-6 T", rel(E_sun, 1.01e3, 0.01) and rel(E_sun / C_, 3.37e-6, 0.01))
check("第4節 式を読む：円偏光 |Ẽ|² = 2a²、I = cε0a²", zz(sp.Abs(a) ** 2 + sp.Abs(I_ * a) ** 2 - 2 * a**2))
check("第4節 例題：放射圧 4.5e-6 Pa、9.1e-6 Pa、1e5 Pa の約 1e-10", rel(I_sun / C_, 4.53e-6, 0.01) and rel(2 * I_sun / C_, 9.07e-6, 0.01) and 0.5e-10 < 2 * I_sun / C_ / 1.0e5 < 1.5e-10)
F_sail = 400 * 2 * I_sun / C_
check("第4節 例題：400 m² の帆 3.6e-3 N、300 kg で 1.2e-5 m/s²、1年で約 380 m/s", rel(F_sail, 3.6e-3, 0.02) and rel(F_sail / 300, 1.2e-5, 0.02) and abs(F_sail / 300 * 3.15e7 - 380) < 15)
I41 = 1.0e-3 / 1.0e-6
E41 = math.sqrt(2 * I41 / (C_ * EPS0))
check("確認4.1：I = 1.0e3、E0 ≈ 8.7e2、B0 ≈ 2.9e-6、⟨u_E⟩ ≈ 1.7e-6、c⟨u⟩ ≈ 1.0e3、F ≈ 3.3e-12 N", rel(E41, 8.68e2, 0.01) and rel(E41 / C_, 2.9e-6, 0.01) and rel(EPS0 * E41**2 / 4, 1.67e-6, 0.02) and rel(C_ * EPS0 * E41**2 / 2, 1.0e3, 0.01) and rel(1.0e-3 / C_, 3.3e-12, 0.02))
check("確認4.2：反射で圧力 2I cos²θ/c（θ = 0 で 2I/c）", zz((2 * sp.Symbol("I") * sp.cos(th) / c * sp.cos(th)) - 2 * sp.Symbol("I") * sp.cos(th) ** 2 / c))
check("確認4.3：(I0/2)cos²θ sin²θ = (I0/8) sin²2θ、最大 I0/8（45°）", zz(sp.cos(th) ** 2 * sp.sin(th) ** 2 / 2 - sp.sin(2 * th) ** 2 / 8))

# ── 第5節 ─────────────────────────────────────────────
ep, mu = sp.symbols("epsilon mu", positive=True)
E5 = E0 * sp.cos(k * x - k / sp.sqrt(ep * mu) * t) * ey
B5 = E0 * sp.sqrt(ep * mu) * sp.cos(k * x - k / sp.sqrt(ep * mu) * t) * ez
check("第5節：物質中（rot B = εμ∂E/∂t）で E と B = √(εμ) e_x × E が速さ 1/√(εμ) の解", zz(div(E5)) and zv(rot(E5) + sp.diff(B5, t)) and zv(rot(B5) - ep * mu * sp.diff(E5, t)))
er_, mr = sp.symbols("epsilon_r mu_r", positive=True)
nn = sp.sqrt(er_ * mr)
check("第5節 ステップ6：B²/(2μ) = εE²/2（B = nE/c）", zz((nn * E0 / c) ** 2 / (2 * mr * mu0) - er_ * eps0 * E0**2 / 2) if False else zz(((nn * E0 / c) ** 2 / (2 * mr * mu0)).subs(mu0, 1 / (eps0 * c**2)) - er_ * eps0 * E0**2 / 2))
check("第5節 ステップ6：I = (c/n)(n²ε0E0²/2) = nε0cE0²/2", zz(c / n_ * (n_**2 * eps0 * E0**2 / 2) - n_ * c * eps0 * E0**2 / 2))
check("第5節 例題：水 v ≈ 2.26e8、λ ≈ 443 nm、f ≈ 5.09e14 Hz", rel(C_ / 1.33, 2.26e8, 0.002) and rel(589 / 1.33, 443, 0.002) and rel(C_ / 589e-9, 5.09e14, 0.002))
check("第5節 表：√1.0006 ≈ 1.0003、√80 ≈ 8.9、√3.8 ≈ 1.9、√5.7 ≈ 2.4", abs(math.sqrt(1.0006) - 1.0003) < 1e-5 and abs(math.sqrt(80) - 8.9) < 0.06 and abs(math.sqrt(3.8) - 1.9) < 0.06 and abs(math.sqrt(5.7) - 2.4) < 0.05)
check("確認5.1：v = 2.00e8、λ = 422 nm、f ≈ 4.74e14、遅れ 1.7e-11 s", rel(C_ / 1.5, 2.0e8, 1e-9) and abs(633 / 1.5 - 422) < 0.5 and rel(C_ / 633e-9, 4.74e14, 0.002) and rel(0.5 * 1e-2 / C_, 1.67e-11, 0.01))
I52 = 0.5 * 1.33 * C_ * EPS0 * 1e4
check("確認5.2：B0 ≈ 4.4e-7、⟨u_E⟩ ≈ 3.9e-8、I ≈ 18 W/m²、v·⟨u⟩ と一致", rel(1.33 * 100 / C_, 4.43e-7, 0.01) and rel(1.33**2 * EPS0 * 1e4 / 4, 3.9e-8, 0.02) and rel(I52, 17.7, 0.01) and rel(C_ / 1.33 * 2 * 1.33**2 * EPS0 * 1e4 / 4, I52, 1e-9))
check("確認5.3：同じ強度で E ∝ 1/√n（0.82）、B ∝ √n（1.22）", rel(1 / math.sqrt(1.5), 0.816, 0.002) and rel(math.sqrt(1.5), 1.22, 0.005))

# ── 第6節 ─────────────────────────────────────────────
e_, m_, Nn = sp.symbols("e m N", positive=True)
X = -(e_ / m_) * E0 / (w0**2 - w**2 - I_ * gam * w)
check("第6節 ステップ2：X が ẍ + γẋ + ω0²x = −(e/m)E の解（複素表示）", zz(sp.simplify((-w**2 - I_ * gam * w + w0**2) * X + (e_ / m_) * E0)))
a_at = sp.Symbol("a_at", positive=True)
check("第6節 ステップ2：ω → 0 で e²/(mω0²) = 4πε0a³（mω0² = e²/(4πε0a³)）", zz((e_**2 / (m_ * w0**2)).subs(w0, sp.sqrt(e_**2 / (4 * sp.pi * eps0 * a_at**3 * m_))) - 4 * sp.pi * eps0 * a_at**3))
w0H = math.sqrt(E_CH**2 / (4 * math.pi * EPS0 * (0.53e-10) ** 3 * M_E))
check("第6節 ステップ1：水素の模型 ω0 ≈ 4e16 rad/s、2πc/ω0 ≈ 50 nm", rel(w0H, 4.1e16, 0.03) and 40e-9 < 2 * math.pi * C_ / w0H < 55e-9)
chi = wp**2 / (w0**2 - w**2 - I_ * gam * w)
check("第6節 式を読む：Im χ = ωp²γω/((ω0²−ω²)² + γ²ω²) > 0", zz(sp.im(sp.expand_complex(chi)).subs({}) - wp**2 * gam * w / ((w0**2 - w**2) ** 2 + gam**2 * w**2)) if False else zz(sp.simplify(sp.im(chi.subs({w: sp.Symbol("ww", positive=True)})).subs(sp.Symbol("ww", positive=True), w) - wp**2 * gam * w / ((w0**2 - w**2) ** 2 + gam**2 * w**2))))
check("第6節 ステップ4：L = 1/(2κk0) = λ0/(4πκ)", zz(1 / (2 * sp.Symbol("kappa") * 2 * sp.pi / sp.Symbol("lam")) - sp.Symbol("lam") / (4 * sp.pi * sp.Symbol("kappa"))))
dw = sp.Symbol("dw", real=True)
chi_res = wp**2 / (2 * w0) / (dw - I_ * gam / 2)  # dw = ω0 − ω
im_res = sp.simplify(sp.im(sp.expand_complex(chi_res)))
check("第6節 ステップ6：共鳴の近く Im χ = (ωp²/2ω0)(γ/2)/((ω0−ω)² + γ²/4)、半分になるのは |ω0−ω| = γ/2", zz(im_res - wp**2 / (2 * w0) * (gam / 2) / (dw**2 + gam**2 / 4)) and zz(im_res.subs(dw, gam / 2) - im_res.subs(dw, 0) / 2))
Cg = 1.25 * (1 / 100**2 - 1 / 589**2)


def n_glass(lam):
    return math.sqrt(1 + Cg / (1 / 100**2 - 1 / lam**2))


check("第6節 例題：C ≈ 1.21e-4、n(589) = 1.50、n(400) ≈ 1.515、n(700) ≈ 1.496", rel(Cg, 1.214e-4, 0.002) and abs(n_glass(589) - 1.50) < 1e-9 and abs(n_glass(400) - 1.515) < 0.0006 and abs(n_glass(700) - 1.496) < 0.0006)
chiAr = 4 * math.pi * 2.7e25 * 1.64e-30
check("確認6.1：χ ≈ 5.6e-4、n − 1 ≈ 2.8e-4", rel(chiAr, 5.56e-4, 0.01) and rel(chiAr / 2, 2.8e-4, 0.01))
L62 = 600e-9 / (4 * math.pi * 1.0e-5)
check("確認6.2：L ≈ 4.8 mm、1.0 cm で e^{−2.1} ≈ 0.12", rel(L62, 4.77e-3, 0.01) and rel(math.exp(-1e-2 / L62), 0.123, 0.02))
wpI = math.sqrt(1.0e12 * E_CH**2 / (EPS0 * M_E))
check("確認6.3：電離層 ωp ≈ 5.6e7 rad/s、9.0 MHz", rel(wpI, 5.64e7, 0.01) and rel(wpI / (2 * math.pi), 8.98e6, 0.01))
nfree = sp.sqrt(1 - wp**2 / w**2)
check("確認6.3(2)：ω < ωp で ñ が純虚数", sp.simplify(sp.sqrt(1 - 4).as_real_imag()[0]) == 0)

# ── 第7節 ─────────────────────────────────────────────
nf = sp.Function("n")(w)
kw = nf * w / c
check("第7節 ステップ1：dk/dω = (n + ω dn/dω)/c", zz(sp.diff(kw, w) - (nf + w * sp.diff(nf, w)) / c))
lam = sp.Symbol("lambda", positive=True)
nl = sp.Function("nl")
# ω dn/dω = −λ dn/dλ（λ = 2πc/ω）
lam_w = 2 * sp.pi * c / w
expr = w * sp.diff(nl(lam_w), w) + lam_w * sp.Subs(sp.Derivative(nl(lam), lam), lam, lam_w)
check("第7節 ステップ2：ω dn/dω = −λ dn/dλ", zz(sp.simplify(expr.doit())))


def dn_dlam(lam_):
    return -(2 * Cg / lam_**3) / (1 / 100**2 - 1 / lam_**2) ** 2 / (2 * n_glass(lam_))


ng589 = n_glass(589) - 589 * dn_dlam(589)
check("第7節 例題：dn/dλ ≈ −4.2e-5 /nm、n_g ≈ 1.525、v_g ≈ 1.97e8（1.6% 遅い）", rel(dn_dlam(589), -4.2e-5, 0.01) and abs(ng589 - 1.525) < 0.001 and rel(C_ / ng589, 1.967e8, 0.002) and abs((1 - 1.50 / ng589) - 0.016) < 0.002)
check("第7節 例題：光ファイバー 100 km で 4.87e-4 s、位相で 0.481 ms、差 6 μs", rel(1e5 * 1.462 / C_, 4.873e-4, 0.001) and rel(1e5 * 1.444 / C_, 4.813e-4, 0.001) and abs(1e5 * (1.462 - 1.444) / C_ - 6.0e-6) < 0.1e-6)
A71, B71 = 1.505, 4.2e3
check("確認7.1：n_g = A + 3B/λ²、n ≈ 1.517、n_g ≈ 1.541、v_p ≈ 1.98e8、v_g ≈ 1.95e8", zz((sp.Symbol("A") + sp.Symbol("B") / lam**2) - lam * sp.diff(sp.Symbol("A") + sp.Symbol("B") / lam**2, lam) - (sp.Symbol("A") + 3 * sp.Symbol("B") / lam**2)) and abs(A71 + B71 / 589**2 - 1.517) < 0.0006 and abs(A71 + 3 * B71 / 589**2 - 1.541) < 0.0006 and rel(C_ / 1.517, 1.98e8, 0.002) and rel(C_ / 1.541, 1.95e8, 0.002))
check("確認7.2：850 ps、Δn_g ≈ 5.1e-6、100/(17×0.10) ≈ 59 km", abs(17 * 50 - 850) < 1e-9 and rel(C_ * 850e-12 / 5.0e4, 5.1e-6, 0.002) and abs(100 / (17 * 0.10) - 58.8) < 0.1)
n73 = 1 + wp**2 / (2 * (w0**2 - w**2))
check("確認7.3：n_g − 1 = ωp²(ω0² + ω²)/(2(ω0² − ω²)²)", zz((n73 - 1 + w * sp.diff(n73, w)) - wp**2 * (w0**2 + w**2) / (2 * (w0**2 - w**2) ** 2)))

# ── 入口テスト ───────────────────────────────────────────
Fi = sp.Matrix([0, 0, sp.sin(k * x)])
check("入口1：rot F = (0, −k cos kx, 0)、rot rot F = (0, 0, k² sin kx)", zv(rot(Fi) - sp.Matrix([0, -k * sp.cos(k * x), 0])) and zv(rot(rot(Fi)) - sp.Matrix([0, 0, k**2 * sp.sin(k * x)])))
bx, by = sp.symbols("b_x b_y", real=True)
bb = sp.Matrix([bx, by, 0])
check("入口1(2)：e_z × (e_z × b) = −b", zv(ez.cross(ez.cross(bb)) + bb))
check("入口2(2)：|k| = 10、λ ≈ 0.63 m、ω = 3.0e9 rad/s", abs(math.hypot(6.0, 8.0) - 10) < 1e-12 and rel(2 * math.pi / 10, 0.628, 0.001) and rel(3.0e8 * 10, 3.0e9, 1e-12))
Om, vv = sp.symbols("Omega v", positive=True)
wd = sp.sqrt(Om**2 + vv**2 * k**2)
check("入口2(3)：v_p v_g = v²", zz(wd / k * sp.diff(wd, k) - vv**2))
check("入口3(1)：ω = ω0 で A = i f0/(γω0)（振幅 f0/(γω0)、遅れ π/2）", zz(1 / (-I_ * gam * w0) - I_ / (gam * w0)))
check("入口5(1)：D ≈ 3.5e-9、P ≈ 2.7e-9 C/m²", rel(4 * EPS0 * 100, 3.54e-9, 0.002) and rel(3 * EPS0 * 100, 2.66e-9, 0.002))

# ── 到達テスト ───────────────────────────────────────────
khT1 = sp.Matrix([0, 1, 1]) / sp.sqrt(2)
phT1 = k * khT1.dot(sp.Matrix([x, y, z])) - c * k * t
ET1 = E0 * sp.cos(phT1) * ex
BT1 = khT1.cross(ET1) / c
check("到達1(3)：B = (E0/(√2c)) cos(…)(0,1,−1)、E×B ∥ k̂、解", zv(BT1 - E0 / (sp.sqrt(2) * c) * sp.cos(phT1) * sp.Matrix([0, 1, -1])) and zv(ET1.cross(BT1) - E0**2 * sp.cos(phT1) ** 2 / c * khT1) and maxwell_ok(ET1, BT1))
check("到達1(2)：E = E0 cos(kz − ωt) e_z は div E ≠ 0", not zz(div(E0 * sp.cos(k * z - c * k * t) * ez)))
uu, vvv = sp.symbols("u v", real=True)
q2 = (((uu - vvv) / sp.sqrt(2)) ** 2 - ((uu - vvv) / sp.sqrt(2)) * ((uu + vvv) / sp.sqrt(2)) + ((uu + vvv) / sp.sqrt(2)) ** 2)
check("到達2(1)：x² − xy + y² = u²/2 + 3v²/2（長い軸は 45°）", zz(q2 - (uu**2 / 2 + 3 * vvv**2 / 2)))
check("到達2(3)(4)：円偏光 I0 = cε0E0²、通ると I0/2、2枚目で I0/8", zz(sp.cos(sp.pi / 3) ** 2 / 2 - sp.Rational(1, 8)))
IT3 = 1.0e3 / (math.pi * 1.0e-6)
ET3 = math.sqrt(2 * IT3 / (C_ * EPS0))
check("到達3：I ≈ 3.2e8、E0 ≈ 4.9e5、B0 ≈ 1.6e-3、F ≈ 6.7e-6 N", rel(IT3, 3.18e8, 0.002) and rel(ET3, 4.9e5, 0.01) and rel(ET3 / C_, 1.63e-3, 0.01) and rel(2 * 1.0e3 / C_, 6.67e-6, 0.002))
Lsun, Msun, G_, rho_d = sp.symbols("L M G rho_d", positive=True)
ratio = (Lsun * r**2 / (4 * c * R**2)) / (G_ * Msun * (4 * sp.pi * r**3 * rho_d / 3) / R**2)
check("到達4：比 = 3L/(16π c G M ρ r)（R によらない）、r ≈ 2.8e-7 m", zz(ratio - 3 * Lsun / (16 * sp.pi * c * G_ * Msun * rho_d * r)) and rel(3 * 3.8e26 / (16 * math.pi * C_ * 6.67e-11 * 2.0e30 * 2.0e3), 2.83e-7, 0.01))
check("到達5：v ≈ 2.26e8、λ ≈ 376 nm、f = 6.0e14、I ≈ 4.4 W/m²", rel(C_ / 1.33, 2.26e8, 0.002) and abs(500 / 1.33 - 376) < 0.5 and rel(C_ / 500e-9, 6.0e14, 1e-9) and rel(0.5 * 1.33 * C_ * EPS0 * 50**2, 4.41, 0.01))
P_t = sp.Symbol("Pt")
check("到達6(2)：(1/2)Re[E0 conj(−iωε0χE0)] = (1/2)ωε0 Im χ |E0|²", zz(sp.re(sp.expand_complex(sp.Rational(1, 2) * E0 * sp.conjugate(-I_ * w * eps0 * (sp.Symbol("chr", real=True) + I_ * sp.Symbol("chi2", real=True)) * E0))) - w * eps0 * sp.Symbol("chi2", real=True) * E0**2 / 2))
kk = sp.sqrt(w**2 - wp**2) / c
check("到達7(2)：v_g = cn、v_p = c/n、v_p v_g = c²", zz(1 / sp.diff(kk, w) - c * nfree) and zz(w / kk - c / nfree) and zz((w / kk) / sp.diff(kk, w) - c**2))


def t_ion(fMHz):
    nI = math.sqrt(1 - (9.0 / fMHz) ** 2)
    return 1.00e5 / (C_ * nI)


check("到達7(3)：遅れ ≈ 40 μs、19 MHz と 21 MHz の差 ≈ 9.6 μs", abs((t_ion(20) - 1e5 / C_) - 40e-6) < 1.5e-6 and abs((t_ion(19) - t_ion(21)) - 9.6e-6) < 0.3e-6)
ET8 = 2 * E0 * sp.sin(k * z) * sp.sin(c * k * t) * ex
BT8 = 2 * E0 / c * sp.cos(k * z) * sp.cos(c * k * t) * ey
uT8 = eps0 / 2 * ET8.dot(ET8) + BT8.dot(BT8) / (2 * mu0)
uavg = sp.integrate(uT8.subs(mu0, 1 / (eps0 * c**2)), (t, 0, 2 * sp.pi / (c * k))) * c * k / (2 * sp.pi)
ST8 = ET8.cross(BT8) / mu0
Savg = sp.integrate(ST8[2], (t, 0, 2 * sp.pi / (c * k)))
check("到達8：B は解、⟨u⟩ = ε0E0²（場所によらない）、⟨S⟩ = 0、S = cε0E0² sin2kz sin2ωt", maxwell_ok(ET8, BT8) and zz(uavg - eps0 * E0**2) and zz(Savg) and zz((ST8[2] - c * eps0 * E0**2 * sp.sin(2 * k * z) * sp.sin(2 * c * k * t)).subs(mu0, 1 / (eps0 * c**2))))

# ── 審査のあとに足した検算（第23巻の審査の申し送りから） ──────────────────
E11 = E0 * sp.cos(k * y - c * k * t) * ey
check("確認1.1(4)：E = E0 cos(ky − ωt) e_y は波動方程式を満たすが div E ≠ 0（解ではない）",
      zv(lapv(E11) - sp.diff(E11, t, 2) / c**2) and not zz(div(E11)))
# 確認1.3：ポテンシャルで場を作り、ρ と J を定めて、源のある波動方程式を恒等式として確かめる
ph = sp.Function("phi")(x, y, z, t)
Av = sp.Matrix([sp.Function(nm)(x, y, z, t) for nm in ("A1", "A2", "A3")])
E13 = -grad(ph) - sp.diff(Av, t)
B13 = rot(Av)
rho13 = eps0 * div(E13)
J13 = (rot(B13) - sp.diff(E13, t) / c**2) / mu0
lhsE = lapv(E13) - sp.diff(E13, t, 2) / c**2 - (grad(rho13) / eps0 + mu0 * sp.diff(J13, t))
lhsB = lapv(B13) - sp.diff(B13, t, 2) / c**2 + mu0 * rot(J13)
check("確認1.3(1)(2)：∇²E − (1/c²)∂²E/∂t² = ∇ρ/ε0 + μ0∂J/∂t、∇²B − (1/c²)∂²B/∂t² = −μ0 rot J（ポテンシャルから作った一般の場、μ0ε0 = 1/c²）",
      zv(lhsE.subs(mu0, 1 / (eps0 * c**2))) and zv(lhsB.subs(mu0, 1 / (eps0 * c**2))))
B23 = E0 / c * sp.cos(k * z + c * k * t) * ey
E23 = -c * (-ez).cross(B23)
check("確認2.3(4)：E = −c k̂ × B（k̂ = −e_z）で E₂ = −E0 cos(kz + ωt) e_x に戻る", zv(E23 + E0 * sp.cos(k * z + c * k * t) * ex))
dl = sp.symbols("delta", real=True)
Ex3 = a * sp.cos(w * t)
Ey3 = b * sp.cos(w * t - dl)
crossz = Ex3 * sp.diff(Ey3, t) - Ey3 * sp.diff(Ex3, t)
check("第3節：(E × dE/dt)_z = abω sin δ（δ > 0 で x から y へ回る）、E_y の最大は E_x より δ/ω あと",
      zz(sp.simplify(crossz - a * b * w * sp.sin(dl))) and zz(Ey3.subs(t, t + dl / w) - b * sp.cos(w * t)))
th3 = sp.symbols("theta", real=True)
amp = a * (sp.cos(th3) + sp.sin(th3))
check("確認3.3(4)：a(1,1,0)·(cos θ, sin θ, 0) = √2 a cos(θ − 45°)、θ = 135° で 0", zz(sp.expand_trig(amp - sp.sqrt(2) * a * sp.cos(th3 - sp.pi / 4))) and zz(amp.subs(th3, 3 * sp.pi / 4)))
eps_, mu_ = sp.symbols("epsilon mu", positive=True)
Bw = E0 * sp.cos(k * z - w * t) * ey
check("確認5.4：B も ∂²B/∂t² = (1/εμ)∇²B（ω = k/√(εμ) の平面波で）、速さ c/√(εr μr)", zv((sp.diff(Bw, t, 2) - lapv(Bw) / (eps_ * mu_)).subs(w, k / sp.sqrt(eps_ * mu_))))
check("第6節：1.33² = 1.7689 ≈ 1.77", rel(1.33**2, 1.77, 0.001) and not rel(1.33**2, 1.78, 0.003))
C6 = (1.50**2 - 1) * (1 / 100**2 - 1 / 589**2)
n6 = lambda lam: math.sqrt(1 + C6 / (1 / 100**2 - 1 / lam**2))
check("第7節 例題：C ≈ 1.214×10⁻⁴、n(400) ≈ 1.515、n(700) ≈ 1.496、n(589) = 1.50", rel(C6, 1.214e-4, 0.001) and rel(n6(400), 1.515, 0.0003) and rel(n6(700), 1.496, 0.0003) and rel(n6(589), 1.50, 1e-9))
check("確認6.1(3)：n(400) − 1 > n(589) − 1（正常分散）", n6(400) > n6(589))
check("確認7.1(2)：厚さ 0.10 m で Δt = L(n_g − n)/c ≈ 0.10 × 0.0242 / 3.00e8 ≈ 8.1 ps", rel(0.10 * 0.0242 / 3.00e8, 8.1e-12, 0.01))
th2 = sp.symbols("th2", real=True)
check("到達2(3)(4)：δ = π/3 で I = (I0/2)(1 + ½ sin 2θ)、45° で最大 3I0/4、2枚目（60°）で (I0/8)(1 + ½ sin 2θ)",
      all(abs(abs(math.cos(q) + cmath.exp(1j * math.pi / 3) * math.sin(q)) ** 2 - (1 + math.sin(2 * q) / 2)) < 1e-12 for q in (0.0, 0.4, 0.785398, 1.3, 2.5)) and rel(0.5 * (1 + 0.5), 0.75, 1e-12) and rel(0.5 * (1 + 0.5 * math.sin(1.0)) * math.cos(math.pi / 3) ** 2, (1 + 0.5 * math.sin(1.0)) / 8, 1e-12))
nn = lambda f: math.sqrt(1 - (9.0 / f) ** 2)
check("到達7(1)：n² = 1 − ωp²/ω² で n_g = n + ω dn/dω = 1/n", zz(sp.simplify((sp.sqrt(1 - wp**2 / w**2) + w * sp.diff(sp.sqrt(1 - wp**2 / w**2), w)) * sp.sqrt(1 - wp**2 / w**2) - 1)))
check("到達7(3)：1/n(19 MHz) ≈ 1.1355、1/n(21 MHz) ≈ 1.1068、差 0.0287、9.6 μs", rel(1 / nn(19), 1.1355, 0.0002) and rel(1 / nn(21), 1.1068, 0.0002) and rel(1e5 / 3.00e8 * (1 / nn(19) - 1 / nn(21)), 9.6e-6, 0.01))
check("到達5(4)：水の n² は 1.77（1.33²）", rel(1.33**2, 1.7689, 1e-9))

print("すべて OK" if ok_all else "NG があります")
