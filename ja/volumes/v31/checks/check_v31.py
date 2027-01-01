#!/usr/bin/env python3
"""第31巻「電磁気学の共変形式」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v31/checks/check_v31.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

ok_all = True
C = 2.998e8


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def zero(expr):
    return sp.simplify(expr) == 0


eta = sp.diag(-1, 1, 1, 1)
c = sp.symbols("c", positive=True)


def boost(b):
    g = 1 / sp.sqrt(1 - b**2)
    return sp.Matrix([[g, -g * b, 0, 0], [-g * b, g, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])


def nboost(b):
    g = 1 / math.sqrt(1 - b * b)
    return np.array([[g, -g * b, 0, 0], [-g * b, g, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])


def dot(a, b):
    return -a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3]


# ── 第1節 ─────────────────────────────────────────────
rho0, u = sp.symbols("rho0 u", positive=True)
gu = 1 / sp.sqrt(1 - u**2 / c**2)
J = rho0 * sp.Matrix([gu * c, gu * u, 0, 0])
check("1 ステップ1：(cρ, J) = ρ₀ γ_u (c, u)、J_μJ^μ = −(cρ₀)²", zero((J.T * eta * J)[0] + (c * rho0) ** 2))
rp, be = sp.symbols("rho_p beta", positive=True)
Jw = sp.Matrix([0, -rp * be * c, 0, 0])  # 導線の系：J_x = −ρ₊u、u = βc
Jp = boost(be) * Jw
check("1 例題：電子の系で cρ' = γβρ₊u、ρ' = γρ₊u²/c² > 0", zero(Jp[0] - (1 / sp.sqrt(1 - be**2)) * be * rp * be * c))
# ステップ2：連鎖律で ∂/∂(ct')、∂/∂x' を確かめる（具体的な関数で）
T, X, Tp, Xp = sp.symbols("T X Tp Xp", real=True)  # T = ct
f = sp.exp(sp.Rational(1, 3) * T) * sp.sin(2 * X + T) + T**2 * X**3
g_ = 1 / sp.sqrt(1 - be**2)
sub = {T: g_ * (Tp + be * Xp), X: g_ * (Xp + be * Tp)}
fp = f.subs(sub)
lhs0 = sp.diff(fp, Tp)
rhs0 = (g_ * (sp.diff(f, T) + be * sp.diff(f, X))).subs(sub)
lhs1 = sp.diff(fp, Xp)
rhs1 = (g_ * (sp.diff(f, X) + be * sp.diff(f, T))).subs(sub)
check("1 ステップ2：∂f/∂(ct') = γ(∂f/∂(ct) + β∂f/∂x)、∂f/∂x' = γ(∂f/∂x + β∂f/∂(ct))（具体的な関数）",
      zero(sp.simplify(lhs0 - rhs0).subs({be: sp.Rational(3, 5)})) and zero(sp.simplify(lhs1 - rhs1).subs({be: sp.Rational(3, 5)})))
check("1.1：ρ' = 1.25×10⁻⁶ C/m³、J'_x = −225 A/m²、J·J = −9.0×10⁴（両方の系）",
      rel(1.25 * 300, 375, 1e-12) and rel(-1.25 * 0.6 * 300, -225, 1e-12) and rel(-(375**2) + 225**2, -9.0e4, 1e-12))
xs = sp.symbols("x0:4", real=True)
xlow = [-xs[0], xs[1], xs[2], xs[3]]
xx = sum(xlow[i] * xs[i] for i in range(4))
check("1.2：∂_μ x^μ = 4、∂_μ(x_ν x^ν) = 2x_μ", sum(sp.diff(xs[i], xs[i]) for i in range(4)) == 4 and all(zero(sp.diff(xx, xs[i]) - 2 * xlow[i]) for i in range(4)))
I, ud = 2.0, 1.5e-4
check("1.3：ρ₊ ≈ 1.3×10¹⁰ C/m³（銅の自由電子と同じ程度）、λ₊ ≈ 1.3×10⁴ C/m、λ' ≈ Iu/c² ≈ 3.3×10⁻²¹ C/m",
      rel(2.0e6 / ud, 1.33e10, 0.01) and rel(8.5e28 * 1.602e-19, 1.36e10, 0.01) and rel(I / ud, 1.33e4, 0.01) and rel(I * ud / (3.0e8) ** 2, 3.3e-21, 0.02))

# ── 第2節 ─────────────────────────────────────────────
t, x, y, z = sp.symbols("t x y z", real=True)
q, eps0, V, k, w, A0 = sp.symbols("q epsilon_0 V k omega A_0", positive=True)
f2 = sp.Function("f")(t, x, y, z)
dlow = [sp.diff(f2, t) / c, sp.diff(f2, x), sp.diff(f2, y), sp.diff(f2, z)]
dup = [-dlow[0], dlow[1], dlow[2], dlow[3]]
box = sum(sp.diff(dup[0], t) / c if i == 0 else sp.diff(dup[i], [t, x, y, z][i]) for i in range(4))
check("2 ステップ1：∂_μ∂^μ = ∇² − (1/c²)∂²/∂t²", zero(box - (sp.diff(f2, x, 2) + sp.diff(f2, y, 2) + sp.diff(f2, z, 2) - sp.diff(f2, t, 2) / c**2)))
mu0s, rhos = sp.symbols("mu_0 rho", positive=True)
check("2 ステップ2：μ0ε0 = 1/c² のとき μ0c(cρ) = ρ/ε0（□(φ/c) = −μ0(cρ) が □φ = −ρ/ε0 と同じ）", zero((mu0s * c * (c * rhos)).subs(mu0s, 1 / (eps0 * c**2)) - rhos / eps0))
# ステップ3：止まった電荷のポテンシャルを変換したものが、ローレンツゲージの波動方程式（源のない点）と、ゲージ条件を満たす
be3 = V / c
g3 = 1 / sp.sqrt(1 - be3**2)
rp = sp.sqrt(g3**2 * (x - V * t) ** 2 + y**2 + z**2)
phi3 = g3 * q / (4 * sp.pi * eps0 * rp)
Ax3 = V / c**2 * phi3
gauge = sp.diff(Ax3, x) + sp.diff(phi3, t) / c**2
wave = sp.diff(phi3, x, 2) + sp.diff(phi3, y, 2) + sp.diff(phi3, z, 2) - sp.diff(phi3, t, 2) / c**2
pt = {x: sp.Rational(7, 10), y: sp.Rational(3, 10), z: -sp.Rational(1, 5), t: sp.Rational(1, 10**9), V: sp.Rational(3, 5) * 299792458, c: 299792458, q: 1, eps0: 1}
check("2 ステップ3：φ = γq/(4πε0√(γ²(x−Vt)² + y² + z²))、A = (V/c²)φ はゲージ条件と □φ = 0（電荷の外の1点）を満たす",
      abs(float(gauge.subs(pt))) < 1e-12 and abs(float(wave.subs(pt))) < 1e-6)
lw = q / (4 * sp.pi * eps0 * sp.sqrt((x - V * t) ** 2 + (1 - V**2 / c**2) * (y**2 + z**2)))
check("2 手が止まりやすいところ：等速の電荷のリエナール-ヴィーヒェルトの形 q/(4πε0√((x−Vt)² + (1−β²)(y²+z²))) と同じ", abs(float((phi3 - lw).subs(pt))) < 1e-12)
check("2 例題：前 1.0 m で 9.0 V、横 1.0 m で 11.25 ≈ 11 V", rel(1.25 * 9.0 / (1.25 * 1.0), 9.0, 1e-12) and rel(1.25 * 9.0, 11.25, 1e-12))
Ay = A0 * sp.cos(k * z - w * t)
E22 = -sp.Matrix([0, sp.diff(Ay, t), 0])
B22 = sp.Matrix([-sp.diff(Ay, z), 0, 0])
check("2.2：□A_y = 0 は ω = ck、E = −A0ω sin(kz − ωt) e_y、B = A0k sin(kz − ωt) e_x、E×B ∝ +e_z",
      zero((sp.diff(Ay, z, 2) - sp.diff(Ay, t, 2) / c**2).subs(w, c * k)) and zero(E22[1] + A0 * w * sp.sin(k * z - w * t)) and zero(B22[0] - A0 * k * sp.sin(k * z - w * t))
      and zero(sp.simplify(E22.cross(B22)[2] - A0**2 * w * k * sp.sin(k * z - w * t) ** 2)))
check("2.3：A_x = 0.60 × 11.25 / 3.0e8 ≈ 2.3×10⁻⁸ T·m、β → 0 でクーロン", rel(0.6 * 11.25 / 3.0e8, 2.3e-8, 0.03) and zero(sp.limit(phi3, V, 0) - q / (4 * sp.pi * eps0 * sp.sqrt(x**2 + y**2 + z**2))))

# ── 第3節 ─────────────────────────────────────────────
phi_f = sp.Function("phi")(t, x, y, z)
Axf, Ayf, Azf = [sp.Function(n)(t, x, y, z) for n in ("A_x", "A_y", "A_z")]
Aup = [phi_f / c, Axf, Ayf, Azf]
dU = [lambda f: -sp.diff(f, t) / c, lambda f: sp.diff(f, x), lambda f: sp.diff(f, y), lambda f: sp.diff(f, z)]
F = sp.Matrix(4, 4, lambda m, n: dU[m](Aup[n]) - dU[n](Aup[m]))
Ef = [-sp.diff(phi_f, v) - sp.diff(Af, t) for v, Af in zip((x, y, z), (Axf, Ayf, Azf))]
Bf = [sp.diff(Azf, y) - sp.diff(Ayf, z), sp.diff(Axf, z) - sp.diff(Azf, x), sp.diff(Ayf, x) - sp.diff(Axf, y)]
Fexp = sp.Matrix([[0, Ef[0] / c, Ef[1] / c, Ef[2] / c], [-Ef[0] / c, 0, Bf[2], -Bf[1]], [-Ef[1] / c, -Bf[2], 0, Bf[0]], [-Ef[2] / c, Bf[1], -Bf[0], 0]])
check("3 定義：F^{μν} = ∂^μA^ν − ∂^νA^μ の16成分が E/c と B の行列になる", all(zero(v) for v in (F - Fexp)))
chi = sp.Function("chi")(t, x, y, z)
Ag = [Aup[i] + dU[i](chi) for i in range(4)]
Fg = sp.Matrix(4, 4, lambda m, n: dU[m](Ag[n]) - dU[n](Ag[m]))
check("3 ステップ1：ゲージ変換 A^μ → A^μ + ∂^μχ で F^{μν} は変わらない", all(zero(v) for v in (Fg - F)))
eta = sp.diag(-1, 1, 1, 1)
Flow = eta * F * eta
dL = [lambda f: sp.diff(f, t) / c, lambda f: sp.diff(f, x), lambda f: sp.diff(f, y), lambda f: sp.diff(f, z)]
Alow = [-phi_f / c, Axf, Ayf, Azf]
Flow2 = sp.Matrix(4, 4, lambda m, n: dL[m](Alow[n]) - dL[n](Alow[m]))
check("3.1：F_{μν} = ηFη で F_{0i} = −E_i/c、F_{ij} = F^{ij}、かつ ∂_μA_ν − ∂_νA_μ と同じ",
      all(zero(Flow[0, i] + Ef[i - 1] / c) for i in (1, 2, 3)) and all(zero(Flow[i, j] - F[i, j]) for i in (1, 2, 3) for j in (1, 2, 3)) and all(zero(v) for v in (Flow2 - Flow)))
Ex, Ey, Ez, Bx, By, Bz, ux, uy, uz, qq = sp.symbols("E_x E_y E_z B_x B_y B_z u_x u_y u_z q")
Fn = sp.Matrix([[0, Ex / c, Ey / c, Ez / c], [-Ex / c, 0, Bz, -By], [-Ey / c, -Bz, 0, Bx], [-Ez / c, By, -Bx, 0]])
gu = sp.Symbol("gamma_u", positive=True)
Ulow = sp.Matrix([-gu * c, gu * ux, gu * uy, gu * uz])
K = qq * Fn * Ulow
Fl = qq * (sp.Matrix([Ex, Ey, Ez]) + sp.Matrix([ux, uy, uz]).cross(sp.Matrix([Bx, By, Bz])))
check("3 ステップ3：K^μ = qF^{μν}U_ν = γ_u(F·u/c, F)、F = q(E + u×B)",
      zero(K[0] - gu * Fl.dot(sp.Matrix([ux, uy, uz])) / c) and all(zero(K[i] - gu * Fl[i - 1]) for i in (1, 2, 3)))
check("3 例題：K² = qγ_u(E_y − uB_z)、u = 1.5e3/1.0e-5 = 1.5×10⁸ m/s", zero(K[2].subs({Ex: 0, Ez: 0, Bx: 0, By: 0, uy: 0, uz: 0}) - qq * gu * (Ey - ux * Bz)) and rel(1.5e3 / 1.0e-5, 1.5e8, 1e-12))
B0 = sp.Symbol("B", positive=True)
def Fstatic(A):
    return sp.Matrix(4, 4, lambda m, n: dU[m](A[n]) - dU[n](A[m]))
FA = Fstatic([0, -B0 * y / 2, B0 * x / 2, 0]); FAp = Fstatic([0, 0, B0 * x, 0])
target = sp.zeros(4, 4); target[1, 2] = B0; target[2, 1] = -B0
chi32 = B0 * x * y / 2
check("3.2：どちらも F^{12} = B だけ、χ = Bxy/2 で結ばれる", FA == target and FAp == target and all(zero(dU[i](chi32) - [0, B0 * y / 2, B0 * x / 2, 0][i]) for i in range(4)))
check("3.3：F_y = 1.6e-19 × (1500 − 1000) = 8.0×10⁻¹⁷ N、K⁰ = 0",
      rel(1.6e-19 * (1.5e3 - 1.0e8 * 1.0e-5), 8.0e-17, 1e-12) and zero(K[0].subs({Ex: 0, Ez: 0, Bx: 0, By: 0, uy: 0, uz: 0})))

# ── 第4節 ─────────────────────────────────────────────
from sympy.combinatorics import Permutation
import itertools
def eps4(*idx):
    if len(set(idx)) < 4:
        return 0
    return 1 if Permutation(list(idx)).is_even else -1
def inv_sign(idx):
    n = sum(1 for i in range(4) for j in range(i + 1, 4) if idx[i] > idx[j])
    return 1 if n % 2 == 0 else -1
check("4 式を読む：「大きい数が前にある組」の偶奇は ε と同じ（24通りすべて）、ε^{1230} = −1",
      all(eps4(*pm) == inv_sign(pm) for pm in itertools.permutations(range(4))) and eps4(1, 2, 3, 0) == -1)
# ステップ1：∂_νF^{μν}
Ffull = F  # 第3節の F^{μν}（φ, A の関数）
dlow4 = [lambda f: sp.diff(f, t) / c, lambda f: sp.diff(f, x), lambda f: sp.diff(f, y), lambda f: sp.diff(f, z)]
divF = [sum(dlow4[n](Ffull[m, n]) for n in range(4)) for m in range(4)]
divE = sum(sp.diff(Ef[i], v) for i, v in enumerate((x, y, z)))
rotB = [sp.diff(Bf[2], y) - sp.diff(Bf[1], z), sp.diff(Bf[0], z) - sp.diff(Bf[2], x), sp.diff(Bf[1], x) - sp.diff(Bf[0], y)]
check("4 ステップ1：∂_νF^{0ν} = div E / c、∂_νF^{iν} = −(1/c²)∂E_i/∂t + (rot B)_i",
      zero(divF[0] - divE / c) and all(zero(divF[i] - (-sp.diff(Ef[i - 1], t) / c**2 + rotB[i - 1])) for i in (1, 2, 3)))
check("4 ステップ1：μ0c² = 1/ε0 から (1/c)div E = μ0cρ ⇔ div E = ρ/ε0", zero((mu0s * c * c * rhos).subs(mu0s, 1 / (eps0 * c**2)) - rhos / eps0))
# ステップ2：ε の不変性
gs, bs, th = sp.symbols("gamma beta theta", real=True)
Lb = sp.Matrix([[gs, -gs * bs, 0, 0], [-gs * bs, gs, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
Rz = sp.Matrix([[1, 0, 0, 0], [0, sp.cos(th), sp.sin(th), 0], [0, -sp.sin(th), sp.cos(th), 0], [0, 0, 0, 1]])
def Teps(L, idx):
    mu, nu, rh, sg = idx
    return sp.expand(sum(L[mu, a] * L[nu, b] * L[rh, k] * L[sg, l] * eps4(a, b, k, l) for a, b, k, l in itertools.permutations(range(4))))
gsub = {gs: 1 / sp.sqrt(1 - bs**2)}
okb = all(zero(Teps(Lb, idx).subs(gsub) - eps4(*idx)) for idx in itertools.product(range(4), repeat=4) if len(set(idx)) == 4 or idx in [(0, 0, 2, 3)])
okr = all(zero(sp.trigsimp(Teps(Rz, idx)) - eps4(*idx)) for idx in itertools.permutations(range(4)))
check("4 ステップ2：x のブーストと z 軸の回転で ΛΛΛΛε = ε（T^{0123} = γ² − γ²β² = 1）", okb and okr and zero((gs**2 - (gs * bs) ** 2).subs(gsub) - 1))
# ステップ3・定義：双対テンソル
Fl_n = eta * Fn * eta
Fd = sp.Matrix(4, 4, lambda m, n: sp.Rational(1, 2) * sum(eps4(m, n, r, g) * Fl_n[r, g] for r in range(4) for g in range(4)))
Fd_exp = sp.Matrix([[0, Bx, By, Bz], [-Bx, 0, -Ez / c, Ey / c], [-By, Ez / c, 0, -Ex / c], [-Bz, -Ey / c, Ex / c, 0]])
check("4 定義：F̃^{μν} = ½ε^{μνρσ}F_{ρσ} の行列（F̃^{01} = B_x、F̃^{12} = −E_z/c、F̃^{23} = −E_x/c）", all(zero(v) for v in (Fd - Fd_exp)) and eps4(1, 2, 0, 3) == 1 and eps4(1, 2, 3, 0) == -1)
check("4 ステップ3：F̃ は F の E/c → B、B → −E/c の置きかえ", all(zero(v) for v in (Fd - Fn.subs({Ex: c * Bx, Ey: c * By, Ez: c * Bz, Bx: -Ex / c, By: -Ey / c, Bz: -Ez / c}, simultaneous=True))))
# ステップ4・5：φ, A で書いた場で
Flow_f = eta * Ffull * eta
Fd_f = sp.Matrix(4, 4, lambda m, n: sp.Rational(1, 2) * sum(eps4(m, n, r, g) * Flow_f[r, g] for r in range(4) for g in range(4)))
divFd = [sum(dlow4[m](Fd_f[m, n]) for m in range(4)) for n in range(4)]
rotE = [sp.diff(Ef[2], y) - sp.diff(Ef[1], z), sp.diff(Ef[0], z) - sp.diff(Ef[2], x), sp.diff(Ef[1], x) - sp.diff(Ef[0], y)]
Eg = [sp.Function(n)(t, x, y, z) for n in ("E_x", "E_y", "E_z")]
Bg = [sp.Function(n)(t, x, y, z) for n in ("B_x", "B_y", "B_z")]
Fg_up = sp.Matrix([[0, Eg[0] / c, Eg[1] / c, Eg[2] / c], [-Eg[0] / c, 0, Bg[2], -Bg[1]], [-Eg[1] / c, -Bg[2], 0, Bg[0]], [-Eg[2] / c, Bg[1], -Bg[0], 0]])
Fg_low = eta * Fg_up * eta
Fdg = sp.Matrix(4, 4, lambda m, n: sp.Rational(1, 2) * sum(eps4(m, n, r, g) * Fg_low[r, g] for r in range(4) for g in range(4)))
divFdg = [sum(dlow4[m](Fdg[m, n]) for m in range(4)) for n in range(4)]
divBg = sum(sp.diff(Bg[i], v) for i, v in enumerate((x, y, z)))
rotEg = [sp.diff(Eg[2], y) - sp.diff(Eg[1], z), sp.diff(Eg[0], z) - sp.diff(Eg[2], x), sp.diff(Eg[1], x) - sp.diff(Eg[0], y)]
check("4 ステップ4：一般の E, B で ∂_μF̃^{μ0} = −div B、∂_μF̃^{μi} = (1/c)(∂B_i/∂t + (rot E)_i)",
      zero(divFdg[0] + divBg) and all(zero(divFdg[i] - (sp.diff(Bg[i - 1], t) + rotEg[i - 1]) / c) for i in (1, 2, 3)))
check("4 ステップ5：ポテンシャルで書いた場では ∂_μF̃^{μν} = 0（4成分）", all(zero(v) for v in divFd))
Alow_e = [-phi_f / c, Axf, Ayf, Azf]
Fd_eps = sp.Matrix(4, 4, lambda m, n: sum(eps4(m, n, r, g) * dlow4[r](Alow_e[g]) for r in range(4) for g in range(4)))
check("4 ステップ5：F̃^{μν} = ε^{μνρσ}∂_ρA_σ", all(zero(v) for v in (Fd_eps - Fd_f)))
check("4 式を読む：∂_μ∂_νF^{μν} = 0、∂_νF^{μν} = ∂^μ(∂_νA^ν) − □A^μ",
      zero(sum(dlow4[m](dlow4[n](Ffull[m, n])) for m in range(4) for n in range(4)))
      and all(zero(divF[m] - (dU[m](sum(dlow4[n](Aup[n]) for n in range(4))) - sum(dlow4[n](dU[n](Aup[m])) for n in range(4)))) for m in range(4)))
# 例題：コンデンサー
Edot, bb = sp.symbols("Edot b")
E0c = sp.Symbol("E_0")
Ecap = [0, 0, E0c + Edot * t]; Bcap = [-bb * y, bb * x, 0]
Fcap = sp.Matrix([[0, Ecap[0] / c, Ecap[1] / c, Ecap[2] / c], [-Ecap[0] / c, 0, Bcap[2], -Bcap[1]], [-Ecap[1] / c, -Bcap[2], 0, Bcap[0]], [-Ecap[2] / c, Bcap[1], -Bcap[0], 0]])
divcap = [sp.simplify(sum(dlow4[n](Fcap[m, n]) for n in range(4))) for m in range(4)]
Fdcap = sp.Matrix([[0, Bcap[0], Bcap[1], Bcap[2]], [-Bcap[0], 0, -Ecap[2] / c, Ecap[1] / c], [-Bcap[1], Ecap[2] / c, 0, -Ecap[0] / c], [-Bcap[2], -Ecap[1] / c, Ecap[0] / c, 0]])
divdcap = [sp.simplify(sum(dlow4[m](Fdcap[m, n]) for m in range(4))) for n in range(4)]
check("4 例題：∂_νF^{3ν} = −Ė/c² + 2b（ほかの成分と2つ目の式は0）、b = Ė/(2c²)、r = 5 cm で 2.8×10⁻⁷ T",
      zero(divcap[3] - (-Edot / c**2 + 2 * bb)) and all(zero(divcap[i]) for i in (0, 1, 2)) and all(zero(v) for v in divdcap)
      and rel(5.0e-2 * 1.0e12 / (2 * (3.0e8) ** 2), 2.8e-7, 0.01))
# 確認問題
check("4.1：ε^{1032} = +1、ε^{3012} = −1、ε^{2130} = +1、0 でないものは 24 個、ε^{2301} = +1、ε^{2310} = −1",
      eps4(1, 0, 3, 2) == 1 and eps4(3, 0, 1, 2) == -1 and eps4(2, 1, 3, 0) == 1 and sum(1 for idx in itertools.product(range(4), repeat=4) if eps4(*idx) != 0) == 24
      and eps4(2, 3, 0, 1) == 1 and eps4(2, 3, 1, 0) == -1 and zero(Fd[2, 3] + Ex / c))
G = lambda l, m, n: dlow4[l](Flow_f[m, n]) + dlow4[m](Flow_f[n, l]) + dlow4[n](Flow_f[l, m])
check("4.2：G_{λμν} = 0（全成分）、G_{123} = div B、G_{012} = (1/c)(∂B_z/∂t + (rot E)_z)",
      all(zero(G(l, m, n)) for l in range(4) for m in range(4) for n in range(4))
      and zero((dlow4[1](Fn[2, 3]) + dlow4[2](Fn[3, 1]) + dlow4[3](Fn[1, 2])).subs({Bx: Bf[0], By: Bf[1], Bz: Bf[2]}) - sum(sp.diff(Bf[i], v) for i, v in enumerate((x, y, z))))
      and zero(dlow4[0](Fg_low[1, 2]) + dlow4[1](Fg_low[2, 0]) + dlow4[2](Fg_low[0, 1]) - (sp.diff(Bg[2], t) + rotEg[2]) / c))
Ew = [0, A0 * sp.cos(k * z - w * t), 0]
B0w = sp.Symbol("B_0")
Bw = [B0w * sp.cos(k * z - w * t), 0, 0]
Fw = sp.Matrix([[0, Ew[0] / c, Ew[1] / c, Ew[2] / c], [-Ew[0] / c, 0, Bw[2], -Bw[1]], [-Ew[1] / c, -Bw[2], 0, Bw[0]], [-Ew[2] / c, Bw[1], -Bw[0], 0]])
Fdw = sp.Matrix([[0, Bw[0], Bw[1], Bw[2]], [-Bw[0], 0, -Ew[2] / c, Ew[1] / c], [-Bw[1], Ew[2] / c, 0, -Ew[0] / c], [-Bw[2], -Ew[1] / c, Ew[0] / c, 0]])
e1 = sp.simplify(sum(dlow4[n](Fw[2, n]) for n in range(4)))
e2 = sp.simplify(sum(dlow4[m](Fdw[m, 1]) for m in range(4)))
sol = sp.solve([e1.subs(sp.sin(k * z - w * t), 1), e2.subs(sp.sin(k * z - w * t), 1)], [B0w, w], dict=True)
okw = any(zero(sd[w] - c * k) and zero(sd[B0w] + A0 / c) for sd in sol)
allw = all(zero(sp.simplify(sum(dlow4[n](Fw[m, n]) for n in range(4)).subs({w: c * k, B0w: -A0 / c}))) for m in range(4)) and all(zero(sp.simplify(sum(dlow4[m](Fdw[m, n]) for m in range(4)).subs({w: c * k, B0w: -A0 / c}))) for n in range(4))
check("4.3：ω = ck、B0 = −E0/c（このとき8本すべて成り立つ）、E0 = 30 V/m で B0 = −1.0×10⁻⁷ T", okw and allw and rel(30 / 3.0e8, 1.0e-7, 1e-12))

# ── 第5節 ─────────────────────────────────────────────
Vs = sp.Symbol("V", positive=True)
bt = Vs / c; gm = 1 / sp.sqrt(1 - bt**2)
Lx = sp.Matrix([[gm, -gm * bt, 0, 0], [-gm * bt, gm, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
Fp = Lx * Fn * Lx.T
Ep = [c * Fp[0, 1], c * Fp[0, 2], c * Fp[0, 3]]; Bp = [Fp[2, 3], Fp[3, 1], Fp[1, 2]]
check("5 法則：F' = ΛFΛᵀ から E'_x = E_x、E'_y = γ(E_y − VB_z)、E'_z = γ(E_z + VB_y)、B'_x = B_x、B'_y = γ(B_y + VE_z/c²)、B'_z = γ(B_z − VE_y/c²)",
      zero(Ep[0] - Ex) and zero(Ep[1] - gm * (Ey - Vs * Bz)) and zero(Ep[2] - gm * (Ez + Vs * By))
      and zero(Bp[0] - Bx) and zero(Bp[1] - gm * (By + Vs * Ez / c**2)) and zero(Bp[2] - gm * (Bz - Vs * Ey / c**2)))
Vv = sp.Matrix([Vs, 0, 0]); Ev = sp.Matrix([Ex, Ey, Ez]); Bv = sp.Matrix([Bx, By, Bz])
EpV = Ev + Vv.cross(Bv); BpV = Bv - Vv.cross(Ev) / c**2
check("5 法則：ベクトルの形 E'_⊥ = γ(E + V×B)_⊥、B'_⊥ = γ(B − V×E/c²)_⊥ が成分の式と同じ",
      zero(Ep[1] - gm * EpV[1]) and zero(Ep[2] - gm * EpV[2]) and zero(Bp[1] - gm * BpV[1]) and zero(Bp[2] - gm * BpV[2]))
check("5 ステップ1：F'^{01} = (γ² − γ²β²)F^{01} = F^{01}", zero(sp.simplify(gm**2 - gm**2 * bt**2) - 1))
mu0v, eps0v, cv = 4 * sp.pi * 1e-7, 8.854e-12, 3.0e8
Bw_ex = float(mu0v * 2.0 / (2 * sp.pi * 1.0e-2))
lam = 2.0 * 1.5e-4 / cv**2
check("5 例題：B = 4.0×10⁻⁵ T、E' = uB = 6.0×10⁻⁹ V/m、λ'/(2πε0 r) ≈ 6.0×10⁻⁹ V/m（λ' = Iu/c²）",
      rel(Bw_ex, 4.0e-5, 1e-9) and rel(1.5e-4 * Bw_ex, 6.0e-9, 1e-9) and rel(lam / (2 * float(sp.pi) * eps0v * 1.0e-2), 6.0e-9, 0.01))
Iq, uq, rq = sp.symbols("I u r", positive=True)
check("5 例題：γIu/(2πε0c²r) = γu μ0I/(2πr)（μ0 = 1/(ε0c²)）", zero((Iq * uq / (2 * sp.pi * eps0 * c**2 * rq)) - uq * (1 / (eps0 * c**2)) * Iq / (2 * sp.pi * rq)))
# 例題の向き：電流 −x、点 (0, r, 0) で B は −z、力は +y、E'_y > 0
Ivec = sp.Matrix([-1, 0, 0]); shat = sp.Matrix([0, 1, 0])
Bdir = Ivec.cross(shat)
Fdir = sp.Matrix([1, 0, 0]).cross(Bdir)
check("5 例題の向き：B は −z、q u×B は +y（遠ざかる）、E'_y = γ(0 − u(−B)) > 0", list(Bdir) == [0, 0, -1] and list(Fdir) == [0, 1, 0])
FlowN = eta * Fn * eta
inv1 = sum(FlowN[m, n] * Fn[m, n] for m in range(4) for n in range(4))
inv2 = sum(FlowN[m, n] * Fd[m, n] for m in range(4) for n in range(4))
check("5 ステップ2：F_{μν}F^{μν} = 2(B² − E²/c²)、F_{μν}F̃^{μν} = −(4/c)E·B",
      zero(inv1 - 2 * (Bx**2 + By**2 + Bz**2 - (Ex**2 + Ey**2 + Ez**2) / c**2)) and zero(inv2 + 4 / c * (Ex * Bx + Ey * By + Ez * Bz)))
Fpn = sp.simplify(Fp)
EpB = sum(Ep[i] * Bp[i] for i in range(3)); BBp = sum(b**2 for b in Bp) - sum(e**2 for e in Ep) / c**2
check("5 定義：B² − E²/c² と E·B はブーストで変わらない", zero(EpB - (Ex * Bx + Ey * By + Ez * Bz)) and zero(BBp - (Bx**2 + By**2 + Bz**2 - (Ex**2 + Ey**2 + Ez**2) / c**2)))
g3 = 1 / (1 - 0.25) ** 0.5
check("5 ステップ3：V = 1.5e3/1.0e-5 = 1.5×10⁸ m/s、γ = 2/√3 ≈ 1.15、B'_z = B_z/γ ≈ 8.7×10⁻⁶ T、B'² = B² − E²/c²",
      rel(1.5e3 / 1.0e-5, 1.5e8, 1e-12) and rel(g3, 1.15, 0.005) and rel(1.0e-5 / g3, 8.7e-6, 0.01)
      and rel((1.0e-5 / g3) ** 2, (1.0e-5) ** 2 - (1.5e3 / 3.0e8) ** 2, 1e-9) and rel(g3 * (1.0e-5 - 1.5e8 * 1.5e3 / 9e16), 1.0e-5 / g3, 1e-9))
# 確認問題
g51 = 5 / 3
E51 = -g51 * 0.8 * 3.0e8 * 0.5; B51 = g51 * 0.5
check("5.1：E'_y = −2.0×10⁸ V/m、B'_z ≈ 0.83 T、B'² − E'²/c² = 0.25 T²",
      rel(E51, -2.0e8, 1e-9) and rel(B51, 0.83, 0.005) and rel(B51**2 - (E51 / 3.0e8) ** 2, 0.25, 1e-9) and rel(1 / (1 - 0.64) ** 0.5, 5 / 3, 1e-12))
check("5.2：E'_yB'_y + E'_zB'_z = γ²(1 − V²/c²)(E_yB_y + E_zB_z) = E_yB_y + E_zB_z", zero(Ep[1] * Bp[1] + Ep[2] * Bp[2] - (Ey * By + Ez * Bz)))
E0s = sp.Symbol("E_0", positive=True)
Lz = sp.Matrix([[gm, 0, 0, -gm * bt], [0, 1, 0, 0], [0, 0, 1, 0], [-gm * bt, 0, 0, gm]])
F53 = Fn.subs({Ex: E0s, Ey: 0, Ez: 0, Bx: 0, By: E0s / (2 * c), Bz: 0})
F53p = (Lz * F53 * Lz.T).subs(Vs, c / 2)
E53 = [sp.simplify(c * F53p[0, i]) for i in (1, 2, 3)]; B53 = [sp.simplify(F53p[2, 3]), sp.simplify(F53p[3, 1]), sp.simplify(F53p[1, 2])]
check("5.3：B² − E²/c² = −(3/4)E0²/c²、z の向き c/2 で E' = (√3/2)E0 e_x、B' = 0",
      zero((E0s / (2 * c)) ** 2 - E0s**2 / c**2 + sp.Rational(3, 4) * E0s**2 / c**2) and zero(E53[0] - sp.sqrt(3) / 2 * E0s) and zero(E53[1]) and zero(E53[2]) and all(zero(b) for b in B53))

# ── 第6節 ─────────────────────────────────────────────
qs = sp.Symbol("q", positive=True)
Xs = x - Vs * t
rp6 = sp.sqrt(gm**2 * Xs**2 + y**2 + z**2)
Ep6 = qs / (4 * sp.pi * eps0) * sp.Matrix([gm * Xs, y, z]) / rp6**3   # S′ の電場を S の座標で書いたもの
E6 = sp.Matrix([Ep6[0], gm * Ep6[1], gm * Ep6[2]])
B6 = sp.Matrix([0, -gm * Vs / c**2 * Ep6[2], gm * Vs / c**2 * Ep6[1]])
E6exp = gm * qs / (4 * sp.pi * eps0) * sp.Matrix([Xs, y, z]) / rp6**3
check("6 ステップ1：E = γq(x − Vt, y, z)/(4πε0 r′³)、B = V×E/c²",
      all(zero(v) for v in (E6 - E6exp)) and all(zero(v) for v in (B6 - sp.Matrix([Vs, 0, 0]).cross(E6) / c**2)))
# 変換の式（V → −V、B′ = 0）で戻したものと一致することも確かめる
Fsp = Fn.subs({Ex: Ep6[0], Ey: Ep6[1], Ez: Ep6[2], Bx: 0, By: 0, Bz: 0})
Linv = Lx.subs(Vs, -Vs)
Fs = Linv * Fsp * Linv.T
check("6 ステップ1：F = Λ(−V) F′ Λ(−V)ᵀ からも同じ E、B", all(zero(c * Fs[0, i + 1] - E6[i]) for i in range(3)) and zero(Fs[2, 3] - B6[0]) and zero(Fs[3, 1] - B6[1]) and zero(Fs[1, 2] - B6[2]))
Rr, thr = sp.symbols("R theta", positive=True)
Emag = sp.sqrt(sum(v**2 for v in E6exp))
Esub = Emag.subs({x: Rr * sp.cos(thr) + Vs * t, y: Rr * sp.sin(thr), z: 0})
Edef = qs / (4 * sp.pi * eps0) * (1 - bt**2) / (Rr**2 * (1 - bt**2 * sp.sin(thr) ** 2) ** sp.Rational(3, 2))
pts6 = [{Rr: 1.3, thr: 0.4, Vs: 0.7 * 299792458, c: 299792458, qs: 1, eps0: 1, t: 0.0}, {Rr: 0.5, thr: 1.9, Vs: 0.2 * 299792458, c: 299792458, qs: 1, eps0: 1, t: 0.0}]
check("6 ステップ2・定義：r′² = γ²R²(1 − β²sin²θ)、E = q(1 − β²)/(4πε0R²(1 − β²sin²θ)^{3/2})",
      zero(sp.simplify((gm**2 * (Rr * sp.cos(thr)) ** 2 + (Rr * sp.sin(thr)) ** 2) - gm**2 * Rr**2 * (1 - bt**2 * sp.sin(thr) ** 2)))
      and all(abs(float((Esub - Edef).subs(pp))) < 1e-9 * abs(float(Edef.subs(pp))) for pp in pts6))
check("6 式を読む：θ = 0 で 1/γ² 倍、θ = 90° で γ 倍", zero(sp.simplify((Edef.subs(thr, 0) * Rr**2 * 4 * sp.pi * eps0 / qs) - 1 / gm**2)) and zero(sp.simplify((Edef.subs(thr, sp.pi / 2) * Rr**2 * 4 * sp.pi * eps0 / qs) - gm)))
# 例題
g99 = 1 / (1 - 0.99**2) ** 0.5
s_half = (2 ** (2 / 3) - 1) ** 0.5
check("6 例題：γ ≈ 7.09、E_max ≈ 1.0×10⁻² V/m、半分になる |γVt/b| = 0.766、Δt = 1.53b/(γV) ≈ 7.3×10⁻¹³ s",
      rel(g99, 7.09, 0.002) and rel(g99 * 1.44e-9 / 1.0e-6, 1.0e-2, 0.03) and rel(s_half, 0.766, 0.001) and rel(1.53e-3 / (g99 * 0.99 * 3.0e8), 7.3e-13, 0.01)
      and rel(2 * s_half, 1.53, 0.002))
check("6 例題：e/(4πε0) = 1.6e-19 × 8.99e9 ≈ 1.44×10⁻⁹ V·m", rel(1.6e-19 * 8.988e9, 1.44e-9, 0.002))
# ステップ3・4：遅れた時刻
Xr, rho, tau = sp.symbols("X rho tau", real=True)
quad = (c**2 - Vs**2) * tau**2 - 2 * Xr * Vs * tau - (Xr**2 + rho**2)
tau_sol = (Xr * Vs + c * sp.sqrt(Xr**2 + (1 - bt**2) * rho**2)) / (c**2 - Vs**2)
check("6 ステップ3：c²τ² = (X + Vτ)² + ρ² の正の解 τ = (XV + c√(X² + (1 − β²)ρ²))/(c² − V²)",
      zero(sp.expand(c**2 * tau**2 - (Xr + Vs * tau) ** 2 - rho**2) - quad) and zero(sp.simplify(sp.expand(quad.subs(tau, tau_sol))))
      and zero(sp.simplify(Xr**2 * Vs**2 + (c**2 - Vs**2) * (Xr**2 + rho**2) - c**2 * (Xr**2 + (1 - bt**2) * rho**2))))
den = c * tau_sol - (Xr + Vs * tau_sol) * Vs / c
check("6 ステップ4：R − R·V/c = √(X² + (1 − β²)ρ²) = r′/γ", zero(sp.simplify(den - sp.sqrt(Xr**2 + (1 - bt**2) * rho**2)))
      and zero(sp.simplify((gm**2 * Xr**2 + rho**2) - gm**2 * (Xr**2 + (1 - bt**2) * rho**2))))
# 数値でも：遅れた時刻を数値で解いて LW と第2節の φ を比べる
import math
cc = 1.0; VV = 0.73; XX = -0.4; rr = 0.9; tt = 0.0
f_ret = lambda tr: cc * (tt - tr) - math.hypot(XX + VV * tt - VV * tr, rr)
lo, hi = -50.0, tt
for _ in range(200):
    mid = (lo + hi) / 2
    if f_ret(mid) > 0: lo = mid
    else: hi = mid
tr = (lo + hi) / 2
Rv = (XX + VV * tt - VV * tr, rr); Rm = math.hypot(*Rv)
gg = 1 / math.sqrt(1 - VV**2)
check("6 ステップ4（数値）：遅れた時刻を数値で解いた LW の φ と γq/(4πε0r′) が一致", abs(1 / (Rm - Rv[0] * VV / cc) - gg / math.sqrt(gg**2 * XX**2 + rr**2)) < 1e-9)
# 確認問題
check("6.1：前 9.0×0.64 = 5.76 ≈ 5.8 V/m、横 9.0×1.25 = 11.25 ≈ 11 V/m、B = 0.60×11.25/3.0e8 ≈ 2.3×10⁻⁸ T（+z）",
      rel(9.0 * 0.64, 5.8, 0.01) and rel(9.0 * 0.64 / 0.64**1.5, 11.25, 1e-9) and rel(0.6 * 11.25 / 3.0e8, 2.3e-8, 0.03) and list(sp.Matrix([1, 0, 0]).cross(sp.Matrix([0, 1, 0]))) == [0, 0, 1])
us = sp.Symbol("u", real=True); bb2 = sp.Symbol("b2", positive=True)
wexpr = 1 - bb2 + bb2 * us**2
check("6.2：d/du[u/√w] = (1 − β²)/w^{3/2}、積分は 2、流束 q/ε0",
      zero(sp.simplify(sp.diff(us / sp.sqrt(wexpr), us) - (1 - bb2) / wexpr ** sp.Rational(3, 2))) and zero(sp.simplify((us / sp.sqrt(wexpr)).subs(us, 1) - (us / sp.sqrt(wexpr)).subs(us, -1) - 2))
      and abs(float(sp.Integral(((1 - sp.Rational(49, 100)) / (1 - sp.Rational(49, 100) * sp.sin(thr) ** 2) ** sp.Rational(3, 2)) * sp.sin(thr), (thr, 0, sp.pi)).evalf()) - 2) < 1e-9)
phi6 = gm * qs / (4 * sp.pi * eps0 * rp6)
Ex63 = -sp.diff(phi6, x) - Vs / c**2 * sp.diff(phi6, t)
Ey63 = -sp.diff(phi6, y)
check("6.3：−∂φ/∂x − (V/c²)∂φ/∂t = γqX/(4πε0r′³)、−∂φ/∂y = γqy/(4πε0r′³)", zero(Ex63 - E6exp[0]) and zero(Ey63 - E6exp[1]))

# ── 第7節 ─────────────────────────────────────────────
m7, q7 = sp.symbols("m q", positive=True)
xs_, ys_, zs_, ts_ = sp.symbols("x_s y_s z_s t_s", real=True)
vx_, vy_, vz_, ax_, ay_, az_ = sp.symbols("v_x v_y v_z a_x a_y a_z", real=True)
pos = [xs_, ys_, zs_]; vel = [vx_, vy_, vz_]; acc = [ax_, ay_, az_]
phiF = sp.Function("phi")(xs_, ys_, zs_, ts_)
A_s = [sp.Function(n)(xs_, ys_, zs_, ts_) for n in ("A_x", "A_y", "A_z")]
def ddt(f):
    return sum(sp.diff(f, pos[j]) * vel[j] + sp.diff(f, vel[j]) * acc[j] for j in range(3)) + sp.diff(f, ts_)
E_s = [-sp.diff(phiF, v) - sp.diff(A_s[i], ts_) for i, v in enumerate(pos)]
B_s = [sp.diff(A_s[2], ys_) - sp.diff(A_s[1], zs_), sp.diff(A_s[0], zs_) - sp.diff(A_s[2], xs_), sp.diff(A_s[1], xs_) - sp.diff(A_s[0], ys_)]
lor = [E_s[0] + vel[1] * B_s[2] - vel[2] * B_s[1], E_s[1] + vel[2] * B_s[0] - vel[0] * B_s[2], E_s[2] + vel[0] * B_s[1] - vel[1] * B_s[0]]
L7 = m7 / 2 * sum(v**2 for v in vel) - q7 * phiF + q7 * sum(vel[i] * A_s[i] for i in range(3))
ok7 = all(zero(sp.expand(ddt(sp.diff(L7, vel[i])) - sp.diff(L7, pos[i]) - (m7 * acc[i] - q7 * lor[i]))) for i in range(3))
check("7 ステップ2：L = mv²/2 − qφ + qv·A のラグランジュ方程式は m r̈ = q(E + v×B)（3成分）", ok7)
h7 = sum(v * sp.diff(L7, v) for v in vel) - L7
check("7 式を読む：h = mv²/2 + qφ（A の項が消える）", zero(sp.expand(h7 - (m7 / 2 * sum(v**2 for v in vel) + q7 * phiF))))
chiF = sp.Function("chi")(xs_, ys_, zs_, ts_)
L7g = m7 / 2 * sum(v**2 for v in vel) - q7 * (phiF - sp.diff(chiF, ts_)) + q7 * sum(vel[i] * (A_s[i] + sp.diff(chiF, pos[i])) for i in range(3))
check("7 ステップ3：L′ = L + q dχ/dt", zero(sp.expand(L7g - L7 - q7 * ddt(chiF))))
gam7 = 1 / sp.sqrt(1 - sum(v**2 for v in vel) / c**2)
Lr = -m7 * c**2 / gam7 - q7 * phiF + q7 * sum(vel[i] * A_s[i] for i in range(3))
okr7 = all(zero(sp.simplify(ddt(sp.diff(Lr, vel[i])) - sp.diff(Lr, pos[i]) - (ddt(gam7 * m7 * vel[i]) - q7 * lor[i]))) for i in range(3))
check("7 ステップ5：相対論的な L のラグランジュ方程式は d(γmv)/dt = q(E + v×B)", okr7)
hr = sum(v * sp.diff(Lr, v) for v in vel) - Lr
check("7.1：h = γmc² + qφ", zero(sp.simplify(hr - (gam7 * m7 * c**2 + q7 * phiF))))
# 例題
Bq = sp.Symbol("B", positive=True)
x0s, vv0 = sp.symbols("x_0 v_0", positive=True)
om = q7 * Bq / m7
tt7 = sp.Symbol("t", real=True)
xt = x0s * (1 - sp.cos(om * tt7)); ydt = vv0 * sp.cos(om * tt7)
check("7 例題：x = x0(1 − cos ωt)、ẏ = v cos ωt が m ẍ = qBẏ と p_y = mẏ + qBx = mv を満たす（x0 = mv/(qB)）",
      zero((m7 * sp.diff(xt, tt7, 2) - q7 * Bq * ydt).subs(x0s, m7 * vv0 / (q7 * Bq))) and zero((m7 * ydt + q7 * Bq * xt - m7 * vv0).subs(x0s, m7 * vv0 / (q7 * Bq))))
check("7 例題：ω = 1.6e-19×0.50/1.67e-27 ≈ 4.8×10⁷ rad/s、x0 = v/ω ≈ 2.1×10⁻² m",
      rel(1.6e-19 * 0.5 / 1.67e-27, 4.8e7, 0.01) and rel(1.0e6 / (1.6e-19 * 0.5 / 1.67e-27), 2.1e-2, 0.01))
check("7 例題：rot(0, Bx, 0) = (0, 0, B)", sp.Matrix([0, 0, sp.diff(Bq * x, x)]) == sp.Matrix([0, 0, Bq]))
# 相対論
vsq = sp.Symbol("v2", positive=True)
L0 = -m7 * c**2 * sp.sqrt(1 - vsq / c**2)
check("7 ステップ4：L0 ≈ −mc² + mv²/2（v ≪ c）", zero(sp.series(L0, vsq, 0, 2).removeO() - (-m7 * c**2 + m7 * vsq / 2)))
check("7 ステップ5：q A_μ dx^μ/dt = −qφ + qv·A（A_μ = (−φ/c, A)、dx^μ/dt = (c, v)）", zero(q7 * ((-phi_f / c) * c + Axf * ux + Ayf * uy + Azf * uz) - (-q7 * phi_f + q7 * (ux * Axf + uy * Ayf + uz * Azf))))

check("7.2：χ = −Bxy/2 で A′ = A + ∇χ、x ẏ − y ẋ = r²θ̇",
      zero(sp.diff(-Bq * x * y / 2, x) - (-Bq * y / 2)) and zero(Bq * x + sp.diff(-Bq * x * y / 2, y) - Bq * x / 2))
r7, th7 = sp.Function("r")(tt7), sp.Function("theta")(tt7)
xp, yp = r7 * sp.cos(th7), r7 * sp.sin(th7)
check("7.2：x ẏ − y ẋ = r²θ̇、v² = ṙ² + r²θ̇²", zero(sp.simplify(xp * sp.diff(yp, tt7) - yp * sp.diff(xp, tt7) - r7**2 * sp.diff(th7, tt7)))
      and zero(sp.simplify(sp.diff(xp, tt7) ** 2 + sp.diff(yp, tt7) ** 2 - sp.diff(r7, tt7) ** 2 - r7**2 * sp.diff(th7, tt7) ** 2)))
check("7.3：ω = 1.6e-19×0.10/(2.0×9.1e-31) ≈ 8.8×10⁹ rad/s", rel(1.6e-19 * 0.10 / (2.0 * 9.1e-31), 8.8e9, 0.01))

# ── 第8節 ─────────────────────────────────────────────
rho8, S8, kap8, A8, k8, w8, v8 = sp.symbols("rho S kappa A k omega v", positive=True)
u_, ut_, ux_ = sp.symbols("u u_t u_x", real=True)
xx8, tt8 = sp.symbols("x t", real=True)
def EL1(Ld, U):
    # U は x, t の式。Ld(u, u_t, u_x) を代入して場のオイラー-ラグランジュ方程式の左辺
    sub = {u_: U, ut_: sp.diff(U, tt8), ux_: sp.diff(U, xx8)}
    return sp.diff(sp.diff(Ld, ut_).subs(sub), tt8) + sp.diff(sp.diff(Ld, ux_).subs(sub), xx8) - sp.diff(Ld, u_).subs(sub)
Uf = sp.Function("U")(xx8, tt8)
Ls = rho8 / 2 * ut_**2 - S8 / 2 * ux_**2
check("8 読む：弦の ℒ の場の EL 方程式は ρu_tt − Su_xx = 0", zero(EL1(Ls, Uf) - (rho8 * sp.diff(Uf, tt8, 2) - S8 * sp.diff(Uf, xx8, 2))))
Lk = Ls - kap8 / 2 * u_**2
check("8 例題：ばねの床で ρu_tt = Su_xx − κu", zero(EL1(Lk, Uf) - (rho8 * sp.diff(Uf, tt8, 2) - S8 * sp.diff(Uf, xx8, 2) + kap8 * Uf)))
Uw = A8 * sp.cos(k8 * xx8 - w8 * tt8)
check("8 例題：ω² = (Sk² + κ)/ρ、√(κ/ρ) = 100 rad/s", zero(sp.simplify(EL1(Lk, Uw).subs(w8, sp.sqrt((S8 * k8**2 + kap8) / rho8)))) and rel((1.0e2 / 1.0e-2) ** 0.5, 1.0e2, 1e-12))
# ステップ3：一般の ℒ(u, u_t, u_x) で ∂ℰ/∂t + ∂(u_t ∂ℒ/∂u_x)/∂x = −u_t × (EL の左辺) となる恒等式（弦とばねの床で確かめる）
for Ld, nm in ((Ls, "弦"), (Lk, "ばねの床")):
    sub = {u_: Uf, ut_: sp.diff(Uf, tt8), ux_: sp.diff(Uf, xx8)}
    Ed = (ut_ * sp.diff(Ld, ut_) - Ld).subs(sub)
    Fl = (ut_ * sp.diff(Ld, ux_)).subs(sub)
    ok8 = zero(sp.diff(Ed, tt8) + sp.diff(Fl, xx8) - sp.diff(Uf, tt8) * EL1(Ld, Uf))
    check(f"8 ステップ3：{nm}で ∂ℰ/∂t + ∂(u_t ∂ℒ/∂u_x)/∂x = u_t ×（EL の左辺）", ok8)
sub = {u_: Uf, ut_: sp.diff(Uf, tt8), ux_: sp.diff(Uf, xx8)}
check("8 ステップ3：弦で ℰ = e、u_t ∂ℒ/∂u_x = P = −S u_t u_x",
      zero((ut_ * sp.diff(Ls, ut_) - Ls) - (rho8 / 2 * ut_**2 + S8 / 2 * ux_**2)) and zero(ut_ * sp.diff(Ls, ux_) + S8 * ut_ * ux_))
# ステップ4：T^{μν}（1+1 次元、x⁰ = ct）
cc8 = sp.Symbol("c", positive=True)
def Tmn(Ld):
    # ∂ℒ/∂(∂_0 u) = c ∂ℒ/∂u_t、∂ℒ/∂(∂_1 u) = ∂ℒ/∂u_x、∂^0 u = −u_t/c、∂^1 u = u_x
    dL = [cc8 * sp.diff(Ld, ut_), sp.diff(Ld, ux_)]
    dup_ = [-ut_ / cc8, ux_]
    et = [[-1, 0], [0, 1]]
    return [[-dL[m] * dup_[n] + et[m][n] * Ld for n in range(2)] for m in range(2)]
Ts = Tmn(Ls)
check("8 ステップ4：T⁰⁰ = ℰ、T¹⁰ = (1/c)u_t ∂ℒ/∂u_x、T⁰¹/c = −ρu_t u_x、T¹¹ = e",
      zero(Ts[0][0] - (rho8 / 2 * ut_**2 + S8 / 2 * ux_**2)) and zero(Ts[1][0] - ut_ * sp.diff(Ls, ux_) / cc8) and zero(Ts[0][1] / cc8 + rho8 * ut_ * ux_) and zero(Ts[1][1] - (rho8 / 2 * ut_**2 + S8 / 2 * ux_**2)))
# ∂_μ T^{μν} = 0（弦の運動方程式を満たす任意の解）を、ν ごとに恒等式として
for Ld, nm in ((Ls, "弦"), (Lk, "ばねの床")):
    T = Tmn(Ld)
    sub = {u_: Uf, ut_: sp.diff(Uf, tt8), ux_: sp.diff(Uf, xx8)}
    ok = True
    for n in range(2):
        div = sp.diff(T[0][n].subs(sub), tt8) / cc8 + sp.diff(T[1][n].subs(sub), xx8)
        dupn = [-sp.diff(Uf, tt8) / cc8, sp.diff(Uf, xx8)][n]
        ok = ok and zero(sp.expand(div + EL1(Ld, Uf) * dupn))
    check(f"8 定義：{nm}で ∂_μT^{{μν}} = −(EL の左辺)∂^ν u（運動方程式を満たせば 0）", ok)
# 確認問題
fF = sp.Function("f")
Ur = fF(xx8 - v8 * tt8)
subr = {u_: Ur, ut_: sp.diff(Ur, tt8), ux_: sp.diff(Ur, xx8)}
er = (rho8 / 2 * ut_**2 + S8 / 2 * ux_**2).subs(subr).subs(S8, rho8 * v8**2)
Pr = (-S8 * ux_ * ut_).subs(subr).subs(S8, rho8 * v8**2)
gr = (-rho8 * ut_ * ux_).subs(subr)
check("8.1：P = ve、T⁰¹/c = e/v（右へ進む波）", zero(sp.simplify(Pr - v8 * er)) and zero(sp.simplify(gr - er / v8)))
Ew = (rho8 / 2 * ut_**2 + S8 / 2 * ux_**2 + kap8 / 2 * u_**2).subs({u_: Uw, ut_: sp.diff(Uw, tt8), ux_: sp.diff(Uw, xx8)})
Pw = (-S8 * ut_ * ux_).subs({u_: Uw, ut_: sp.diff(Uw, tt8), ux_: sp.diff(Uw, xx8)})
Tper = 2 * sp.pi / w8
Eavg = sp.simplify(sp.integrate(Ew, (tt8, 0, Tper)) / Tper)
Pavg = sp.simplify(sp.integrate(Pw, (tt8, 0, Tper)) / Tper)
wdisp = sp.sqrt((S8 * k8**2 + kap8) / rho8)
check("8.2：Ē = A²ρω²/2、P̄ = SA²kω/2、P̄/Ē = dω/dk",
      zero(sp.simplify((Eavg - A8**2 * rho8 * w8**2 / 2).subs(w8, wdisp))) and zero(sp.simplify(Pavg - S8 * A8**2 * k8 * w8 / 2))
      and zero(sp.simplify((Pavg / Eavg).subs(w8, wdisp) - sp.diff(wdisp, k8))))
# 8.3
du = sp.symbols("d0 d1 d2 d3", real=True)   # ∂_μ u
etaM = sp.diag(-1, 1, 1, 1)
Lkg = -sp.Rational(1, 2) * sum(etaM[a, a] * du[a] ** 2 for a in range(4))
dLd = [sp.diff(Lkg, du[m]) for m in range(4)]
check("8.3：∂ℒ/∂(∂_μ u) = −∂^μ u、T⁰⁰ = u_t²/(2c²) + |∇u|²/2",
      all(zero(dLd[m] + etaM[m, m] * du[m]) for m in range(4))
      and zero((-dLd[0] * (etaM[0, 0] * du[0]) + etaM[0, 0] * Lkg) - (du[0] ** 2 / 2 + (du[1] ** 2 + du[2] ** 2 + du[3] ** 2) / 2)))

# ── 第9節 ─────────────────────────────────────────────
# ステップ1：−F²/(4μ0) = ε0E²/2 − B²/(2μ0)、J^μA_μ = −ρφ + J·A
mu0_, eps0_ = sp.symbols("mu_0 epsilon_0", positive=True)
Lf = -inv1 / (4 * mu0_)
check("9 ステップ1：−F_{μν}F^{μν}/(4μ0) = ε0E²/2 − B²/(2μ0)（1/(μ0c²) = ε0）",
      zero((Lf - (eps0_ / 2 * (Ex**2 + Ey**2 + Ez**2) - (Bx**2 + By**2 + Bz**2) / (2 * mu0_))).subs(eps0_, 1 / (mu0_ * c**2))))
rhoJ = sp.symbols("rho_c J_1 J_2 J_3"); phis, A1s, A2s, A3s = sp.symbols("phi_s A1 A2 A3")
check("9 ステップ1：J^μA_μ = −ρφ + J·A", zero((c * rhoJ[0]) * (-phis / c) + rhoJ[1] * A1s + rhoJ[2] * A2s + rhoJ[3] * A3s - (-rhoJ[0] * phis + rhoJ[1] * A1s + rhoJ[2] * A2s + rhoJ[3] * A3s)))
# ステップ2・3：場の変数 φ, A_x, A_y, A_z の微分を記号にして、ℒ を微分する
dphi = sp.symbols("dphi_t dphi_x dphi_y dphi_z"); dA = [sp.symbols(f"dA{i}_t dA{i}_x dA{i}_y dA{i}_z") for i in "xyz"]
Ee = [-dphi[1] - dA[0][0], -dphi[2] - dA[1][0], -dphi[3] - dA[2][0]]
Be = [dA[2][2] - dA[1][3], dA[0][3] - dA[2][1], dA[1][1] - dA[0][2]]
rho9, Jx9, Jy9, Jz9 = sp.symbols("rho J_x J_y J_z")
L9 = eps0_ / 2 * sum(e**2 for e in Ee) - sum(b**2 for b in Be) / (2 * mu0_) - rho9 * phis + Jx9 * A1s + Jy9 * A2s + Jz9 * A3s
check("9 ステップ2：∂ℒ/∂φ = −ρ、∂ℒ/∂(∂_iφ) = −ε0E_i、∂ℒ/∂(∂_tφ) = 0",
      zero(sp.diff(L9, phis) + rho9) and all(zero(sp.diff(L9, dphi[i + 1]) + eps0_ * Ee[i]) for i in range(3)) and zero(sp.diff(L9, dphi[0])))
check("9 ステップ3：∂ℒ/∂A_x = J_x、∂ℒ/∂(∂_tA_x) = −ε0E_x、∂ℒ/∂(∂_yA_x) = B_z/μ0、∂ℒ/∂(∂_zA_x) = −B_y/μ0、∂ℒ/∂(∂_xA_x) = 0",
      zero(sp.diff(L9, A1s) - Jx9) and zero(sp.diff(L9, dA[0][0]) + eps0_ * Ee[0]) and zero(sp.diff(L9, dA[0][2]) - Be[2] / mu0_)
      and zero(sp.diff(L9, dA[0][3]) + Be[1] / mu0_) and zero(sp.diff(L9, dA[0][1])))
# 読む：4元の形 ∂ℒ/∂(∂_μA_ν) = −F^{μν}/μ0（記号 a_{μν} = ∂_μA_ν で）
a = sp.Matrix(4, 4, lambda m, n: sp.Symbol(f"a{m}{n}"))
Flow9 = a - a.T
Fup9 = eta * Flow9 * eta
FF = sum(Flow9[m, n] * Fup9[m, n] for m in range(4) for n in range(4))
L4 = -FF / (4 * mu0_)
check("9 読む・9.1：∂(F_{αβ}F^{αβ})/∂(∂_μA_ν) = 4F^{μν}、∂ℒ/∂(∂_μA_ν) = −F^{μν}/μ0",
      all(zero(sp.diff(FF, a[m, n]) - 4 * Fup9[m, n]) for m in range(4) for n in range(4)) and all(zero(sp.diff(L4, a[m, n]) + Fup9[m, n] / mu0_) for m in range(4) for n in range(4)))
# 静電場の確かめ（1次元で十分）：ℒ = (ε0/2)φ_x² − ρφ → ε0 φ_xx = −ρ
phx = sp.Function("Phi")(xx8)
Lst = eps0_ / 2 * ux_**2 - rho9 * u_
el_st = sp.diff(sp.diff(Lst, ux_).subs({ux_: sp.diff(phx, xx8)}), xx8) - sp.diff(Lst, u_)
check("9 読む：静電場の EL は ε0φ'' + ρ = 0（ポアソン方程式）", zero(el_st - (eps0_ * sp.diff(phx, xx8, 2) + rho9)))
# ステップ4・定理：T^{μν} の成分（記号の E, B で）
Fu = Fn  # F^{μν}
Fmix = Fu * eta   # F^{μ}_{α} = F^{μβ} η_{βα}
T9 = (Fu * Fmix.T - sp.Rational(1, 4) * sp.diag(-1, 1, 1, 1) * inv1) / mu0_
u9 = eps0_ / 2 * (Ex**2 + Ey**2 + Ez**2) + (Bx**2 + By**2 + Bz**2) / (2 * mu0_)
S9 = sp.Matrix([Ex, Ey, Ez]).cross(sp.Matrix([Bx, By, Bz])) / mu0_
Ev9 = [Ex, Ey, Ez]; Bv9 = [Bx, By, Bz]
sig = sp.Matrix(3, 3, lambda i, j: eps0_ * (Ev9[i] * Ev9[j] - sp.KroneckerDelta(i, j) * sum(e**2 for e in Ev9) / 2) + (Bv9[i] * Bv9[j] - sp.KroneckerDelta(i, j) * sum(b**2 for b in Bv9) / 2) / mu0_)
sube = {eps0_: 1 / (mu0_ * c**2)}
check("9 定理：T⁰⁰ = u、T⁰ⁱ = Tⁱ⁰ = S_i/c、Tⁱʲ = −σ_ij、対称、跡 0",
      zero((T9[0, 0] - u9).subs(sube)) and all(zero(T9[0, i + 1] - S9[i] / c) and zero(T9[i + 1, 0] - S9[i] / c) for i in range(3))
      and all(zero((T9[i + 1, j + 1] + sig[i, j]).subs(sube)) for i in range(3) for j in range(3))
      and zero(sum(T9[m, n] * eta[m, n] for m in range(4) for n in range(4))))
check("9.2：Σ_k F^{ik}F^{jk} = δ_ij B² − B_iB_j", all(zero(sum(Fu[i, k] * Fu[j, k] for k in (1, 2, 3)) - (sp.KroneckerDelta(i, j) * (Bx**2 + By**2 + Bz**2) - Bv9[i - 1] * Bv9[j - 1])) for i in (1, 2, 3) for j in (1, 2, 3)))
# ステップ5・定理：∂_μT^{μν} = −F^{νλ}J_λ（マクスウェル方程式を使って）。一般の E, B 関数で、恒等式
#   ∂_μT^{μν} + F^{νλ}J_λ = （マクスウェル方程式の左辺 − 右辺 の組み合わせ）
# を確かめる代わりに、J をマクスウェル方程式で決め（ρ = ε0 div E、J = rot B/μ0 − ε0 ∂E/∂t）、
# 同次の式（div B = 0、rot E = −∂B/∂t）はポテンシャルで書いた場で自動的に成り立たせる。
Eg_p = Ef; Bg_p = Bf  # 第3節のポテンシャル φ, A で書いた E, B
Fpot = sp.Matrix([[0, Eg_p[0] / c, Eg_p[1] / c, Eg_p[2] / c], [-Eg_p[0] / c, 0, Bg_p[2], -Bg_p[1]], [-Eg_p[1] / c, -Bg_p[2], 0, Bg_p[0]], [-Eg_p[2] / c, Bg_p[1], -Bg_p[0], 0]])
inv_p = sum((eta * Fpot * eta)[m, n] * Fpot[m, n] for m in range(4) for n in range(4))
Tpot = (Fpot * (Fpot * eta).T - sp.Rational(1, 4) * sp.diag(-1, 1, 1, 1) * inv_p) / mu0_
rho_p = eps0_ * sum(sp.diff(Eg_p[i], v) for i, v in enumerate((x, y, z)))
rotBp = [sp.diff(Bg_p[2], y) - sp.diff(Bg_p[1], z), sp.diff(Bg_p[0], z) - sp.diff(Bg_p[2], x), sp.diff(Bg_p[1], x) - sp.diff(Bg_p[0], y)]
J_p = [rotBp[i] / mu0_ - eps0_ * sp.diff(Eg_p[i], t) for i in range(3)]
Jlow = [-c * rho_p, J_p[0], J_p[1], J_p[2]]
okdiv = True
for nu in range(4):
    div = sum(dlow4[m](Tpot[m, nu]) for m in range(4))
    fnu = sum(Fpot[nu, l] * Jlow[l] for l in range(4))
    okdiv = okdiv and zero(sp.expand((div + fnu).subs(eps0_, 1 / (mu0_ * c**2))))
check("9 ステップ5・定理：マクスウェル方程式を満たす場で ∂_μT^{μν} = −F^{νλ}J_λ（4成分）", okdiv)
check("9 定理：F^{νλ}J_λ = (J·E/c, ρE + J×B)",
      zero(sum(Fn[0, l] * [-c * rhoJ[0], rhoJ[1], rhoJ[2], rhoJ[3]][l] for l in range(4)) - (Ex * rhoJ[1] + Ey * rhoJ[2] + Ez * rhoJ[3]) / c)
      and all(zero(sum(Fn[i, l] * [-c * rhoJ[0], rhoJ[1], rhoJ[2], rhoJ[3]][l] for l in range(4)) - (rhoJ[0] * Ev9[i - 1] + sp.Matrix(rhoJ[1:]).cross(sp.Matrix(Bv9))[i - 1])) for i in (1, 2, 3)))
# 例題：平面波
E0w = sp.Symbol("E_0", positive=True); ph = sp.Symbol("varphi", real=True)
pw = {Ex: E0w * sp.cos(ph), Ey: 0, Ez: 0, Bx: 0, By: E0w / c * sp.cos(ph), Bz: 0}
Tpw = (T9.subs(pw)).subs(sube)
upw = (eps0_ / 2 * E0w**2 * sp.cos(ph) ** 2 + (E0w / c) ** 2 * sp.cos(ph) ** 2 / (2 * mu0_)).subs(sube)
nonzero = {(0, 0), (0, 3), (3, 0), (3, 3)}
check("9 例題：平面波で T⁰⁰ = T⁰³ = T³⁰ = T³³ = u、ほかは 0",
      all(zero(Tpw[m, n] - upw) if (m, n) in nonzero else zero(Tpw[m, n]) for m in range(4) for n in range(4)))
check("9 例題：I/c = 1.4e3/3.0e8 ≈ 4.7×10⁻⁶、I/c² ≈ 1.6×10⁻¹⁴", rel(1.4e3 / 3.0e8, 4.7e-6, 0.01) and rel(1.4e3 / 9.0e16, 1.6e-14, 0.03))
# 9.3：一様な電場
Tst = (T9.subs({Ex: 0, Ey: 0, Ez: sp.Symbol("E", positive=True), Bx: 0, By: 0, Bz: 0})).subs(sube)
Es = sp.Symbol("E", positive=True)
check("9.3：T⁰⁰ = ε0E²/2、T¹¹ = T²² = ε0E²/2、T³³ = −ε0E²/2、ほかは 0",
      zero(Tst[0, 0] - Es**2 / (2 * mu0_ * c**2)) and zero(Tst[1, 1] - Es**2 / (2 * mu0_ * c**2)) and zero(Tst[2, 2] - Es**2 / (2 * mu0_ * c**2))
      and zero(Tst[3, 3] + Es**2 / (2 * mu0_ * c**2)) and all(zero(Tst[m, n]) for m in range(4) for n in range(4) if m != n))

# ── 入口テスト ─────────────────────────────────────────
g6 = 1.25
check("入口1：A′ = (3.25, 1.25)、A_μA^μ = −9.0（両方の系）、U = (5c/3, 4c/3)、U_μU^μ = −c²",
      rel(g6 * (5.0 - 0.6 * 4.0), 3.25, 1e-12) and rel(g6 * (4.0 - 0.6 * 5.0), 1.25, 1e-12) and rel(-25 + 16, -9.0, 1e-12) and rel(-(3.25) ** 2 + 1.25**2, -9.0, 1e-12)
      and rel(1 / (1 - 0.64) ** 0.5, 5 / 3, 1e-12) and rel(-(5 / 3) ** 2 + (4 / 3) ** 2, -1.0, 1e-12))
aa = sp.Symbol("a")
A_e2 = [0, 0, aa * x * t]
E_e2 = [-sp.diff(A_e2[i], t) for i in range(3)]
B_e2 = [sp.diff(A_e2[2], y) - sp.diff(A_e2[1], z), sp.diff(A_e2[0], z) - sp.diff(A_e2[2], x), sp.diff(A_e2[1], x) - sp.diff(A_e2[0], y)]
rotE_e2 = [sp.diff(E_e2[2], y) - sp.diff(E_e2[1], z), sp.diff(E_e2[0], z) - sp.diff(E_e2[2], x), sp.diff(E_e2[1], x) - sp.diff(E_e2[0], y)]
check("入口2：E = (0, 0, −ax)、B = (0, −at, 0)、rot E = −∂B/∂t = (0, a, 0)",
      E_e2 == [0, 0, -aa * x] and B_e2 == [0, -aa * t, 0] and all(zero(rotE_e2[i] + sp.diff(B_e2[i], t)) for i in range(3)) and rotE_e2 == [0, aa, 0])
check("入口3：B = 5.0×10⁻⁵ T、F = 8.0×10⁻¹⁹ N、E = 9.0×10² V/m",
      rel(2e-7 * 5.0 / 0.020, 5.0e-5, 1e-12) and rel(1.6e-19 * 1.0e5 * 5.0e-5, 8.0e-19, 1e-12) and rel(2 * 9.0e9 * 1.0e-9 / 0.020, 9.0e2, 1e-12))
rr4, th4, m4, k4 = sp.symbols("r theta m k", positive=True)
yy = sp.Function("y")(xx8)
check("入口4：h = mẋ²/2 + kx²/2、(y′² + y²) の EL は y″ = y",
      zero(sp.Symbol("xd") * sp.diff(m4 * sp.Symbol("xd") ** 2 / 2 - k4 * sp.Symbol("xx") ** 2 / 2, sp.Symbol("xd")) - (m4 * sp.Symbol("xd") ** 2 / 2 - k4 * sp.Symbol("xx") ** 2 / 2) - (m4 * sp.Symbol("xd") ** 2 / 2 + k4 * sp.Symbol("xx") ** 2 / 2))
      and zero(sp.diff(2 * sp.diff(yy, xx8), xx8) - 2 * yy - 2 * (sp.diff(yy, xx8, 2) - yy)))
ebar = 0.5 * 0.010 * (2.0e-3) ** 2 * (2 * 3.141592653589793 * 50) ** 2
check("入口5：v = 20 m/s、ē ≈ 2.0×10⁻³ J/m（1.97）、P̄ = vē ≈ 3.9×10⁻² W",
      rel((4.0 / 0.010) ** 0.5, 20, 1e-12) and rel(ebar, 2.0e-3, 0.02) and rel(ebar, 1.97e-3, 0.005) and rel(20 * ebar, 3.9e-2, 0.02))
# ── 到達テスト ─────────────────────────────────────────
gR = 5 / 3
check("到達1：γρ0 ≈ 3.3×10⁻⁶、J = 8.0×10² A/m²、cγρ0 = 1.0×10³、J_μJ^μ = −3.6×10⁵ = −(cρ0)²",
      rel(gR * 2.0e-6, 3.3e-6, 0.02) and rel(gR * 2.0e-6 * 0.8 * 3.0e8, 8.0e2, 1e-9) and rel(3.0e8 * gR * 2.0e-6, 1.0e3, 1e-9)
      and rel(-(1.0e3) ** 2 + (8.0e2) ** 2, -3.6e5, 1e-9) and rel(-(3.0e8 * 2.0e-6) ** 2, -3.6e5, 1e-9))
# 到達2
E0r, B0r = sp.symbols("E_0 B_0")
phs = k * x - w * t
Fr2 = Fn.subs({Ex: 0, Ey: 0, Ez: E0r * sp.cos(phs), Bx: 0, By: B0r * sp.cos(phs), Bz: 0})
Fdr2 = Fd_exp.subs({Ex: 0, Ey: 0, Ez: E0r * sp.cos(phs), Bx: 0, By: B0r * sp.cos(phs), Bz: 0})
eq1 = sp.simplify(sum(dlow4[n](Fr2[3, n]) for n in range(4)))
eq2 = sp.simplify(sum(dlow4[m](Fdr2[m, 2]) for m in range(4)))
solr = sp.solve([eq1.subs(sp.sin(phs), 1), eq2.subs(sp.sin(phs), 1)], [B0r, w], dict=True)
okr2 = any(zero(sd[w] - c * k) and zero(sd[B0r] + E0r / c) for sd in solr if sd[w].is_positive is not False)
allr2 = all(zero(sp.simplify(sum(dlow4[n](Fr2[m, n]) for n in range(4)).subs({w: c * k, B0r: -E0r / c}))) for m in range(4)) and all(zero(sp.simplify(sum(dlow4[m](Fdr2[m, n]) for m in range(4)).subs({w: c * k, B0r: -E0r / c}))) for n in range(4))
Fr2p = (Lx * Fr2 * Lx.T).subs({w: c * k, B0r: -E0r / c})
check("到達2：ω = ck、B0 = −E0/c（8本すべて）、+x へ進む、E′ の振幅は γ(1 − β)E0 = 0.50E0（β = 0.60）",
      okr2 and allr2 and list(sp.Matrix([0, 0, 1]).cross(sp.Matrix([0, -1, 0]))) == [1, 0, 0]
      and zero(sp.simplify(c * Fr2p[0, 3] - (gm * (1 - bt) * E0r * sp.cos(phs)).subs(w, c * k))) and rel(1.25 * 0.4, 0.50, 1e-12) and rel(((1 - 0.6) / (1 + 0.6)) ** 0.5, 0.5, 1e-12))
# 到達3
g3r = 2 / 3**0.5
check("到達3：B² − E²/c² = −7.5×10⁻¹¹ T²、V = 1.5×10⁸ m/s、E′ ≈ 2.6×10³ V/m（= √(E² − c²B²)）、B′ = 0",
      rel((5.0e-6) ** 2 - (3.0e3 / 3.0e8) ** 2, -7.5e-11, 1e-9) and rel(9.0e16 * 5.0e-6 / 3.0e3, 1.5e8, 1e-12)
      and rel(g3r * (3.0e3 - 1.5e8 * 5.0e-6), 2.6e3, 0.01) and rel(g3r * (3.0e3 - 1.5e8 * 5.0e-6), (9e6 - 9e16 * 2.5e-11) ** 0.5, 1e-9)
      and abs(g3r * (5.0e-6 - 1.5e8 * 3.0e3 / 9.0e16)) < 1e-18)
check("到達3：F_y = 3.6×10⁻¹⁶ N、F′_y ≈ 4.2×10⁻¹⁶ N、比 γ ≈ 1.15",
      rel(1.6e-19 * 2.25e3, 3.6e-16, 1e-9) and rel(1.6e-19 * g3r * 2.25e3, 4.2e-16, 0.02) and rel(g3r, 1.15, 0.005))
# 到達4
cc4 = 3.0e8; V4 = 0.6 * cc4; g4 = 1.25
tau4 = g4 * 3.0 / cc4
check("到達4：τ = 1.25×10⁻⁸ s、x_r = −2.25 m、R = 3.75 m、分母 2.40 m、φ = 6.0×10⁻¹⁰ V（第2節の式と同じ）、E = 2.0×10⁻¹⁰ V/m",
      rel(tau4, 1.25e-8, 1e-12) and rel(-V4 * tau4, -2.25, 1e-12) and rel((2.25**2 + 9.0) ** 0.5, 3.75, 1e-12) and rel(cc4 * tau4, 3.75, 1e-12)
      and rel(3.75 - 2.25 * 0.6, 2.40, 1e-12) and rel(1.6e-19 * 9.0e9 / 2.40, 6.0e-10, 1e-9) and rel(1.25 * 1.44e-9 / 3.0, 6.0e-10, 1e-9)
      and rel(1.25 * 1.44e-9 / 9.0, 2.0e-10, 1e-9) and rel((cc4 * tau4) ** 2, (V4 * tau4) ** 2 + 9.0, 1e-9))
# 到達5
m5, q5, B5, E5 = sp.symbols("m q B E", positive=True)
w5 = q5 * B5 / m5; y05 = E5 / (B5 * w5)
yt5 = y05 * (1 - sp.cos(w5 * tt7)); xd5 = w5 * yt5
check("到達5：p_x = mẋ − qBy = 0 と mÿ = qE − qBẋ を y = y0(1 − cos ωt)、ẋ = ωy が満たし、平均 E/B",
      zero(m5 * xd5 - q5 * B5 * yt5) and zero(m5 * sp.diff(yt5, tt7, 2) - (q5 * E5 - q5 * B5 * xd5))
      and zero(sp.integrate(xd5, (tt7, 0, 2 * sp.pi / w5)) / (2 * sp.pi / w5) - E5 / B5))
check("到達5：ω ≈ 9.6×10⁵ rad/s、E/B = 1.0×10⁵ m/s、2y0 ≈ 0.21 m",
      rel(1.6e-19 * 0.010 / 1.67e-27, 9.6e5, 0.005) and rel(1.0e3 / 0.010, 1.0e5, 1e-12) and rel(2 * 1.0e5 / (1.6e-19 * 0.010 / 1.67e-27), 0.21, 0.01))
check("到達5：rot(−By, 0, 0) = (0, 0, B)、−∇(−Ey) = (0, E, 0)",
      zero(sp.diff(-B5 * y, z)) and zero(-sp.diff(-B5 * y, y) - B5) and zero(-sp.diff(-E5 * y, y) - E5))
# 到達6
Bsol = sp.Symbol("Bs", positive=True)
Tsol = (T9.subs({Ex: 0, Ey: 0, Ez: 0, Bx: 0, By: 0, Bz: Bsol})).subs(sube)
check("到達6：T⁰⁰ = T¹¹ = T²² = B²/(2μ0)、T³³ = −B²/(2μ0)、ほかは 0、2.0 T で 1.6×10⁶ Pa、大気圧の約16倍",
      zero(Tsol[0, 0] - Bsol**2 / (2 * mu0_)) and zero(Tsol[1, 1] - Bsol**2 / (2 * mu0_)) and zero(Tsol[2, 2] - Bsol**2 / (2 * mu0_)) and zero(Tsol[3, 3] + Bsol**2 / (2 * mu0_))
      and all(zero(Tsol[m, n]) for m in range(4) for n in range(4) if m != n) and rel(4.0 / (2 * 4 * 3.141592653589793e-7), 1.6e6, 0.01) and rel(1.6e6 / 1.0e5, 16, 1e-9))
# 到達7
kap7 = sp.Symbol("kappa", positive=True)
Lkg7 = Lkg - kap7**2 / 2 * sp.Symbol("u0") ** 2
check("到達7：□u − κ²u = 0、ω = c√(k² + κ²)、群速度 ck/√(k² + κ²) < c、T⁰⁰ = u_t²/(2c²) + |∇u|²/2 + κ²u²/2",
      zero(sp.diff(Lkg7, sp.Symbol("u0")) + kap7**2 * sp.Symbol("u0"))
      and zero(sp.diff(c * sp.sqrt(k**2 + kap7**2), k) - c * k / sp.sqrt(k**2 + kap7**2))
      and zero((c * k / sp.sqrt(k**2 + kap7**2)) ** 2 - c**2 + c**2 * kap7**2 / (k**2 + kap7**2))
      and zero((-dLd[0] * (etaM[0, 0] * du[0]) + etaM[0, 0] * Lkg7) - (du[0] ** 2 / 2 + (du[1] ** 2 + du[2] ** 2 + du[3] ** 2) / 2 + kap7**2 * sp.Symbol("u0") ** 2 / 2)))
# 到達8
F08 = sp.Symbol("F0", positive=True)
check("到達8：F = e(E_y − VB_z) = γ(1 − β²)F0 = F0/γ、β = 0.99 で 0.14F0",
      zero(sp.simplify((gm * (1 - bt**2)) - 1 / gm)) and rel((1 - 0.99**2) ** 0.5, 0.14, 0.01))

# ── 審査（2026-12-12）で足した案の検算 ────────────────────────
from itertools import permutations
xq, tq, yq, zq = sp.symbols("x t y z", real=True)
kq, wq, r1q, Vq = sp.symbols("k omega rho1 V", positive=True)
# 1.2(4)：ρ = ρ1 cos(kx − ωt)、J_x = (ω/k)ρ は ∂_μJ^μ = 0
rq = r1q * sp.cos(kq * xq - wq * tq)
check("審査 1.2(4) ∂ρ/∂t + ∂J_x/∂x = 0", zero(sp.diff(rq, tq) + sp.diff(wq / kq * rq, xq)))
# 到達1(2)：ρ = f(x − Vt)、J_x = Vρ でも連続の式
fq = sp.Function("f")
check("審査 到達1(2) ρ = f(x − Vt) で連続の式", zero(sp.diff(fq(xq - Vq * tq), tq) + sp.diff(Vq * fq(xq - Vq * tq), xq)))
# 4.1(2)：y の向きのブーストでも ε^{0123} の変換は det Λ = 1
def eps4(a, b, cc, d):
    p_ = [a, b, cc, d]
    if len(set(p_)) < 4:
        return 0
    inv = sum(1 for i in range(4) for j in range(i + 1, 4) if p_[i] > p_[j])
    return -1 if inv % 2 else 1
bq = sp.Rational(3, 5)
gq = 1 / sp.sqrt(1 - bq**2)
Ly = sp.Matrix([[gq, 0, -gq * bq, 0], [0, 1, 0, 0], [-gq * bq, 0, gq, 0], [0, 0, 0, 1]])
T0123 = sum(Ly[0, a] * Ly[1, b] * Ly[2, cc] * Ly[3, d] * eps4(a, b, cc, d) for a in range(4) for b in range(4) for cc in range(4) for d in range(4))
check("審査 4.1(2) y のブーストで T^0123 = 1", zero(T0123 - 1) and zero(Ly.det() - 1))
# 4-3：回転（x 軸）でも1、反転で −1
thq = sp.Rational(1, 3)
Rx = sp.Matrix([[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, sp.cos(thq), -sp.sin(thq)], [0, 0, sp.sin(thq), sp.cos(thq)]])
check("審査 4-3 x 軸の回転で det = 1、空間反転で −1", zero(sp.simplify(Rx.det()) - 1) and sp.diag(1, -1, -1, -1).det() == -1)
# 6.4：遅れた位置からの R = 2.125 m、分母 1.0 m = r'/γ
Rr = sp.symbols("R", positive=True)
sol64 = [r_ for r_ in sp.solve(sp.Eq(Rr**2, (sp.Rational(3, 5) + sp.Rational(3, 5) * Rr)**2 + 1), Rr) if r_ > 0]
check("審査 6.4 R = 2.125", len(sol64) == 1 and zero(sol64[0] - sp.Rational(17, 8)))
Rvec = (sp.Rational(3, 5) + sp.Rational(3, 5) * sol64[0], 1)
den = sol64[0] - Rvec[0] * sp.Rational(3, 5)
rp = sp.sqrt((sp.Rational(5, 4) * sp.Rational(3, 5))**2 + 1)
check("審査 6.4 分母 1.0 m = r'/γ（r' = 1.25 m）", zero(den - 1) and zero(rp - sp.Rational(5, 4)) and zero(rp / sp.Rational(5, 4) - den))
# 5.4：B = 2.0e-5 T、uB = 3.0e-9 V/m、力は −y（導線に近づく）
B54 = 4 * math.pi * 1e-7 * 2.0 / (2 * math.pi * 2.0e-2)
check("審査 5.4(1) B = 2.0e-5 T、uB = 3.0e-9 V/m", rel(B54, 2.0e-5, 1e-9) and rel(1.5e-4 * B54, 3.0e-9, 1e-9))
vq = np.array([-1.0, 0, 0])
Bq = np.array([0, 0, -1.0])
check("審査 5.4(1) 力の向き −y", np.allclose(np.cross(vq, Bq), [0, -1, 0]))
# 7-1：L dt に当たる A_μ dx^μ は慣性系によらない（数値）
Lam = nboost(0.6)
Amu_up = np.array([0.7, 0.2, -0.4, 0.9])
dx_up = np.array([1.0, 0.3, 0.5, -0.2])
dx2 = Lam @ dx_up
A2 = Lam @ Amu_up
check("審査 7-1 A_μ dx^μ は不変、(c, v) は4元ベクトルでない", abs(dot(A2, dx2) - dot(Amu_up, dx_up)) < 1e-12)
# 9-1：J^μ∂_μχ = ∂_μ(J^μχ) − χ∂_μJ^μ
X = sp.symbols("x0:4", real=True)
Jf = [sp.Function(f"J{i}")(*X) for i in range(4)]
chi = sp.Function("chi")(*X)
lhs9 = sum(Jf[m] * sp.diff(chi, X[m]) for m in range(4))
rhs9 = sum(sp.diff(Jf[m] * chi, X[m]) for m in range(4)) - chi * sum(sp.diff(Jf[m], X[m]) for m in range(4))
check("審査 9-1 ℒ の変化は全体の発散と χ∂_μJ^μ", zero(sp.expand(lhs9 - rhs9)))
# 9-2：電磁場のエネルギー運動量テンソルのトレースはいつも0
Ex, Ey, Ez, Bx, By, Bz, mu0 = sp.symbols("E_x E_y E_z B_x B_y B_z mu0", real=True)
Fup = sp.Matrix([[0, Ex / c, Ey / c, Ez / c], [-Ex / c, 0, Bz, -By], [-Ey / c, -Bz, 0, Bx], [-Ez / c, By, -Bx, 0]])
Flow = eta * Fup * eta
FF = sum(Fup[a, b] * Flow[a, b] for a in range(4) for b in range(4))
Tup = (Fup * eta * Fup.T - eta * FF / 4) / mu0
check("審査 9-2 T^μ_μ = 0（どんな電磁場でも）", zero(sp.simplify(sum(eta[m, m] * Tup[m, m] for m in range(4)))))
check("審査 9-2 T^00 = ε0E²/2 + B²/(2μ0)（c² = 1/(ε0μ0)）", zero(sp.simplify(Tup[0, 0] - ((Ex**2 + Ey**2 + Ez**2) / (2 * mu0 * c**2) + (Bx**2 + By**2 + Bz**2) / (2 * mu0)))))
# 到達4(2)：第2節の等速の電荷のポテンシャルはローレンツゲージを満たす
qq, e0 = sp.symbols("q epsilon0", positive=True)
bb = sp.symbols("beta", positive=True)
gg = 1 / sp.sqrt(1 - bb**2)
phi2 = gg * qq / (4 * sp.pi * e0 * sp.sqrt(gg**2 * (xq - bb * c * tq)**2 + yq**2 + zq**2))
Ax2 = bb / c * phi2
check("審査 到達4(2) ローレンツゲージ ∂_μA^μ = 0", zero(sp.simplify(sp.diff(phi2 / c, tq) / c + sp.diff(Ax2, xq))))

print("すべて OK" if ok_all else "NG があります")
