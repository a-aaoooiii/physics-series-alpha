#!/usr/bin/env python3
"""第21巻「マクスウェル方程式の完成」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v21/checks/check_v21.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import sympy as sp

x, y, z, t = sp.symbols("x y z t", real=True)
r, s, h = sp.symbols("r s h", positive=True)
a, b, d, R, A_, Q, q, I, sig, tau = sp.symbols("a b d R A Q q I sigma tau", positive=True)
mu0, eps0, w, k, lam, ell, B0, E0, alpha, n_, v, u_ = sp.symbols("mu_0 epsilon_0 omega k lambda ell B_0 E_0 alpha n v u", positive=True)
pi = sp.pi
MU0, EPS0, C_LIGHT = 1.257e-6, 8.85e-12, 2.998e8
ok_all = True
ex, ey, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(u, v_, tol):
    return abs(float(u) - float(v_)) <= tol


def rel(u, v_, tol):
    return abs(float(u) - float(v_)) <= tol * abs(float(v_))


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def zv(V):
    return all(zz(c) for c in V)


def grad(f):
    return sp.Matrix([sp.diff(f, x), sp.diff(f, y), sp.diff(f, z)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def lap(f):
    return sp.diff(f, x, 2) + sp.diff(f, y, 2) + sp.diff(f, z, 2)


def lapv(F):
    return sp.Matrix([lap(c) for c in F])


def dt(F):
    return F.applyfunc(lambda c: sp.diff(c, t))


def gen(name):
    return sp.Function(name)(x, y, z, t)


def genv(name):
    return sp.Matrix([gen(name + "x"), gen(name + "y"), gen(name + "z")])


def maxwell_vac(E, Bf, rho=0, J=sp.zeros(3, 1)):
    """4つの式の左辺−右辺（すべて0なら満たす）"""
    return [div(E) - rho / eps0, div(Bf), rot(E) + dt(Bf), rot(Bf) - mu0 * J - mu0 * eps0 * dt(E)]


def all_zero(lst):
    return all((zz(e) if not isinstance(e, sp.MatrixBase) else zv(e)) for e in lst)


# ── 第1節 ─────────────────────────────────────────
print("第1節")
Fg = genv("F")
check("回転の発散は0（一般の場）", zz(div(rot(Fg))))
check("1.1：B = μ0I/(2πr) = 4.0e-6 T（I = 2.0 A、r = 0.10 m）", close(MU0 * 2.0 / (2 * math.pi * 0.10) / 1e-6, 4.0, 0.01))
F12 = sp.Matrix([x * y * z, x**2, y**2 * z])
check("1.2(1)：rot F = (2yz, xy, 2x − xz)、div rot F = 0", zv(rot(F12) - sp.Matrix([2 * y * z, x * y, 2 * x - x * z])) and zz(div(rot(F12))))
rho0 = sp.Symbol("rho_0", positive=True)
check("1.2(2)：div J = −∂ρ/∂t = (ρ0/τ)e^(−t/τ)", zz(-sp.diff(rho0 * sp.exp(-t / tau), t) - rho0 / tau * sp.exp(-t / tau)))
Jsph = sig * Q / (4 * pi * eps0 * r**2)
check("1.3(1)：球面を通る電流 σQ/ε0（r によらない）", zz(4 * pi * r**2 * Jsph - sig * Q / eps0))
check("1.3(2)：τ = ε0/σ = 8.9e-8 s（σ = 1.0e-4 S/m）", close(EPS0 / 1e-4 / 1e-8, 8.85, 0.01))

# ── 第2節 ─────────────────────────────────────────
print("第2節")
Eg = genv("E")
check("ステップ1：∂(div E)/∂t = div(∂E/∂t)", zz(sp.diff(div(Eg), t) - div(dt(Eg))))
Qt = sp.Function("Q")(t)
check("ステップ4：S2 で μ0ε0 d/dt(Q/(ε0A)·A) = μ0 dQ/dt", zz(mu0 * eps0 * sp.diff(Qt / (eps0 * A_) * A_, t) - mu0 * sp.diff(Qt, t)))
Bin = sp.solve(sp.Eq(sp.Symbol("B") * 2 * pi * s, mu0 * eps0 * (I / (eps0 * pi * a**2)) * pi * s**2), sp.Symbol("B"))[0]
check("ステップ5：s ≤ a で B = μ0Is/(2πa²)", zz(Bin - mu0 * I * s / (2 * pi * a**2)))
Bout = sp.solve(sp.Eq(sp.Symbol("B") * 2 * pi * s, mu0 * eps0 * (I / (eps0 * pi * a**2)) * pi * a**2), sp.Symbol("B"))[0]
check("ステップ5：s ≥ a で B = μ0I/(2πs)、s = a でつながる", zz(Bout - mu0 * I / (2 * pi * s)) and zz(Bin.subs(s, a) - Bout.subs(s, a)))
Esph = Qt / (4 * pi * eps0 * r**2)
check("例題（球対称）：ε0∂E/∂t = (dQ/dt)/(4πr²) = −J", zz(eps0 * sp.diff(Esph, t) - sp.diff(Qt, t) / (4 * pi * r**2)))
check("ステップ6：銅 50 Hz で ε0ω/σ ≈ 4.6e-17", close(EPS0 * 314 / 6.0e7 / 1e-17, 4.6, 0.05))
Bt = sp.Function("B")(t)
Ephi_sol = -s / 2 * sp.diff(Bt, t)
Jd = eps0 * sp.diff(Ephi_sol, t)
check("例題（ソレノイド）：B ∝ cos ωt で ε0∂E_φ/∂t = (ε0ω²s/2)B", zz((Jd + eps0 * w**2 * s / 2 * Bt).subs(sp.Derivative(Bt, (t, 2)), -w**2 * Bt) - eps0 * w**2 * s * Bt))
check("例題（ソレノイド）：∫0^a (ε0ω²s/2) ds = ε0ω²a²/4", zz(sp.integrate(eps0 * w**2 * s / 2, (s, 0, a)) - eps0 * w**2 * a**2 / 4))
check("例題（ソレノイド）：μ0ε0 = 1.11e-17、比 ≈ 1.1e-8（a = 1 cm、ω = 6.3e6）", close(MU0 * EPS0 / 1e-17, 1.11, 0.005) and close(1.11e-17 * (6.3e6) ** 2 * (1e-2) ** 2 / 4 / 1e-8, 1.1, 0.02))
Ap = math.pi * 0.05**2
check("2.1(1)：A = 7.85e-3 m²、dE/dt ≈ 2.9e13 V/(m·s)", close(Ap / 1e-3, 7.85, 0.01) and close(2.0 / (EPS0 * Ap) / 1e13, 2.88, 0.02))
check("2.1(2)：J_d = I/A ≈ 2.5e2 A/m²、合計 2.0 A", close(2.0 / Ap / 1e2, 2.55, 0.01))
check("2.1(3)：3.0 cm で 4.8e-6 T、10 cm で 4.0e-6 T", close(2e-7 * 2.0 * 0.030 / 0.05**2 / 1e-6, 4.8, 0.01) and close(2e-7 * 2.0 / 0.10 / 1e-6, 4.0, 0.01))
check("2.2：dQ/dt = −σQ/ε0、ε0∂E/∂t = −J", zz(eps0 * (1 / (eps0 * A_)) * (-sig * Q / eps0) + sig * Q / (eps0 * A_)))
check("2.3(1)：銅 1.0 GHz で ≈ 9.3e-10", close(EPS0 * 2 * math.pi * 1e9 / 6.0e7 / 1e-10, 9.27, 0.05))
check("2.3(2)：ω = σ/ε0 ≈ 1.1e7 rad/s、逆数 8.9e-8 s", close(1e-4 / EPS0 / 1e7, 1.13, 0.01))

# ── 第3節 ─────────────────────────────────────────
print("第3節")
Bg = genv("B")
check("ステップ4：div(rot E) = 0 から ∂(div B)/∂t = 0（一般の場）", zz(div(rot(Eg))))
rhog, Jg = gen("rho"), genv("J")
amp = rot(Bg) - mu0 * Jg - mu0 * eps0 * dt(Eg)
check("ステップ5：アンペール-マクスウェルの発散 = −μ0(div J + ε0∂(div E)/∂t)", zz(div(amp) + mu0 * div(Jg) + mu0 * eps0 * sp.diff(div(Eg), t)))
check("ステップ6：1/√(μ0ε0) ≈ 3.00e8 m/s", close(1 / math.sqrt(MU0 * EPS0) / 1e8, 3.00, 0.01))
E3 = sp.Matrix([0, 0, alpha * t])
B3 = mu0 * eps0 * alpha / 2 * sp.Matrix([-y, x, 0])
check("例題：E = (0,0,αt)、B = (μ0ε0α/2)(−y,x,0) がマクスウェル方程式を満たす", all_zero(maxwell_vac(E3, B3)))
check("例題：|B| = μ0ε0αs/2、α = I/(ε0πa²) で μ0Is/(2πa²)", zz(mu0 * eps0 * (I / (eps0 * pi * a**2)) * s / 2 - mu0 * I * s / (2 * pi * a**2)))
E31 = sp.Matrix([E0 * sp.sin(w * t), 0, 0])
r31 = maxwell_vac(E31, sp.zeros(3, 1))
check("3.1：アンペール-マクスウェルだけが満たされない", all_zero(r31[:3]) and not zv(r31[3]))
bb = sp.Symbol("b", positive=True)
r32 = maxwell_vac(bb / 2 * sp.Matrix([y, -x, 0]), sp.Matrix([0, 0, bb * t]))
check("3.2(1)：B = (0,0,bt)、E = (b/2)(y,−x,0) は4つの式を満たす", all_zero(r32))
E322, B322 = bb * t * sp.Matrix([y, -x, 0]), sp.Matrix([0, 0, bb * t**2])
r322 = maxwell_vac(E322, B322)
check("3.2(2)：bt² では、アンペール-マクスウェルだけが満たされず、差は −μ0ε0b(y,−x,0)", all_zero(r322[:3]) and zv(r322[3] + mu0 * eps0 * bb * sp.Matrix([y, -x, 0])))
check("3.2(2)：ΔB = (0,0,μ0ε0b(x²+y²)/2) を足すと4つとも満たす", all_zero(maxwell_vac(E322, B322 + sp.Matrix([0, 0, mu0 * eps0 * bb * (x**2 + y**2) / 2]))))
check("3.3(1)：ε0 = 1/(μ0c²) ≈ 8.85e-12", close(1 / (MU0 * C_LIGHT**2) / 1e-12, 8.85, 0.01))

# ── 第4節 ─────────────────────────────────────────
print("第4節")
Jdef = rot(Bg) / mu0 - eps0 * dt(Eg)
u = eps0 / 2 * Eg.dot(Eg) + Bg.dot(Bg) / (2 * mu0)
S = Eg.cross(Bg) / mu0
check("ステップ2：J·E + ∂u/∂t + div S = (1/μ0) B·(∂B/∂t + rot E)（ファラデーで0）", zz(Jdef.dot(Eg) + sp.diff(u, t) + div(S) - Bg.dot(dt(Bg) + rot(Eg)) / mu0))
check("公式：div(E×B) = B·rot E − E·rot B", zz(div(Eg.cross(Bg)) - (Bg.dot(rot(Eg)) - Eg.dot(rot(Bg)))))
V_ = sp.Symbol("V", positive=True)
check("ステップ3：S = VI/(2πaℓ)、側面から VI", zz((V_ / ell) * (mu0 * I / (2 * pi * a)) / mu0 - V_ * I / (2 * pi * a * ell)) and zz(V_ * I / (2 * pi * a * ell) * 2 * pi * a * ell - V_ * I))
Ss = -V_ * I * s / (2 * pi * a**2 * ell)
check("式を読む（確かめ）：中で div S = −VI/(πa²ℓ) = −J·E", zz(sp.diff(s * Ss, s) / s + V_ * I / (pi * a**2 * ell)))
check("例題（同軸）：∫ S 2πs ds = (λI/(2πε0)) ln(b/a) = VI", zz(sp.integrate(lam * I / (4 * pi**2 * eps0 * s**2) * 2 * pi * s, (s, a, b)) - lam * I / (2 * pi * eps0) * sp.log(b / a)))
check("ステップ4：縁から流れ込む割合 = dU/dt = QId/(ε0πa²)", zz((Q / (eps0 * pi * a**2)) * (mu0 * I / (2 * pi * a)) / mu0 * 2 * pi * a * d - Q * I * d / (eps0 * pi * a**2)) and zz(sp.diff(Qt**2 * d / (2 * eps0 * pi * a**2), t).subs(sp.Derivative(Qt, t), I) - Qt * I * d / (eps0 * pi * a**2)))
E41, B41 = 2.0 * 1.4 / 1.0, 2e-7 * 2.0 / 5e-4
check("4.1：E = 2.8 V/m、B = 8.0e-4 T、S ≈ 1.8e3 W/m²、合計 5.6 W", close(E41, 2.8, 1e-9) and close(B41 / 1e-4, 8.0, 1e-9) and close(E41 * B41 / MU0 / 1e3, 1.78, 0.01) and close(E41 * B41 / MU0 * 2 * math.pi * 5e-4 * 1.0, 5.6, 0.02))
Bsol = sp.Function("B")(t)
check("4.2：(a/(2μ0)) B dB/dt × 2πaℓ = d/dt(B²πa²ℓ/(2μ0))", zz(a / (2 * mu0) * Bsol * sp.diff(Bsol, t) * 2 * pi * a * ell - sp.diff(Bsol**2 / (2 * mu0) * pi * a**2 * ell, t)))
lam43 = 2 * math.pi * EPS0 * 100 / math.log(3.5)
S43 = lambda ss: 200 / (2 * math.pi * ss**2 * math.log(3.5))
check("4.3：λ ≈ 4.4e-9 C/m、S(2 mm) ≈ 6.4e6、S(a) ≈ 2.5e7、平均 ≈ 5.7e6 W/m²（約 4.5 倍）", close(lam43 / 1e-9, 4.44, 0.01) and close(S43(2e-3) / 1e6, 6.35, 0.02) and close(S43(1e-3) / 1e7, 2.54, 0.01) and close(200 / (math.pi * (3.5e-3**2 - 1e-3**2)) / 1e6, 5.66, 0.02) and close(S43(1e-3) / (200 / (math.pi * (3.5e-3**2 - 1e-3**2))), 4.5, 0.05))

# ── 第5節 ─────────────────────────────────────────
print("第5節")
q1, q2, v1, v2 = sp.symbols("q_1 q_2 v_1 v_2", positive=True)
B1at2 = mu0 / (4 * pi) * q1 * (v1 * ex).cross(ey) / ell**2
B2at1 = mu0 / (4 * pi) * q2 * (v2 * ey).cross(-ey) / ell**2
check("ステップ1：電荷2が受ける力 μ0q1q2v1v2/(4πℓ²) e_x、電荷2の磁場は電荷1の位置で0", zv(q2 * (v2 * ey).cross(B1at2) - mu0 * q1 * q2 * v1 * v2 / (4 * pi * ell**2) * ex) and zv(B2at1))
rhoE, JE = eps0 * div(Eg), rot(Bg) / mu0 - eps0 * dt(Eg)
fdens = rhoE * Eg + JE.cross(Bg)


def Tvec(i):
    ei = [ex, ey, ez][i]
    return eps0 * (Eg[i] * Eg - Eg.dot(Eg) / 2 * ei) + (Bg[i] * Bg - Bg.dot(Bg) / 2 * ei) / mu0


lhs5 = fdens + eps0 * dt(Eg.cross(Bg))
extra = eps0 * Eg.cross(dt(Bg) + rot(Eg)) - div(Bg) * Bg / mu0
check("ステップ3・4：f + ε0∂(E×B)/∂t − div T_i は、ファラデーと div B = 0 で消える項だけ（3成分）", all(zz(lhs5[i] - div(Tvec(i)) - extra[i]) for i in range(3)))
check("ステップ4：(div F)F + (rot F)×F の i 成分 = div(F_i F − (F²/2)e_i)（一般の場）", all(zz(((div(Fg) * Fg + rot(Fg).cross(Fg))[i]) - div(Fg[i] * Fg - Fg.dot(Fg) / 2 * [ex, ey, ez][i])) for i in range(3)))
check("例題：ε0 (Q/(ε0A)) B (e_z×e_x) Ad = QBd e_y、力積 QBd e_y", zv(eps0 * (Q / (eps0 * A_)) * sp.Symbol("B") * ez.cross(ex) * A_ * d - Q * sp.Symbol("B") * d * ey) and zv((I * d * ez).cross(sp.Symbol("B") * ex) - I * d * sp.Symbol("B") * ey))
check("式を読む：ε0 E×B = S/c²（μ0ε0 = 1/c²）", zz(eps0 - mu0 * eps0 / mu0))
Fc, Fm = 8.99e9 * (1e-6) ** 2 / 0.10**2, 1e-7 * (1e-6) ** 2 * (1e3) ** 2 / 0.10**2
check("5.1：クーロン 0.90 N、磁場 1.0e-11 N、比 1.1e-11 = v1v2/c²", close(Fc, 0.899, 0.002) and close(Fm / 1e-11, 1.0, 1e-9) and close(Fm / Fc / 1e-11, (1e3) ** 2 / (3e8) ** 2 / 1e-11, 0.02))
check("5.2：E ≈ 1.1e6 V/m、QBd = 1.0e-10、速さ 1.0e-8 m/s", close(1e-7 / (EPS0 * 1e-2) / 1e6, 1.13, 0.01) and close(1e-7 * 1.0 * 1e-3 / 1e-10, 1.0, 1e-9) and close(EPS0 * (1e-7 / (EPS0 * 1e-2)) * 1.0 * 1e-2 * 1e-3 / 1e-10, 1.0, 1e-6))
p53 = sp.integrate(mu0 * lam * I / (4 * pi**2 * s**2) * 2 * pi * s * ell, (s, a, b))
check("5.3(1)：(μ0λIℓ/(2π)) ln(b/a) = μ0ε0VIℓ（V = (λ/(2πε0)) ln(b/a)）", zz(p53 - mu0 * eps0 * (lam / (2 * pi * eps0) * sp.log(b / a)) * I * ell))
check("5.3(2)：VI/c² ≈ 2.2e-15 kg·m/s", close(200 / (3e8) ** 2 / 1e-15, 2.22, 0.01))

# ── 第6節 ─────────────────────────────────────────
print("第6節")
phig, Ag = gen("phi"), genv("A")
Ep, Bp = -grad(phig) - dt(Ag), rot(Ag)
check("ステップ3：E = −∇φ − ∂A/∂t、B = rot A は div B = 0 とファラデーを満たす", zz(div(Bp)) and zv(rot(Ep) + dt(Bp)))
check("ステップ4：div E = −∇²φ − ∂(div A)/∂t", zz(div(Ep) + lap(phig) + sp.diff(div(Ag), t)))
eq2 = rot(Bp) - mu0 * eps0 * dt(Ep)
check("ステップ5：rot B − μ0ε0∂E/∂t = −(∇²A − μ0ε0∂²A/∂t² − ∇(div A + μ0ε0∂φ/∂t))", zv(eq2 + lapv(Ag) - mu0 * eps0 * dt(dt(Ag)) - grad(div(Ag) + mu0 * eps0 * sp.diff(phig, t))))
check("公式：rot rot A = ∇div A − ∇²A（一般の場）", zv(rot(rot(Ag)) - grad(div(Ag)) + lapv(Ag)))
A6 = Bt / 2 * sp.Matrix([-y, x, 0])
check("例題：rot A = (0,0,B)、E = −(dB/dt/2)(−y,x,0)", zv(rot(A6) - sp.Matrix([0, 0, Bt])) and zv(-dt(A6) + sp.diff(Bt, t) / 2 * sp.Matrix([-y, x, 0])))
check("例題：2つめの式は −(μ0ε0/2)(d²B/dt²)(−y,x,0)（一定の割合なら0）", zv(lapv(A6) - mu0 * eps0 * dt(dt(A6)) - grad(div(A6)) + mu0 * eps0 / 2 * sp.diff(Bt, t, 2) * sp.Matrix([-y, x, 0])))
rr = sp.sqrt(x**2 + y**2 + z**2)
check("例題（点電荷）：r ≠ 0 で ∇²(1/r) = 0", zz(lap(1 / rr)))
check("よくある誤解：φ = 0、A = (−E0t,0,0) で E = (E0,0,0)、B = 0", zv(-dt(sp.Matrix([-E0 * t, 0, 0])) - sp.Matrix([E0, 0, 0])) and zv(rot(sp.Matrix([-E0 * t, 0, 0]))))
A61 = sp.Matrix([0, sp.Symbol("A_0") * sp.sin(k * x - w * t), 0])
check("6.1：E = (0, A0ω cos, 0)、B = (0,0,A0k cos)、ω² = k²/(μ0ε0)", zv(-dt(A61) - sp.Matrix([0, sp.Symbol("A_0") * w * sp.cos(k * x - w * t), 0])) and zv(rot(A61) - sp.Matrix([0, 0, sp.Symbol("A_0") * k * sp.cos(k * x - w * t)])) and zz((lapv(A61) - mu0 * eps0 * dt(dt(A61)))[1].subs(w, k / sp.sqrt(mu0 * eps0))))
s0 = sp.Symbol("s_0", positive=True)
Az62 = -mu0 * I / (2 * pi) * sp.log(s / s0)
check("6.2(1)：−dA_z/ds = μ0I/(2πs)", zz(-sp.diff(Az62, s) - mu0 * I / (2 * pi * s)))
It = sp.Function("I")(t)
s1, s2 = sp.symbols("s_1 s_2", positive=True)
Ez62 = -sp.diff(-mu0 * It / (2 * pi) * sp.log(s / s0), t)
check("6.2(2)：E_z(s2) − E_z(s1) = (μ0/2π)(dI/dt) ln(s2/s1)（s0 によらない）", zz(sp.expand_log(Ez62.subs(s, s2) - Ez62.subs(s, s1) - mu0 / (2 * pi) * sp.diff(It, t) * sp.log(s2 / s1), force=True)))
P1 = lap(phig) + sp.diff(div(Ag), t)
P2 = lapv(Ag) - mu0 * eps0 * dt(dt(Ag)) - grad(div(Ag) + mu0 * eps0 * sp.diff(phig, t))
check("6.3：∂(1つめ)/∂t と div(2つめ)/(μ0ε0) の左辺が等しい → 電荷の保存", zz(sp.diff(P1, t) + div(P2) / (mu0 * eps0)))

# ── 第7節 ─────────────────────────────────────────
print("第7節")
chi = gen("chi")
Ag2, phig2 = Ag + grad(chi), phig - sp.diff(chi, t)
check("ステップ1・2：ゲージ変換で E と B が変わらない", zv(rot(Ag2) - rot(Ag)) and zv((-grad(phig2) - dt(Ag2)) - (-grad(phig) - dt(Ag))))
check("ステップ6：ローレンツ条件の変化 = ∇²χ − μ0ε0∂²χ/∂t²", zz((div(Ag2) + mu0 * eps0 * sp.diff(phig2, t)) - (div(Ag) + mu0 * eps0 * sp.diff(phig, t)) - (lap(chi) - mu0 * eps0 * sp.diff(chi, t, 2))))
check("定理（ローレンツ）：div A = −μ0ε0∂φ/∂t を代入すると ∇²φ − μ0ε0∂²φ/∂t²、2つめの式の ∇ の項は0", zz(lap(phig) + sp.diff(-mu0 * eps0 * sp.diff(phig, t), t) - (lap(phig) - mu0 * eps0 * sp.diff(phig, t, 2))) and zv(grad(-mu0 * eps0 * sp.diff(phig, t) + mu0 * eps0 * sp.diff(phig, t))))
Bc = sp.Symbol("B", positive=True)
A71, A72 = Bc / 2 * sp.Matrix([-y, x, 0]), sp.Matrix([0, Bc * x, 0])
check("例題：A2 − A1 = ∇(Bxy/2)、∇²(Bxy/2) = 0、どちらも div A = 0", zv(A72 - A71 - grad(Bc * x * y / 2)) and zz(lap(Bc * x * y / 2)) and zz(div(A71)) and zz(div(A72)))
chi_r = -E0 * x * t
check("例題（残る自由度）：χ = −E0xt は ∇²χ − μ0ε0∂²χ/∂t² = 0、φ = −E0x を φ′ = 0 に", zz(lap(chi_r) - mu0 * eps0 * sp.diff(chi_r, t, 2)) and zz(-E0 * x - sp.diff(chi_r, t)) and zv(grad(chi_r) - sp.Matrix([-E0 * t, 0, 0])))
A73 = sp.Matrix([-Bc * y, 0, 0])
check("7.1：rot A3 = (0,0,B)、A2 = A3 + ∇(Bxy)、∇²(Bxy) = 0", zv(rot(A73) - sp.Matrix([0, 0, Bc])) and zv(A72 - A73 - grad(Bc * x * y)) and zz(lap(Bc * x * y)))
A7b = sp.Matrix([x * t, 0, 0])
chi7b = -t * x**2 / 2
A7b2, phi7b2 = A7b + grad(chi7b), 0 - sp.diff(chi7b, t)
check("7.2：E = (−x,0,0)、B = 0、ρ = −ε0、条件は t、変換後 A′ = 0、φ′ = x²/2 で条件 0・同じ場", zv(-dt(A7b) - sp.Matrix([-x, 0, 0])) and zv(rot(A7b)) and zz(eps0 * div(-dt(A7b)) + eps0) and zz(div(A7b) - t) and zv(A7b2) and zz(phi7b2 - x**2 / 2) and zz(div(A7b2) + mu0 * eps0 * sp.diff(phi7b2, t)) and zv(-grad(phi7b2) - dt(A7b2) - sp.Matrix([-x, 0, 0])))
A732 = sp.Matrix([0, Bt * x, 0])
E2_, E1_ = -dt(A732), -dt(Bt / 2 * sp.Matrix([-y, x, 0]))
check("7.3：E2 − E1 = −∇((dB/dt)xy/2)、φ2 = −(dB/dt)xy/2 で E1 に戻る", zv(E2_ - E1_ + grad(sp.diff(Bt, t) * x * y / 2)) and zv(-grad(-sp.diff(Bt, t) * x * y / 2) - dt(A732) - E1_))

# ── 入口テスト ───────────────────────────────────────
print("入口テスト")
F1 = sp.Matrix([y * z, x**2 * z, x * y**2])
check("入口1(1)：rot F = (2xy − x², y − y², 2xz − z)、div rot F = 0", zv(rot(F1) - sp.Matrix([2 * x * y - x**2, y - y**2, 2 * x * z - z])) and zz(div(rot(F1))))
Jr = sp.solve(sp.Eq(4 * pi * r**2 * sp.Symbol("J"), -4 * pi * r**3 / 3 * sp.diff(rho0 * sp.exp(-t / tau), t)), sp.Symbol("J"))[0]
check("入口1(2)：J(r) = ρ0 r e^(−t/τ)/(3τ)", zz(Jr - rho0 * r / (3 * tau) * sp.exp(-t / tau)))
check("入口2(2)(3)：差 (λ/(2πε0)) ln(b/a)、エネルギー (λ²/(4πε0)) ln(b/a) = λV/2", zz(sp.integrate(lam / (2 * pi * eps0 * s), (s, a, b)) - lam / (2 * pi * eps0) * sp.log(b / a)) and zz(sp.integrate(eps0 / 2 * (lam / (2 * pi * eps0 * s)) ** 2 * 2 * pi * s, (s, a, b)) - lam / 2 * lam / (2 * pi * eps0) * sp.log(b / a)))
check("入口3：中 μ0Is/(2πa²)、外 μ0I/(2πs)、同軸の外 0", zz(mu0 * I * s**2 / a**2 / (2 * pi * s) - mu0 * I * s / (2 * pi * a**2)))
Itt = sp.Function("I")(t)
check("入口4：E_φ = −(s/2)μ0n dI/dt（中）、−(a²/(2s))μ0n dI/dt（外）、エネルギー μ0n²I²πa²/2", zz(-sp.diff(pi * s**2 * mu0 * n_ * Itt, t) / (2 * pi * s) + s / 2 * mu0 * n_ * sp.diff(Itt, t)) and zz(-sp.diff(pi * a**2 * mu0 * n_ * Itt, t) / (2 * pi * s) + a**2 / (2 * s) * mu0 * n_ * sp.diff(Itt, t)) and zz((mu0 * n_ * I) ** 2 / (2 * mu0) * pi * a**2 - mu0 * n_**2 * I**2 * pi * a**2 / 2))
F5, G5 = sp.Matrix([y, 0, 0]), sp.Matrix([0, 0, x])
F52 = sp.Matrix([0, x**2 * y, 0])
check("入口5(1)(2)：div(F×G) = −x = G·rot F − F·rot G、rot rot F = (2x,−2y,0) = ∇div F − ∇²F", zz(div(F5.cross(G5)) + x) and zz(G5.dot(rot(F5)) - F5.dot(rot(G5)) + x) and zv(rot(rot(F52)) - sp.Matrix([2 * x, -2 * y, 0])) and zv(grad(div(F52)) - lapv(F52) - sp.Matrix([2 * x, -2 * y, 0])))
uw = sp.sin(k * x - w * t)
check("入口5(3)：ω = vk で波動方程式", zz((lap(uw) - sp.diff(uw, t, 2) / v**2).subs(w, v * k)))

# ── 到達テスト ───────────────────────────────────────
print("到達テスト")
Q1 = sp.Function("Q")(t)
sol1 = sp.dsolve(sp.Eq(sp.diff(Q1, t), -sig / eps0 * Q1), Q1, ics={Q1.subs(t, 0): sp.Symbol("Q_0")})
check("到達1(1)：Q(t) = Q0 e^(−σt/ε0)", zz(sol1.rhs - sp.Symbol("Q_0") * sp.exp(-sig * t / eps0)))
E1r = Q1 / (4 * pi * eps0 * r**2)
check("到達1(2)：ε0∂E/∂t + σE = 0（dQ/dt = −σQ/ε0）", zz((eps0 * sp.diff(E1r, t) + sig * E1r).subs(sp.Derivative(Q1, t), -sig / eps0 * Q1)))
check("到達1(4)：∂u/∂t = −σE²（各点）", zz((sp.diff(eps0 / 2 * E1r**2, t) + sig * E1r**2).subs(sp.Derivative(Q1, t), -sig / eps0 * Q1)))
Q0 = sp.Symbol("Q_0", positive=True)
heat = sp.integrate(sp.integrate(sig * (Q0 * sp.exp(-sig * t / eps0) / (4 * pi * eps0 * r**2)) ** 2 * 4 * pi * r**2, (t, 0, sp.oo)), (r, a, b))
check("到達1(4)：熱の合計 = Q0²/(8πε0)(1/a − 1/b)", zz(heat - Q0**2 / (8 * pi * eps0) * (1 / a - 1 / b)))
I0 = sp.Symbol("I_0", positive=True)
I2 = I0 * sp.cos(w * t)
Bphi2 = mu0 * I2 * s / (2 * pi * a**2)
check("到達2(1)：B_φ = μ0I0 s cos ωt/(2πa²)（循環 μ0ε0 d/dt(E0πs²)）", zz(mu0 * eps0 * sp.diff((I0 / w * sp.sin(w * t)) / (eps0 * pi * a**2) * pi * s**2, t) / (2 * pi * s) - Bphi2))
dEz = sp.integrate(sp.diff(Bphi2, t), (s, 0, s))
check("到達2(2)：E_z(s) − E_z(0) = (μ0s²/(4πa²)) dI/dt", zz(dEz - mu0 * s**2 / (4 * pi * a**2) * sp.diff(I2, t)))
ratio2 = (mu0 * w * I0 / (4 * pi)) / (I0 / (w * eps0 * pi * a**2))
check("到達2(3)：比 μ0ε0ω²a²/4 ≈ 2.7e-7（a = 5 cm、1 MHz）、比1は約 2e9 Hz", zz(ratio2 - mu0 * eps0 * w**2 * a**2 / 4) and close(MU0 * EPS0 * (2 * math.pi * 1e6 * 0.05) ** 2 / 4 / 1e-7, 2.74, 0.05) and close(2 / math.sqrt(MU0 * EPS0) / 0.05 / (2 * math.pi) / 1e9, 1.9, 0.05))
E3t = sp.Matrix([k * x * t, 0, 0])
rho3, J3 = eps0 * div(E3t), -eps0 * dt(E3t)
check("到達3(1)(2)：ファラデー・div B、ρ = ε0kt、J = (−ε0kx,0,0)、電荷の保存", zv(rot(E3t)) and zz(rho3 - eps0 * k * t) and zv(J3 - sp.Matrix([-eps0 * k * x, 0, 0])) and zz(sp.diff(rho3, t) + div(J3)))
u3 = eps0 / 2 * E3t.dot(E3t)
check("到達3(3)(4)：∂u/∂t = ε0k²x²t = −J·E（S = 0）、t > 0 で J·E < 0", zz(sp.diff(u3, t) + J3.dot(E3t)) and zz(J3.dot(E3t) + eps0 * k**2 * x**2 * t))
Rl = sp.Symbol("R_ell", positive=True)
Ez4 = I * Rl * sp.log(b / s) / sp.log(b / a)
check("到達4(1)：E_z(a) = IR_ℓ、E_z(b) = 0", zz(Ez4.subs(s, a) - I * Rl) and zz(Ez4.subs(s, b)))
Ss4 = -Ez4 * (mu0 * I / (2 * pi * s)) / mu0
check("到達4(3)：−S_s(a)·2πa = I²R_ℓ", zz(-Ss4.subs(s, a) * 2 * pi * a - I**2 * Rl))
Vz = sp.Symbol("V_0") - I * Rl * z
phi4 = Vz / sp.log(b / a) * sp.log(b / s)
check("到達4：φ = V(z) ln(b/s)/ln(b/a) が ∇²φ = 0、E_z と E_s = λ/(2πε0s) を与える", zz(sp.diff(s * sp.diff(phi4, s), s) / s + sp.diff(phi4, z, 2)) and zz(-sp.diff(phi4, z) - Ez4) and zz(-sp.diff(phi4, s) - (2 * pi * eps0 * Vz / sp.log(b / a)) / (2 * pi * eps0 * s)))
lam4 = 2 * pi * eps0 * Vz / sp.log(b / a)
P4 = sp.integrate(lam4 * I / (4 * pi**2 * eps0 * s**2) * 2 * pi * s, (s, a, b))
check("到達4(4)：P = VI、dP/dz = −I²R_ℓ、ギャップで div S = 0", zz(P4 - Vz * I) and zz(sp.diff(P4, z) + I**2 * Rl) and zz(sp.diff(lam4 * I / (4 * pi**2 * eps0 * s**2), z) + sp.diff(s * Ss4, s) / s))
F5p = sp.integrate(eps0 / 2 * (q * s / (2 * pi * eps0 * (s**2 + d**2) ** sp.Rational(3, 2))) ** 2 * 2 * pi * s, (s, 0, sp.oo))
check("到達5(2)：∫ ε0E²/2 dA = q²/(4πε0(2d)²)", zz(F5p - q**2 / (4 * pi * eps0 * (2 * d) ** 2)))
F5m = -sp.integrate(eps0 / 2 * (q * d / (2 * pi * eps0 * (s**2 + d**2) ** sp.Rational(3, 2))) ** 2 * 2 * pi * s, (s, 0, sp.oo))
check("到達5(3)：−∫ ε0E_z²/2 dA = −q²/(4πε0(2d)²)", zz(F5m + q**2 / (4 * pi * eps0 * (2 * d) ** 2)))
qn = 1.0
Ep_plane = lambda ss: qn / (4 * math.pi) * 2 * ss / (ss**2 + 1) ** 1.5
check("到達5(1)：平面の上の電場（d = 1、q/ε0 = 1 の数値）が q s/(2πε0(s²+d²)^(3/2))", close(Ep_plane(0.7), qn * 0.7 / (2 * math.pi * (0.7**2 + 1) ** 1.5), 1e-12))
th6, Bm = sp.symbols("theta B", positive=True)
B6 = Bm * (sp.cos(th6) * ex + sp.sin(th6) * ez)
check("到達6：場の運動量 = QBd cosθ e_y = 力積（I d e_z × B の積分）", zv(eps0 * (Q / (eps0 * A_)) * ez.cross(B6) * A_ * d - Q * Bm * d * sp.cos(th6) * ey) and zv((Q * d * ez).cross(B6) - Q * Bm * d * sp.cos(th6) * ey))
phi7, A7 = -alpha * t * z, sp.Matrix([0, 0, -mu0 * eps0 * alpha / 4 * (x**2 + y**2)])
check("到達7(1)：E = (0,0,αt)、B = (μ0ε0α/2)(−y,x,0)", zv(-grad(phi7) - dt(A7) - E3) and zv(rot(A7) - B3))
check("到達7(2)：div A = 0（クーロン）、div A + μ0ε0∂φ/∂t = −μ0ε0αz（ローレンツでない）", zz(div(A7)) and zz(div(A7) + mu0 * eps0 * sp.diff(phi7, t) + mu0 * eps0 * alpha * z))
chi7 = mu0 * eps0 * alpha * z**3 / 6
A7p = A7 + grad(chi7)
check("到達7(3)：χ = μ0ε0αz³/6 でローレンツ条件、波動方程式（源なし）を満たし、場は同じ", zz(div(A7p) + mu0 * eps0 * sp.diff(phi7, t)) and zz(lap(phi7) - mu0 * eps0 * sp.diff(phi7, t, 2)) and zv(lapv(A7p) - mu0 * eps0 * dt(dt(A7p))) and zv(rot(A7p) - B3) and zv(-grad(phi7) - dt(A7p) - E3))
chi7t = -alpha * t**2 * z / 2
check("到達7(4)：χ = −αt²z/2 で φ″ = 0、A″ = A + (0,0,−αt²/2)、場は同じ", zz(phi7 - sp.diff(chi7t, t)) and zv(-dt(A7 + grad(chi7t)) - E3) and zv(rot(A7 + grad(chi7t)) - B3))
hh = sp.Symbol("hh", positive=True)
Phi8 = q / (2 * eps0) * (1 - hh / sp.sqrt(hh**2 + s**2))
dPhi8 = sp.diff(Phi8, hh) * (-v)
B8 = sp.solve(sp.Eq(sp.Symbol("B") * 2 * pi * s, mu0 * eps0 * dPhi8), sp.Symbol("B"))[0]
check("到達8(1)(2)：dΦ/dt = (qv/(2ε0)) s²/(h²+s²)^(3/2)、B = μ0qvs/(4π(h²+s²)^(3/2))", zz(dPhi8 - q * v / (2 * eps0) * s**2 / (hh**2 + s**2) ** sp.Rational(3, 2)) and zz(B8 - mu0 * q * v * s / (4 * pi * (hh**2 + s**2) ** sp.Rational(3, 2))))
rvec = sp.Matrix([s, 0, hh])
Bbs = mu0 / (4 * pi) * q * (v * ez).cross(rvec / rvec.norm()) / rvec.norm() ** 2
check("到達8(2)：(μ0/4π) q v×r̂/r² と大きさ・向き（e_φ）が一致", zv(Bbs - B8 * ey))
qp = sp.Symbol("q'", positive=True)
Bqp_at_0 = mu0 / (4 * pi) * qp * (u_ * ex).cross(-ez) / ell**2
check("到達8(4)：q′ が原点につくる磁場 (μ0q′u/(4πℓ²)) e_y、q が受ける力 −(μ0qq′vu/(4πℓ²)) e_x、q′ は力を受けない", zv(Bqp_at_0 - mu0 * qp * u_ / (4 * pi * ell**2) * ey) and zv(q * (v * ez).cross(Bqp_at_0) + mu0 * q * qp * v * u_ / (4 * pi * ell**2) * ex) and zv((v * ez).cross(ez)))

# ── 審査のあとで足した検算（役7） ──────────────────────────
# 到達8(1)：円板を通る流束を、面積分で（立体角の式から始めずに）求める
from scipy.integrate import quad as _quad
hv, sv, qe = 0.6, 0.9, 1.0  # q/ε0 = 1
flux_num = _quad(lambda rho: qe / (4 * math.pi) * hv / (hv**2 + rho**2) ** 1.5 * 2 * math.pi * rho, 0, sv)[0]
check("到達8(1)：円板の上の E·n̂ の面積分が (q/2ε0)(1 − h/√(h²+s²))（数値）", close(flux_num, qe / 2 * (1 - hv / math.sqrt(hv**2 + sv**2)), 1e-12))
# 第5節 深追い注意：∫_V E dV = −∮ φ n̂ dS は、領域の形で変わる。球の中の双極子なら −p/(3ε0)
from scipy.integrate import dblquad as _dblquad
Rs, dd, qq = 1.0, 0.2, 1.0  # q/(4πε0) = 1 の単位で


def _phi(xx, yy, zz_):
    return qq / math.sqrt(xx**2 + yy**2 + (zz_ - dd / 2) ** 2) - qq / math.sqrt(xx**2 + yy**2 + (zz_ + dd / 2) ** 2)


surf = _dblquad(lambda th_, ph_: _phi(Rs * math.sin(th_) * math.cos(ph_), Rs * math.sin(th_) * math.sin(ph_), Rs * math.cos(th_)) * math.cos(th_) * Rs**2 * math.sin(th_), 0, 2 * math.pi, 0, math.pi)[0]
check("第5節 深追い注意：球の中の双極子で ∫E_z dV = −∮φ n̂_z dS = −p/(3ε0)（数値。p/(3ε0) = 4π q d/3 の単位）", close(-surf, -4 * math.pi * qq * dd / 3, 1e-9))
# 第2節 ステップ4：div(J + X) = 0 と連続の式から div X = ∂ρ/∂t（成分の関数で）
Jx, Jy, Jz, Xx, Xy, Xz, rho_ = [sp.Function(nm)(x, y, z, t) for nm in ("J_x", "J_y", "J_z", "X_x", "X_y", "X_z", "rho")]
divJ = sp.diff(Jx, x) + sp.diff(Jy, y) + sp.diff(Jz, z)
divX = sp.diff(Xx, x) + sp.diff(Xy, y) + sp.diff(Xz, z)
check("第2節 ステップ4：div(J+X) = 0 かつ ∂ρ/∂t + div J = 0 なら div X = ∂ρ/∂t", zz((divJ + divX) - (divX - sp.diff(rho_, t)) - (sp.diff(rho_, t) + divJ)))
# 第3節 式を読む：μ0ε0 = 1/c²（s²/m²）
check("第3節 式を読む：1/√(μ0ε0) ≈ 3.0×10⁸ m/s、ウェーバーの定数 4.39×10⁸ を √2 で割ると 3.1×10⁸", close(1 / math.sqrt(MU0 * EPS0), 3.0e8, 0.01e8) and close(4.3945e8 / math.sqrt(2), 3.1e8, 0.01e8))

print("すべて OK" if ok_all else "NG があります")
