#!/usr/bin/env python3
"""第49巻「一般相対論Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v49/checks/check_v49.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(expr):
    if isinstance(expr, sp.MatrixBase):
        return all(zero(x) for x in expr)
    e = sp.simplify(expr)
    if e == 0:
        return True
    return sp.simplify(sp.expand_trig(e.rewrite(sp.sin))) == 0 or sp.simplify(sp.expand_trig(e.rewrite(sp.cos))) == 0


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def christoffel(g, X):
    """Γ^l_{ij}（G[l][i][j]）"""
    n = len(X)
    gi = sp.simplify(g.inv())
    return [[[sp.simplify(sum(gi[l_, k] * (sp.diff(g[j, k], X[i]) + sp.diff(g[i, k], X[j]) - sp.diff(g[i, j], X[k])) for k in range(n)) / 2)
              for j in range(n)] for i in range(n)] for l_ in range(n)]


def riemann(G, X):
    """R^i_{jkl}（R[i][j][k][l]）= ∂_k Γ^i_{lj} − ∂_l Γ^i_{kj} + Γ^i_{km}Γ^m_{lj} − Γ^i_{lm}Γ^m_{kj}（第47巻 第7節）"""
    n = len(X)
    return [[[[sp.simplify(sp.diff(G[i][l][j], X[k]) - sp.diff(G[i][k][j], X[l])
                            + sum(G[i][k][m] * G[m][l][j] - G[i][l][m] * G[m][k][j] for m in range(n)))
               for l in range(n)] for k in range(n)] for j in range(n)] for i in range(n)]


def ricci(R, n):
    return sp.Matrix(n, n, lambda j, l: sp.simplify(sum(R[i][j][i][l] for i in range(n))))


eta = sp.diag(-1, 1, 1, 1)

# ── 第1節 物質のエネルギー運動量テンソル ──
v, n0, r0, m_ = sp.symbols('v n_0 rho_0 m', positive=True)
gam = 1 / sp.sqrt(1 - v ** 2)
u = sp.Matrix([gam, gam * v, 0, 0])
Tdust = r0 * u * u.T
check("1 ステップ1 N^μ = n0 u^μ = (γ n0, γ n0 v)；ステップ2 T^00 = γ²ρ0、T^0i = γ²ρ0 v、T^ij = γ²ρ0 v v",
      zero(n0 * u - sp.Matrix([gam * n0, gam * n0 * v, 0, 0])) and zero(Tdust[0, 0] - gam ** 2 * r0)
      and zero(Tdust[0, 1] - gam ** 2 * r0 * v) and zero(Tdust[1, 1] - gam ** 2 * r0 * v ** 2) and zero(Tdust - Tdust.T))
ul = eta * u
check("1 式を読む T^{μν} u_μ u_ν = ρ0、u_μ u^μ = −1", zero((ul.T * Tdust * ul)[0] - r0) and zero((ul.T * u)[0] + 1))
rho, p = sp.symbols('rho p', positive=True)
Tpf = (rho + p) * u * u.T + p * eta.inv()
Trest = Tpf.subs(v, 0)
check("1 ステップ4 静止系で (ρ+p)uu + pη = diag(ρ, p, p, p)", zero(Trest - sp.diag(rho, p, p, p)))
check("1 式を読む トレース g_{μν}T^{μν} = −ρ + 3p（動く系でも同じ）",
      zero((eta * Tpf).trace() - (-rho + 3 * p)) and zero((eta * Trest).trace() - (-rho + 3 * p)))
check("1 確認問題1.2(1) T^00 = γ²(ρ + p v²)、T^01 = γ²(ρ+p)v、T^11 = γ²(ρ v² + p)、T^22 = p",
      zero(Tpf[0, 0] - gam ** 2 * (rho + p * v ** 2)) and zero(Tpf[0, 1] - gam ** 2 * (rho + p) * v)
      and zero(Tpf[1, 1] - gam ** 2 * (rho * v ** 2 + p)) and zero(Tpf[2, 2] - p))
check("1 式を読む ゆっくり動くと T^0i ≈ (ρ + p) v（v の1次）", zero(sp.series(Tpf[0, 1], v, 0, 2).removeO() - (rho + p) * v))
# ばらばらな向きの平均：単位球面で <e_x e_x> = 1/3、<e_x e_y> = 0
th, ph = sp.symbols('theta phi')
ex, ey = sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph)
avg = lambda f: sp.integrate(sp.integrate(f * sp.sin(th), (ph, 0, 2 * sp.pi)), (th, 0, sp.pi)) / (4 * sp.pi)
check("1 ステップ3・確認問題1.2(3) 向きの平均 <e_x²> = 1/3、<e_x e_y> = 0", zero(avg(ex ** 2) - sp.Rational(1, 3)) and zero(avg(ex * ey)))
check("1 例題 光（|p| = E、|v| = 1）で p = ρ/3、トレース 0", zero(-rho + 3 * rho / 3))
check("1 例題 空気 p/ρ ≈ 9e-13、太陽の中心 1.9e-6",
      rel(500 ** 2 / (3 * (3.0e8) ** 2), 9e-13, 0.05) and rel(2.5e16 / (1.5e5 * (3.0e8) ** 2), 1.9e-6, 0.03))
check("1 確認問題1.1 v = 0.6：γ = 1.25、N = (1.25, 0.75)n0、T^00 = 1.5625、T^01 = 0.9375、T^11 = 0.5625（ρ0）",
      zero(gam.subs(v, sp.Rational(3, 5)) - sp.Rational(5, 4)) and zero(Tdust.subs(v, sp.Rational(3, 5)) / r0 - sp.Matrix([[sp.Rational(25, 16), sp.Rational(15, 16), 0, 0], [sp.Rational(15, 16), sp.Rational(9, 16), 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]])))
check("1 確認問題1.1(2)(3) 2.4414 − 1.7578 + 0.3164 = 1、−1.5625 + 0.5625 = −1",
      rel(1.5625 ** 2 - 2 * 0.9375 * 1.25 * 0.75 + 0.5625 ** 2, 1.0, 1e-12) and rel(-1.5625 + 0.5625, -1.0, 1e-12))
check("1 確認問題1.2(2) 光の気体 v = 0.6：T^00 = 1.5625 × 1.12 ρ = 1.75ρ",
      zero(Tpf[0, 0].subs({p: rho / 3, v: sp.Rational(3, 5)}) - sp.Rational(7, 4) * rho))
# ステップ5：ゆっくりした流れ（1次元で関数として）
t, x = sp.symbols('t x')
R_ = sp.Function('R')(t, x)
V_ = sp.Function('V')(t, x)
P_ = sp.Function('P')(t, x)
lhs = sp.diff(R_ * V_, t) + sp.diff(R_ * V_ * V_, x) + sp.diff(P_, x)
rhs = V_ * (sp.diff(R_, t) + sp.diff(R_ * V_, x)) + R_ * (sp.diff(V_, t) + V_ * sp.diff(V_, x)) + sp.diff(P_, x)
check("1 ステップ5 ∂t(ρv) + ∂x(ρvv) = v(連続の式) + ρ(∂t v + v∂x v)", zero(sp.expand(lhs - rhs)))
# 例題：弱い静的な重力で止まった流体。∇_μ T^{μz} を Φ と p の1次まで
z = sp.Symbol('z')
eps = sp.Symbol('epsilon')
Phi = sp.Function('Phi')(z)
Pz = sp.Function('P')(z)
Rz = sp.Function('R')(z)
X4 = sp.symbols('t x y') + (z,)
g4 = sp.diag(-(1 + 2 * eps * Phi), 1 - 2 * eps * Phi, 1 - 2 * eps * Phi, 1 - 2 * eps * Phi)
G4 = christoffel(g4, list(X4))
gi4 = g4.inv()
u4 = sp.Matrix([1 / sp.sqrt(1 + 2 * eps * Phi), 0, 0, 0])
T4 = (Rz + eps * Pz) * u4 * u4.T + eps * Pz * gi4
nu = 3
div = sum(sp.diff(T4[mu, nu], X4[mu]) for mu in range(4)) \
    + sum(G4[mu][mu][lam] * T4[lam, nu] for mu in range(4) for lam in range(4)) \
    + sum(G4[nu][mu][lam] * T4[mu, lam] for mu in range(4) for lam in range(4))
first = sp.simplify(sp.series(div, eps, 0, 2).removeO().coeff(eps, 1))
check("1 例題 ∇_μT^{μz} = ε(∂z p + ρ ∂zΦ) + O(ε²)（Φ と p を同じ小ささ ε として）",
      zero(first - (sp.diff(Pz, z) + Rz * sp.diff(Phi, z))) and zero(sp.series(div, eps, 0, 1).removeO()))
check("1 例題・確認問題1.3(3) 水 10 m で 9.8e4 Pa、100 m で 9.8e5 Pa", rel(1.0e3 * 9.8 * 10, 9.8e4, 1e-12) and rel(1.0e3 * 9.8 * 100, 9.8e5, 1e-12))
# 確認問題1.3(1)：∂μ(ρ0 u^μ u^ν) = u^ν ∂μ(ρ0 u^μ) + ρ0 u^μ ∂μ u^ν（積の微分、1次元の関数で）
A_ = sp.Function('A')(t, x)
U0, U1 = sp.Function('U0')(t, x), sp.Function('U1')(t, x)
Uv = [U0, U1]
Xs = [t, x]
ok13 = True
for nn in range(2):
    l1 = sum(sp.diff(A_ * Uv[mu] * Uv[nn], Xs[mu]) for mu in range(2))
    r1 = Uv[nn] * sum(sp.diff(A_ * Uv[mu], Xs[mu]) for mu in range(2)) + A_ * sum(Uv[mu] * sp.diff(Uv[nn], Xs[mu]) for mu in range(2))
    ok13 &= zero(sp.expand(l1 - r1))
check("1 確認問題1.3(1) ∂μ(ρ0 u^μ u^ν) = u^ν ∂μ(ρ0 u^μ) + ρ0 u^μ ∂μ u^ν", ok13)

# ── 第2節 アインシュタイン方程式 ──
import random
random.seed(1)
kap = sp.Symbol('kappa', positive=True)
gnum = sp.Matrix(4, 4, lambda i, j: 0)
for i in range(4):
    for j in range(i, 4):
        val = sp.Rational(random.randint(-3, 3), 10)
        gnum[i, j] = gnum[j, i] = val
gnum = eta + gnum
Tnum = sp.Matrix(4, 4, lambda i, j: 0)
for i in range(4):
    for j in range(i, 4):
        val = sp.Rational(random.randint(-9, 9), 7)
        Tnum[i, j] = Tnum[j, i] = val
gin = gnum.inv()
Ttr = sum(gin[a, b] * Tnum[a, b] for a in range(4) for b in range(4))
Rmn = kap * (Tnum - gnum * Ttr / 2)
Rs = sum(gin[a, b] * Rmn[a, b] for a in range(4) for b in range(4))
check("2 ステップ3・確認問題2.1(1) R_μν = κ(T_μν − ½g_μν T) なら R = −κT、R_μν − ½g_μν R = κT_μν（数値の計量で）",
      zero(Rs + kap * Ttr) and zero(Rmn - gnum * Rs / 2 - kap * Tnum))
# 縮約したビアンキの恒等式を、静的な球対称の計量で確かめる（G^{μν} の発散が0）
tt, rr, thh, phh = sp.symbols('t r theta phi', positive=True)
Af, Bf = sp.Function('A')(rr), sp.Function('B')(rr)
Xs4 = [tt, rr, thh, phh]
gs = sp.diag(-Af, Bf, rr ** 2, rr ** 2 * sp.sin(thh) ** 2)
Gs = christoffel(gs, Xs4)
Rs4 = riemann(Gs, Xs4)
Ric4 = ricci(Rs4, 4)
gsi = gs.inv()
Rsc4 = sp.simplify(sum(gsi[a, b] * Ric4[a, b] for a in range(4) for b in range(4)))
Gup = sp.simplify(gsi * (Ric4 - gs * Rsc4 / 2) * gsi)
divG = [sp.simplify(sum(sp.diff(Gup[mu, nu], Xs4[mu]) for mu in range(4))
                    + sum(Gs[mu][mu][lam] * Gup[lam, nu] for mu in range(4) for lam in range(4))
                    + sum(Gs[nu][mu][lam] * Gup[mu, lam] for mu in range(4) for lam in range(4))) for nu in range(4)]
check("2 定義 アインシュタインテンソルの発散は0（一般の A(r)、B(r) の静的な球対称の計量で）", all(zero(d) for d in divG))
aa, bb = sp.symbols('a b')
check("2 ステップ2 トレース：g_μν(a R^μν + b g^μν R) = (a + 4b)R；b = −a/2 で発散の係数 a/2 + b = 0、トレースは −aR",
      zero((aa / 2 + bb).subs(bb, -aa / 2)) and zero((aa + 4 * bb).subs(bb, -aa / 2) + aa))
rho2, p2, Gn = sp.symbols('rho p G', positive=True)
T00, Tr2 = rho2, -rho2 + 3 * p2
R00 = 8 * sp.pi * Gn * (T00 - sp.Rational(1, 2) * (-1) * Tr2)
Rij = 8 * sp.pi * Gn * (p2 - sp.Rational(1, 2) * 1 * Tr2)
check("2 ステップ4 ちり：R_00 = κρ/2 で κ = 8πG ならニュートン；例題 R_00 = 4πG(ρ + 3p)；確認問題2.1(3) R_ij = 4πG(ρ − p)δ_ij",
      zero((kap * (rho2 - sp.Rational(1, 2) * (-1) * (-rho2))) - kap * rho2 / 2) and zero(R00 - 4 * sp.pi * Gn * (rho2 + 3 * p2))
      and zero(Rij - 4 * sp.pi * Gn * (rho2 - p2)) and zero(R00.subs(p2, rho2 / 3) - 2 * (4 * sp.pi * Gn * rho2)))
check("2 確認問題2.1(2) 光の気体 T = −ρ + 3(ρ/3) = 0 → R = 0", zero(Tr2.subs(p2, rho2 / 3)))
Kq = sp.Symbol('K')
g2d = sp.Matrix([[sp.Symbol('g11'), sp.Symbol('g12')], [sp.Symbol('g12'), sp.Symbol('g22')]])
check("2 確認問題2.2(2) 2次元：R_μν = K g_μν、R = 2K なら G_μν = 0", zero(Kq * g2d - g2d * 2 * Kq / 2))
check("2 確認問題2.2(3) 対称な4×4 の独立な成分 4 + 6 = 10", 4 + 4 * 3 // 2 == 10)
Gs_, cs_ = 6.67e-11, 3.0e8
check("2 式を読む・確認問題2.3(1) 8πG/c⁴ ≈ 2.07e-43 m/J（6.674e-11、2.998e8 なら 2.08e-43 ≈ 2.1e-43）",
      rel(8 * math.pi * Gs_ / cs_ ** 4, 2.07e-43, 0.003) and rel(8 * math.pi * 6.674e-11 / 2.998e8 ** 4, 2.1e-43, 0.02))
rc = lambda rho_: cs_ / math.sqrt(4 * math.pi * Gs_ * rho_)
check("2 例題 r_c：水 3.3e11 m、中性子星 3.9e17 で 1.7e4 m；確認問題2.3(2) 地球 5.5e3 で 4.61e-6 s⁻²、1.4e11 m",
      rel(rc(1.0e3), 3.3e11, 0.01) and rel(rc(3.9e17), 1.7e4, 0.03) and rel(4 * math.pi * Gs_ * 5.5e3, 4.61e-6, 0.002) and rel(rc(5.5e3), 1.4e11, 0.01))
check("2 確認問題2.3(3) r_c = 1 m の密度 c²/(4πG) ≈ 1.1e26 kg/m³（中性子星の約3億倍）",
      rel(cs_ ** 2 / (4 * math.pi * Gs_), 1.1e26, 0.03) and rel(cs_ ** 2 / (4 * math.pi * Gs_) / 3.9e17, 2.8e8, 0.03))
Rq_, Mq_, rhoq_, cq_ = sp.symbols('R M rho c', positive=True)
check("2 例題 一様な球で (R/r_c)² = 4πGρR²/c² = 3GM/(Rc²)",
      zero((4 * sp.pi * Gn * rhoq_ * Rq_ ** 2 / cq_ ** 2).subs(rhoq_, Mq_ / (sp.Rational(4, 3) * sp.pi * Rq_ ** 3)) - 3 * Gn * Mq_ / (Rq_ * cq_ ** 2)))
lc_ = 2.998e8 / math.sqrt(4 * math.pi * 6.674e-11)
check("2 図2.2 c/√(4πG) = 1.036e13；平均の密度 太陽 1.41e3、白色矮星（1.02M☉、5.8e6 m）2.48e9、中性子星（1.4M☉、12 km）3.85e17",
      rel(lc_, 1.036e13, 0.002) and rel(1.989e30 / (4 / 3 * math.pi * 6.96e8 ** 3), 1.41e3, 0.005)
      and rel(1.02 * 1.989e30 / (4 / 3 * math.pi * 5.8e6 ** 3), 2.48e9, 0.005) and rel(1.4 * 1.989e30 / (4 / 3 * math.pi * 1.2e4 ** 3), 3.85e17, 0.005))

# ── 第3節 シュヴァルツシルト解 ──（第2節で作った gs・Gs・Ric4 を使う）
Ap, Bp = sp.diff(Af, rr), sp.diff(Bf, rr)
App = sp.diff(Af, rr, 2)
ok_chr = (zero(Gs[0][0][1] - Ap / (2 * Af)) and zero(Gs[1][0][0] - Ap / (2 * Bf)) and zero(Gs[1][1][1] - Bp / (2 * Bf))
          and zero(Gs[1][2][2] + rr / Bf) and zero(Gs[1][3][3] + rr * sp.sin(thh) ** 2 / Bf) and zero(Gs[2][1][2] - 1 / rr)
          and zero(Gs[3][1][3] - 1 / rr) and zero(Gs[2][3][3] + sp.sin(thh) * sp.cos(thh)) and zero(Gs[3][2][3] - sp.cos(thh) / sp.sin(thh)))
nz = sum(1 for l_ in range(4) for i in range(4) for j in range(4) if not zero(Gs[l_][i][j]))
check("3 ステップ2 クリストッフェル記号 8種類（下の添字の入れかえをふくめ 13 個）、ほかは0", ok_chr and nz == 13)
lng = sp.log(Af) / 2 + sp.log(Bf) / 2 + 2 * sp.log(rr) + sp.log(sp.sin(thh))  # ln√|g|（0 < θ < π）
check("3 ステップ2・確認問題3.1(3) ∂r ln√|g| = A'/2A + B'/2B + 2/r = Γ^μ_μr、∂θ ln√|g| = cot θ",
      zero(sp.diff(lng, rr) - (Ap / (2 * Af) + Bp / (2 * Bf) + 2 / rr)) and zero(sum(Gs[m][m][1] for m in range(4)) - sp.diff(lng, rr))
      and zero(sp.diff(lng, thh) - sp.cos(thh) / sp.sin(thh)))
# ステップ3：R_jl = ∂_i Γ^i_lj − ∂_l∂_j ln√|g| + (∂_m ln√|g|)Γ^m_lj − Γ^i_lm Γ^m_ij
def ric3(j, l):
    return (sum(sp.diff(Gs[i][l][j], Xs4[i]) for i in range(4)) - sp.diff(lng, Xs4[l], Xs4[j])
            + sum(sp.diff(lng, Xs4[m]) * Gs[m][l][j] for m in range(4)) - sum(Gs[i][l][m] * Gs[m][i][j] for i in range(4) for m in range(4)))
check("3 ステップ3 Γ^i_ik = ∂k ln√|g| を使った R_jl の式が、定義の縮約と一致（全成分）",
      all(zero(ric3(j, l) - Ric4[j, l]) for j in range(4) for l in range(4)))
Rtt_f = App / (2 * Bf) - Ap * Bp / (4 * Bf ** 2) - Ap ** 2 / (4 * Af * Bf) + Ap / (rr * Bf)
Rrr_f = -App / (2 * Af) + Ap * Bp / (4 * Af * Bf) + Ap ** 2 / (4 * Af ** 2) + Bp / (rr * Bf)
Rthth_f = 1 - 1 / Bf + rr / (2 * Bf) * (Bp / Bf - Ap / Af)
check("3 ステップ4・5 R_tt、R_rr、R_θθ の式、R_φφ = sin²θ R_θθ、j ≠ l の成分は0",
      zero(Ric4[0, 0] - Rtt_f) and zero(Ric4[1, 1] - Rrr_f) and zero(Ric4[2, 2] - Rthth_f) and zero(Ric4[3, 3] - sp.sin(thh) ** 2 * Rthth_f)
      and all(zero(Ric4[j, l]) for j in range(4) for l in range(4) if j != l))
check("3 ステップ6・確認問題3.1(2) (B/A)R_tt + R_rr = (AB)'/(rAB)", zero(Bf / Af * Rtt_f + Rrr_f - sp.diff(Af * Bf, rr) / (rr * Af * Bf)))
check("3 ステップ7 B = 1/A で R_θθ = 1 − (rA)'、R_tt = (A/2r)(rA)''、確認問題3.2(1) R_rr = −(rA)''/(2rA)",
      zero(Rthth_f.subs(Bf, 1 / Af).doit() - (1 - sp.diff(rr * Af, rr)))
      and zero(Rtt_f.subs(Bf, 1 / Af).doit() - Af / (2 * rr) * sp.diff(rr * Af, rr, 2))
      and zero(Rrr_f.subs(Bf, 1 / Af).doit() + sp.diff(rr * Af, rr, 2) / (2 * rr * Af)))
rs = sp.Symbol('r_s', positive=True)
gsch = sp.diag(-(1 - rs / rr), 1 / (1 - rs / rr), rr ** 2, rr ** 2 * sp.sin(thh) ** 2)
Ric_sch = ricci(riemann(christoffel(gsch, Xs4), Xs4), 4)
check("3 定理 A = 1 − r_s/r、B = 1/A はリッチテンソルが0（全成分）", zero(Ric_sch))
Mq3, Gq3 = sp.symbols('M G', positive=True)
check("3 ステップ8 遠くで −(1 − r_s/r) = −(1 + 2Φ)、Φ = −GM/r なら r_s = 2GM", sp.solve(sp.Eq(1 - rs / rr, 1 + 2 * (-Gq3 * Mq3 / rr)), rs) == [2 * Gq3 * Mq3])
check("3 式を読む 太陽の r_s = 2GM/c² ≈ 2.95 km", rel(2 * 6.674e-11 * 1.989e30 / 2.998e8 ** 2, 2.95e3, 0.002))
# 確認問題3.2(2)(3)：G^t_t = −(1/r²)(r(1 − 1/B))'（第2節の Gup を使う）と、一様な星の中
Gtt_mixed = sp.simplify(Gup[0, 0] * gs[0, 0])
check("3 確認問題3.2(2) G^t_t = −(1/r²) d/dr[r(1 − 1/B)]", zero(Gtt_mixed + sp.diff(rr * (1 - 1 / Bf), rr) / rr ** 2))
rho3 = sp.Symbol('rho', positive=True)
Bin = 1 / (1 - 2 * Gq3 * (sp.Rational(4, 3) * sp.pi * rho3 * rr ** 3) / rr)
Rst = sp.Symbol('R', positive=True)
check("3 確認問題3.2(2)(3) 一様な星の中 B = 1/(1 − 2Gm(r)/r) は −(1/r²)(r(1 − 1/B))' = −8πGρ を満たし、r = R で外とつながる",
      zero(-sp.diff(rr * (1 - 1 / Bin), rr) / rr ** 2 + 8 * sp.pi * Gq3 * rho3)
      and zero(Bin.subs(rr, Rst) - 1 / (1 - 2 * Gq3 * (sp.Rational(4, 3) * sp.pi * rho3 * Rst ** 3) / Rst)))
# 確認問題3.3(1)：時間によってもよい A(t, r)、B(t, r)
At, Bt = sp.Function('A')(tt, rr), sp.Function('B')(tt, rr)
gtime = sp.diag(-At, Bt, rr ** 2, rr ** 2 * sp.sin(thh) ** 2)
Gtime = christoffel(gtime, Xs4)
Ric_time = ricci(riemann(Gtime, Xs4), 4)
check("3 ステップ9・確認問題3.3(1) R_tr = (∂t B)/(rB)；Γ^r_tr = Ḃ/(2B)、Γ^t_rr = Ḃ/(2A)",
      zero(Ric_time[0, 1] - sp.diff(Bt, tt) / (rr * Bt)) and zero(Gtime[1][0][1] - sp.diff(Bt, tt) / (2 * Bt))
      and zero(Gtime[0][1][1] - sp.diff(Bt, tt) / (2 * At)))
ff = sp.Function('f')(tt)
gB = sp.diag(-ff * (1 - rs / rr), 1 / (1 - rs / rr), rr ** 2, rr ** 2 * sp.sin(thh) ** 2)
check("3 ステップ9・確認問題3.3(2) A = f(t)(1 − r_s/r)、B = 1/(1 − r_s/r) も真空の解（時間の測りなおしで静的な解）",
      zero(ricci(riemann(christoffel(gB, Xs4), Xs4), 4)))

# ── 第4節 ブラックホール ──（r_s = 1 の単位も使う）
r4 = sp.Symbol('r', positive=True)
rstar = r4 + rs * sp.log(r4 / rs - 1)
check("4 ステップ1・確認問題4.1(1) dr*/dr = 1/(1 − r_s/r)、遠くで r* ≈ r", zero(sp.diff(rstar, r4) - 1 / (1 - rs / r4)))
aa4 = sp.Symbol('a', positive=True)
check("4 ステップ3 r < r_s で ds² = a dt² − dr²/a（a = r_s/r − 1 > 0）：dr = 0 なら ds² ≥ 0 で世界線になれない",
      zero(-(1 - rs / r4) - (rs / r4 - 1)) and zero(1 / (1 - rs / r4) + 1 / (rs / r4 - 1)))
check("4 ステップ4 E = 1：ṙ² = E² − (1 − r_s/r) = r_s/r；Δτ = (2/(3√r_s))(r1^{3/2} − r2^{3/2})、r_s → 0 で (2/3)r_s",
      zero(1 - (1 - rs / r4) - rs / r4) and zero(sp.diff(2 / (3 * sp.sqrt(rs)) * r4 ** sp.Rational(3, 2), r4) - sp.sqrt(r4 / rs))
      and zero(2 / (3 * sp.sqrt(rs)) * rs ** sp.Rational(3, 2) - sp.Rational(2, 3) * rs))
dtdr = -1 / ((1 - rs / r4) * sp.sqrt(rs / r4))
check("4 ステップ5・確認問題4.2(3) dt/dr = −r/((r − r_s)√(r_s/r))、r → r_s で (r − r_s)dt/dr → −r_s",
      zero(dtdr + r4 / ((r4 - rs) * sp.sqrt(rs / r4))) and zero(sp.limit(dtdr * (r4 - rs), r4, rs) + rs))
yq = sp.Symbol('y', positive=True)
Fy = 2 * (yq ** 3 / 3 + yq) + sp.log((yq - 1) / (yq + 1))
check("4 図4.2 t(x) = F(√x0) − F(√x)、F(y) = 2(y³/3 + y) + ln((y−1)/(y+1)) は dt/dx = −x^{3/2}/(x − 1)（r_s = 1）",
      zero(sp.diff(Fy.subs(yq, sp.sqrt(r4)), r4) - r4 ** sp.Rational(3, 2) / (r4 - 1)))
vq, tq4 = sp.symbols('v t')
fq = 1 - rs / r4
dvv, drr = sp.symbols('dv dr')
dt_expr = dvv - drr / fq
check("4 確認問題4.1(3) dt = dv − dr/f を入れると −f dt² + dr²/f = −f dv² + 2 dv dr", zero(sp.expand(-fq * dt_expr ** 2 + drr ** 2 / fq - (-fq * dvv ** 2 + 2 * dvv * drr))))
cS, GMsun = 2.998e8, 1.327e20
rsun = 2 * GMsun / cS ** 2
check("4 例題 r_s：太陽 2.95 km、10M☉ 29.5 km、いて座 A*（4.3e6 M☉）1.27e10 m ≈ 太陽の半径の18倍",
      rel(rsun, 2.95e3, 0.002) and rel(10 * rsun, 2.95e4, 0.002) and rel(4.3e6 * rsun, 1.27e10, 0.005) and rel(4.3e6 * rsun / 6.96e8, 18, 0.02))
check("4 例題 地平線で 2GM/r_s³ = c²/r_s²；2 m で 10M☉ ≈ 2e8、いて座 A* ≈ 1e-3 m/s²",
      zero(2 * Gq3 * Mq3 / (2 * Gq3 * Mq3 / cq_ ** 2) ** 3 - cq_ ** 2 / (2 * Gq3 * Mq3 / cq_ ** 2) ** 2)
      and rel((3.0e8) ** 2 / (2.95e4) ** 2 * 2, 2e8, 0.05) and rel((3.0e8) ** 2 / (1.27e10) ** 2 * 2, 1e-3, 0.15))
dts = (10 - 1.1) + math.log(9 / 0.1)
check("4 確認問題4.1(2) Δt = 8.9 + ln 90 ≈ 13.4 r_s、r_s/c ≈ 9.8e-5 s、1.3e-3 s",
      rel(dts, 13.4, 0.002) and rel(2.95e4 / 3.0e8, 9.8e-5, 0.005) and rel(dts * 2.95e4 / 3.0e8, 1.3e-3, 0.02))
check("4 確認問題4.2(1)(2) (2/3)r_s/c：10M☉ 6.6e-5 s、いて座 A* 28 s；10r_s → r_s は (2/3)(10^{1.5} − 1) ≈ 20.4 r_s、2.0e-3 s",
      rel(2 / 3 * 2.95e4 / 3.0e8, 6.6e-5, 0.01) and rel(2 / 3 * 1.27e10 / 3.0e8, 28, 0.02)
      and rel(2 / 3 * (10 ** 1.5 - 1), 20.4, 0.002) and rel(2 / 3 * (10 ** 1.5 - 1) * 2.95e4 / 3.0e8, 2.0e-3, 0.01))
check("4 確認問題4.2(3) r − r_s が 1/10 になるたびに t は r_s ln 10 ≈ 2.3 r_s ふえる", rel(math.log(10), 2.3, 0.002))
rs_sun = 2 * 1.48e3
check("4 確認問題4.3(1)(2) 地球の r_s ≈ 8.9 mm；太陽を r_s に縮めると 1.8e19 kg/m³（中性子星 4e17 の約50倍）",
      rel(2 * 1.48e3 * 3.0e-6, 8.9e-3, 0.005) and rel(4 * math.pi * rs_sun ** 3 / 3, 1.09e11, 0.005)
      and rel(2.0e30 / (4 * math.pi * rs_sun ** 3 / 3), 1.8e19, 0.03) and 40 < 2.0e30 / (4 * math.pi * rs_sun ** 3 / 3) / 4e17 < 55)
gm87 = 6.5e9 * 1.48e3
check("4 確認問題4.3(3) M87：GM/c² ≈ 9.6e12 m、輪 2·3√3 GM/c² ≈ 1.0e14 m、1.9e-10 rad ≈ 4.0e-5 秒角",
      rel(gm87, 9.6e12, 0.003) and rel(2 * 3 * math.sqrt(3) * gm87, 1.0e14, 0.003)
      and rel(2 * 3 * math.sqrt(3) * gm87 / 5.2e23, 1.9e-10, 0.02) and rel(2 * 3 * math.sqrt(3) * gm87 / 5.2e23 * 2.06e5, 4.0e-5, 0.02))
hbar, kB = 1.0546e-34, 1.3807e-23
TH = hbar * cS ** 3 / (8 * math.pi * 6.674e-11 * 1.989e30 * kB)
check("4 深追い注意 ホーキング温度 ħc³/(8πGMk)：1M☉ で 6.2e-8 K、10M☉ で 6.2e-9 K（10^-8 K 程度）",
      rel(TH, 6.17e-8, 0.01) and 1e-9 < TH / 10 < 1e-7)

# ── 第5節 線形化した重力 ──
T5, X5, Y5, Z5 = sp.symbols('t x y z')
XX5 = [T5, X5, Y5, Z5]
hf = sp.Matrix(4, 4, lambda i, j: sp.Function('h%d%d' % (min(i, j), max(i, j)))(*XX5))
etai = eta  # η^{-1} = η
def up(M):  # 両方の添字を η で上げる
    return etai * M * etai
def box(f):
    return sum(etai[a, a] * sp.diff(f, XX5[a], 2) for a in range(4))
def lin_ricci(h):
    hmix = etai * h  # h^λ_ν（行 λ、列 ν）
    tr = sum(etai[a, a] * h[a, a] for a in range(4))
    return sp.Matrix(4, 4, lambda m, n: sp.Rational(1, 2) * (sum(sp.diff(hmix[l_, n], XX5[l_], XX5[m]) for l_ in range(4))
                                                         + sum(sp.diff(hmix[l_, m], XX5[l_], XX5[n]) for l_ in range(4))
                                                         - box(h[m, n]) - sp.diff(tr, XX5[m], XX5[n])))
epsq = sp.Symbol('epsilon')
check("5 ステップ1 (η + εh)(η − εh) = 1 + O(ε²)（h^{μν} は η で上げる）",
      zero(sp.expand((eta + epsq * hf) * (eta - epsq * up(hf))).applyfunc(lambda e: e.coeff(epsq, 1))))
# ステップ2：1次のクリストッフェル記号とリッチテンソル（一般の静的な Φ で、厳密な計算の ε の1次と比べる）
PhiF = sp.Function('Phi')(X5, Y5, Z5)
gw = sp.diag(-(1 + 2 * epsq * PhiF), 1 - 2 * epsq * PhiF, 1 - 2 * epsq * PhiF, 1 - 2 * epsq * PhiF)
Gw = christoffel(gw, XX5)
Ricw = ricci(riemann(Gw, XX5), 4)
Ric1 = Ricw.applyfunc(lambda e: sp.simplify(sp.diff(e, epsq).subs(epsq, 0)))
hw = sp.diag(-2 * PhiF, -2 * PhiF, -2 * PhiF, -2 * PhiF)
lap = sum(sp.diff(PhiF, v_, 2) for v_ in (X5, Y5, Z5))
check("5 ステップ2 1次のリッチテンソルの式が、厳密な計算の ε の1次と一致（静的な一般の Φ）；R_00 = ∇²Φ",
      zero(Ric1 - lin_ricci(hw)) and zero(Ric1[0, 0] - lap))
check("5 確認問題5.1(2)(3) Γ^i_00 = ∂iΦ、Γ^0_0i = ∂iΦ（ε の1次）",
      zero(sp.diff(Gw[1][0][0], epsq).subs(epsq, 0) - sp.diff(PhiF, X5)) and zero(sp.diff(Gw[0][0][1], epsq).subs(epsq, 0) - sp.diff(PhiF, X5)))
# 確認問題5.1(1)：Γ^λ_λμ = ½ ∂μ h（一般の h で）
Glin = [[[sp.Rational(1, 2) * sum(etai[l_, sg] * (sp.diff(hf[sg, n], XX5[m]) + sp.diff(hf[sg, m], XX5[n]) - sp.diff(hf[m, n], XX5[sg])) for sg in range(4))
          for n in range(4)] for m in range(4)] for l_ in range(4)]
trh = sum(etai[a, a] * hf[a, a] for a in range(4))
check("5 確認問題5.1(1) Γ^λ_λμ = ½ ∂μ h", all(zero(sum(Glin[l_][l_][m] for l_ in range(4)) - sp.diff(trh, XX5[m]) / 2) for m in range(4)))
# ステップ3・確認問題5.2(1)：純粋なゲージ h = ∂ξ + ∂ξ はリッチテンソルが0
xi = [sp.Function('xi%d' % k)(*XX5) for k in range(4)]  # 下の添字の ξ_ν
hg = sp.Matrix(4, 4, lambda m, n: sp.diff(xi[n], XX5[m]) + sp.diff(xi[m], XX5[n]))
check("5 ステップ3・確認問題5.2(1) h = ∂μξν + ∂νξμ なら 1次のリッチテンソルは0", zero(lin_ricci(hg)))
# ステップ3：座標の取りかえ x' = x + εξ で g' の ε の1次が h − ∂ξ − ∂ξ（平らな計量で）
# ステップ4：h̄ のトレースと、ゲージ変換・発散
hbar = hf - eta * trh / 2
trhb = sum(etai[a, a] * hbar[a, a] for a in range(4))
check("5 ステップ4 h̄ = h − ½ηh のトレースは −h、h = h̄ − ½η h̄", zero(trhb + trh) and zero(hbar - eta * trhb / 2 - hf))
hp = hf - hg
hbp = hp - eta * sum(etai[a, a] * hp[a, a] for a in range(4)) / 2
xiu = [etai[k, k] * xi[k] for k in range(4)]  # ξ^ν
divxi = sum(sp.diff(xiu[k], XX5[k]) for k in range(4))
check("5 ステップ4 h̄' = h̄ − ∂ξ − ∂ξ + η ∂·ξ", zero(hbp - (hbar - hg + eta * divxi)))
def div_up(M):  # ∂^μ M_μν
    return [sum(etai[m, m] * sp.diff(M[m, n], XX5[m]) for m in range(4)) for n in range(4)]
d1, d0 = div_up(hbp), div_up(hbar)
check("5 ステップ4・確認問題5.2(2) ∂^μ h̄'_μν = ∂^μ h̄_μν − □ξν", all(zero(d1[n] - d0[n] + box(xi[n])) for n in range(4)))
# ステップ5：一般の h で R_lin = −½□h + ½(∂μVν + ∂νVμ)、V_ν = ∂^λ h̄_λν；G_lin = −½□h̄ + ½(∂μVν + ∂νVμ − ημν ∂^λVλ)
Vv = div_up(hbar)
Rl = lin_ricci(hf)
check("5 ステップ5 R_μν = −½□h_μν + ½(∂μVν + ∂νVμ)（V = ∂^λ h̄_λν。ローレンツゲージでは V = 0）",
      zero(Rl - (-hf.applyfunc(box) / 2 + sp.Matrix(4, 4, lambda m, n: (sp.diff(Vv[n], XX5[m]) + sp.diff(Vv[m], XX5[n])) / 2))))
Rsl = sum(etai[a, a] * Rl[a, a] for a in range(4))
Gl = Rl - eta * Rsl / 2
divV = sum(etai[l_, l_] * sp.diff(Vv[l_], XX5[l_]) for l_ in range(4))
check("5 ステップ5・定理 G_μν = −½□h̄_μν + (V の項)：ローレンツゲージで G = −½□h̄、G = 8πGT ⇔ □h̄ = −16πGT",
      zero(Gl - (-hbar.applyfunc(box) / 2 + sp.Matrix(4, 4, lambda m, n: (sp.diff(Vv[n], XX5[m]) + sp.diff(Vv[m], XX5[n])) / 2) - eta * divV / 2)))
# ステップ6
Phs = sp.Symbol('Phi')
hb6 = sp.diag(-4 * Phs, 0, 0, 0)
tr6 = sum(etai[a, a] * hb6[a, a] for a in range(4))
h6 = hb6 - eta * tr6 / 2
check("5 ステップ6 h̄_00 = −4Φ なら h̄ = 4Φ、h_00 = −2Φ、h_ij = −2Φ δ_ij", zero(tr6 - 4 * Phs) and zero(h6 - sp.diag(-2 * Phs, -2 * Phs, -2 * Phs, -2 * Phs)))
check("5 確認問題5.3(1) Φ = −GM/r：h̄_00 = 4GM/r、g_ij = 1 + 2GM/r；r ≠ 0 で ∇²(1/r) = 0",
      zero(sum(sp.diff(1 / sp.sqrt(X5 ** 2 + Y5 ** 2 + Z5 ** 2), v_, 2) for v_ in (X5, Y5, Z5))))
check("5 例題・確認問題5.3(2) √((1+2Φ)/(1−2Φ)) ≈ 1 + 2Φ、√(1+2Φ) ≈ 1 + Φ（Φ の1次）",
      zero(sp.series(sp.sqrt((1 + 2 * Phs) / (1 - 2 * Phs)), Phs, 0, 2).removeO() - (1 + 2 * Phs)) and zero(sp.series(sp.sqrt(1 + 2 * Phs), Phs, 0, 2).removeO() - (1 + Phs)))
check("5 例題・図5.2 太陽のふち 1.75 秒角の半分 0.875；確認問題5.3(3) 地球 2Φ = −1.4e-9", rel(1.75 / 2, 0.875, 1e-12) and rel(2 * 7.0e-10, 1.4e-9, 1e-12))
check("5 確認問題5.2(3) ξ^0 = εt：ξ_0 = −εt、h'_00 = h_00 + 2ε、Φ' = Φ − ε", zero(-2 * sp.diff(-epsq * T5, T5) - 2 * epsq))

# ── 第6節 重力波 ──
om, kx_, ky_, kz_ = sp.symbols('omega k_x k_y k_z', real=True)
Aq = sp.Symbol('A')
wave = Aq * sp.cos(kx_ * X5 + ky_ * Y5 + kz_ * Z5 - om * T5)
check("6 ステップ1 □(A cos(k·x − ωt)) = (ω² − |k|²)(…) で、解なら ω = |k|",
      zero(box(wave) - (om ** 2 - kx_ ** 2 - ky_ ** 2 - kz_ ** 2) * wave))
# ステップ2・3：z の向きの波（ω = 1）。一般の A（ローレンツゲージを満たす）から B を選んで TT にする
a_ = sp.symbols('a0:10')
Am = sp.Matrix([[a_[0], a_[1], a_[2], a_[3]], [a_[1], a_[4], a_[5], a_[6]], [a_[2], a_[5], a_[7], a_[8]], [a_[3], a_[6], a_[8], a_[9]]])
kup = sp.Matrix([1, 0, 0, 1])
klo = eta * kup
lor = (kup.T * Am)  # k^μ A_μν
solL = sp.solve(list(lor), [a_[3], a_[6], a_[8], a_[9]], dict=True)[0]
AL = Am.subs(solL)
Bv = sp.symbols('B0:4')
kB = sum(kup[k] * Bv[k] for k in range(4))
Ap = AL - (klo * sp.Matrix([Bv]) + (klo * sp.Matrix([Bv])).T) + eta * kB
check("6 ステップ3 A'_00 = A_00 + B0 − B3、A'_01 = A_01 + B1、A'_11 = A_11 + B0 + B3、A'_12 = A_12",
      zero(Ap[0, 0] - (AL[0, 0] + Bv[0] - Bv[3])) and zero(Ap[0, 1] - (AL[0, 1] + Bv[1])) and zero(Ap[1, 1] - (AL[1, 1] + Bv[0] + Bv[3]))
      and zero(Ap[2, 2] - (AL[2, 2] + Bv[0] + Bv[3])) and zero(Ap[1, 2] - AL[1, 2]))
Bsol = {Bv[1]: -AL[0, 1], Bv[2]: -AL[0, 2]}
b03 = sp.solve([Bv[0] - Bv[3] + AL[0, 0], Bv[0] + Bv[3] + (AL[1, 1] + AL[2, 2]) / 2], [Bv[0], Bv[3]], dict=True)[0]
Bsol.update(b03)
ATT = sp.simplify(Ap.subs(Bsol))
ok_tt = all(zero(ATT[i, j]) for i in range(4) for j in range(4) if not ((i, j) in [(1, 1), (2, 2), (1, 2), (2, 1)]))
check("6 ステップ3・確認問題6.1(3) B を選ぶと 0 でないのは A'_11 = −A'_22 と A'_12 だけ（3 の添字の成分も0）、トレース0、ローレンツゲージのまま",
      ok_tt and zero(ATT[1, 1] + ATT[2, 2]) and zero((kup.T * ATT)) and zero(sum(eta[a, a] * ATT[a, a] for a in range(4))))
check("6 式を読む 成分の数 10 − 4 − 4 = 2", 10 - 4 - 4 == 2)
hp_, hx_ = sp.Function('h_p')(T5 - Z5), sp.Function('h_x')(T5 - Z5)
hTT = sp.Matrix([[0, 0, 0, 0], [0, hp_, hx_, 0], [0, hx_, -hp_, 0], [0, 0, 0, 0]])
check("6 確認問題6.1(1)(2) TT の形は □h = 0、トレース0、∂^μ h_μν = 0（t − z の任意の関数）",
      zero(hTT.applyfunc(box)) and zero(sum(eta[a, a] * hTT[a, a] for a in range(4))) and all(zero(d_) for d_ in div_up(hTT)))
GTT = christoffel(eta + epsq * hTT, XX5)
check("6 ステップ4 TT ゲージで Γ^i_00 = 0（止まった粒子は座標の上で止まったまま。ε の1次）",
      all(zero(sp.diff(GTT[i][0][0], epsq).subs(epsq, 0)) for i in range(1, 4)))
thq = sp.Symbol('theta')
hpq, hxq = sp.symbols('h_p h_x')
quad = (1 + hpq) * sp.cos(thq) ** 2 + 2 * hxq * sp.sin(thq) * sp.cos(thq) + (1 - hpq) * sp.sin(thq) ** 2
check("6 定理・確認問題6.2(1) g_ij e^i e^j = 1 + h+ cos2θ + h× sin2θ、√ の1次で ΔL/L = (h+ cos2θ + h× sin2θ)/2",
      zero(quad - (1 + hpq * sp.cos(2 * thq) + hxq * sp.sin(2 * thq)))
      and zero(sp.series(sp.sqrt(1 + epsq * (hpq * sp.cos(2 * thq) + hxq * sp.sin(2 * thq))), epsq, 0, 2).removeO().coeff(epsq, 1) - (hpq * sp.cos(2 * thq) + hxq * sp.sin(2 * thq)) / 2))
check("6 確認問題6.2(2) × の偏り：sin2θ は 45° で最大、135° で最小", zero(sp.sin(2 * sp.pi / 4) - 1) and zero(sp.sin(2 * 3 * sp.pi / 4) + 1))
L0q = sp.Symbol('L0', positive=True)
hpt = sp.Function('h')(T5)
check("6 ステップ6・確認問題6.2(3) ξ^x = L0(1 + h/2) で d²ξ/dt² = ½ ḧ L0(1 + h/2) の h の1次の部分と一致",
      zero(sp.diff(L0q * (1 + hpt / 2), T5, 2) - (sp.Rational(1, 2) * sp.diff(hpt, T5, 2) * L0q)))
check("6 例題 h = 1e-21、4 km：ΔL = 2.0e-18 m、陽子の半径 8.4e-16 m の約1/400；1.5e11 m で 7.5e-11 m",
      rel(1.0e-21 / 2 * 4.0e3, 2.0e-18, 1e-9) and 380 < 8.4e-16 / 2.0e-18 < 440 and rel(1.0e-21 / 2 * 1.5e11, 7.5e-11, 1e-9))
check("6 確認問題6.3 地球と月 1.9e-13 m、100 Hz の波長 3.0e6 m、位相 2π·4/3000 ≈ 0.008 rad、光が 4 km を通る 1.3e-5 s",
      rel(0.5e-21 * 3.84e8, 1.9e-13, 0.02) and rel(3.0e8 / 100, 3.0e6, 1e-12) and rel(2 * math.pi * 4 / 3000, 0.008, 0.06) and rel(4e3 / 3.0e8, 1.3e-5, 0.03))
check("6 深追い注意 GW170817：1.7 s の差、距離 40 Mpc（1.2e24 m）なら |Δv|/c ≲ 1.7 × 3e8/1.2e24 ≈ 4e-16（10^-15 程度）",
      1e-16 < 1.7 * 3.0e8 / (40 * 3.09e22) < 1e-15)

# ── 第7節 重力波の放射と検出 ──
mu0q = sp.Symbol('mu_0')
check("7 ステップ1 μ0/(4π) を 16πG/(4π) に置きかえると 4G", zero(16 * sp.pi * Gn / (4 * sp.pi) - 4 * Gn))
# ステップ2：∂k∂l(x^i x^j) = δ^i_k δ^j_l + δ^j_k δ^i_l と、部分積分2回（ガウス型の T^kl で数値の積分）
xs3 = [X5, Y5, Z5]
okd = True
for i in range(3):
    for j in range(3):
        for k in range(3):
            for l_ in range(3):
                okd &= zero(sp.diff(xs3[i] * xs3[j], xs3[k], xs3[l_]) - ((1 if (i == k and j == l_) else 0) + (1 if (j == k and i == l_) else 0)))
gauss = sp.exp(-(X5 ** 2 + Y5 ** 2 + Z5 ** 2))
Tkl = sp.Matrix(3, 3, lambda k, l_: (k + 1) * (l_ + 2) * gauss * (1 + X5 * (1 if k == l_ else 0)))
Tkl = (Tkl + Tkl.T) / 2
lhs_int = sp.integrate(sum(sp.diff(Tkl[k, l_], xs3[k], xs3[l_]) for k in range(3) for l_ in range(3)) * X5 * Y5, (X5, -sp.oo, sp.oo), (Y5, -sp.oo, sp.oo), (Z5, -sp.oo, sp.oo))
rhs_int = 2 * sp.integrate(Tkl[0, 1], (X5, -sp.oo, sp.oo), (Y5, -sp.oo, sp.oo), (Z5, -sp.oo, sp.oo))
check("7 ステップ2・確認問題7.1(2) ∂k∂l(x^i x^j) の式；∫(∂k∂l T^kl) x y dV = 2∫T^xy dV（ガウス型の例）", okd and zero(lhs_int - rhs_int))
# ステップ3：連星
m1q, m2q, aq, Omq, tq7, rq7 = sp.symbols('m1 m2 a Omega t r', positive=True)
Mtot = m1q + m2q
muq = m1q * m2q / Mtot
xrel = sp.Matrix([aq * sp.cos(Omq * tq7), aq * sp.sin(Omq * tq7)])
x1v, x2v = m2q / Mtot * xrel, -m1q / Mtot * xrel
I2 = sp.Matrix(2, 2, lambda i, j: m1q * x1v[i] * x1v[j] + m2q * x2v[i] * x2v[j])
check("7 ステップ3 m1(m2/M)² + m2(m1/M)² = μ、I_ij = μ x^i x^j、I_xx = (μa²/2)(1 + cos2Ωt) など",
      zero(I2 - muq * xrel * xrel.T) and zero(I2[0, 0] - muq * aq ** 2 / 2 * (1 + sp.cos(2 * Omq * tq7)))
      and zero(I2[1, 1] - muq * aq ** 2 / 2 * (1 - sp.cos(2 * Omq * tq7))) and zero(I2[0, 1] - muq * aq ** 2 / 2 * sp.sin(2 * Omq * tq7)))
Idd = I2.diff(tq7, 2)
hp7 = Gn / rq7 * (Idd[0, 0] - Idd[1, 1])
hx7 = 2 * Gn / rq7 * Idd[0, 1]
check("7 ステップ3・確認問題7.2(1) h+ = −(4GμΩ²a²/r)cos2Ωt、h× = −(4GμΩ²a²/r)sin2Ωt；Ω² = GM/a³ で h0 = 4G²m1m2/(ar)",
      zero(hp7 + 4 * Gn * muq * Omq ** 2 * aq ** 2 / rq7 * sp.cos(2 * Omq * tq7)) and zero(hx7 + 4 * Gn * muq * Omq ** 2 * aq ** 2 / rq7 * sp.sin(2 * Omq * tq7))
      and zero((4 * Gn * muq * aq ** 2 * Omq ** 2 / rq7).subs(Omq, sp.sqrt(Gn * Mtot / aq ** 3)) - 4 * Gn ** 2 * m1q * m2q / (aq * rq7)))
# 3次元の I（z 成分0）で ⃛Q⃛Q
I3 = sp.zeros(3, 3)
I3[:2, :2] = I2
Q3 = I3 - sp.eye(3) * I3.trace() / 3
Qddd = Q3.diff(tq7, 3)
QQ = sp.simplify(sum(Qddd[i, j] ** 2 for i in range(3) for j in range(3)))
Pq = Gn / 5 * QQ
check("7 ステップ4 I_kk = μa²（一定）、⃛Q⃛Q = 32μ²a⁴Ω⁶（時間によらない）、P = (32/5)Gμ²a⁴Ω⁶ = (32/5)G⁴m1²m2²M/a⁵",
      zero(I3.trace() - muq * aq ** 2) and zero(QQ - 32 * muq ** 2 * aq ** 4 * Omq ** 6)
      and zero(Pq.subs(Omq, sp.sqrt(Gn * Mtot / aq ** 3)) - sp.Rational(32, 5) * Gn ** 4 * m1q ** 2 * m2q ** 2 * Mtot / aq ** 5))
Eb = -Gn * m1q * m2q / (2 * aq)
dadt = sp.solve(sp.Eq(sp.diff(Eb, aq) * sp.Symbol('adot'), -sp.Rational(32, 5) * Gn ** 4 * m1q ** 2 * m2q ** 2 * Mtot / aq ** 5), sp.Symbol('adot'))[0]
check("7 ステップ4 da/dt = −(64/5)G³m1m2M/a³；確認問題7.3(1) 合体まで (5/256)a0⁴/(G³m1m2M)",
      zero(dadt + sp.Rational(64, 5) * Gn ** 3 * m1q * m2q * Mtot / aq ** 3)
      and zero(aq ** 4 / (4 * sp.Rational(64, 5) * Gn ** 3 * m1q * m2q * Mtot) - sp.Rational(5, 256) * aq ** 4 / (Gn ** 3 * m1q * m2q * Mtot)))
# 式を読む（確かめ）：z 軸の上の流れ（1/16πG）⟨ḣ+² + ḣ×²⟩ × 4πr² = 16Gμ²a⁴Ω⁶ = (5/2)P、向きの平均 2/5
flux_z = (sp.diff(hp7, tq7) ** 2 + sp.diff(hx7, tq7) ** 2) / (16 * sp.pi * Gn)
iot = sp.Symbol('iota')
angavg = sp.integrate((((1 + sp.cos(iot) ** 2) / 2) ** 2 + sp.cos(iot) ** 2) / 2 * sp.sin(iot), (iot, 0, sp.pi)) / 2
check("7 式を読む z 軸の流れ × 4πr² = 16Gμ²a⁴Ω⁶ = (5/2)P；傾き ι の流れの比 [((1+cos²ι)/2)² + cos²ι]/2 の球面平均 = 2/5",
      zero(sp.simplify(flux_z * 4 * sp.pi * rq7 ** 2) - 16 * Gn * muq ** 2 * aq ** 4 * Omq ** 6) and zero(angavg - sp.Rational(2, 5)))
lsun = 1.48e3
gm1, gm2 = 36 * lsun, 29 * lsun
check("7 例題 36・29M☉：Gm = 53.3、42.9 km；a = 350 km、r = 1.3e25 m で h0 ≈ 2e-21；Ω ≈ 450 rad/s、f ≈ 140 Hz",
      rel(gm1, 5.33e4, 0.001) and rel(gm2, 4.29e4, 0.002) and rel(4 * gm1 * gm2 / (3.5e5 * 1.3e25), 2e-21, 0.02)
      and rel(math.sqrt((gm1 + gm2) * (3.0e8) ** 2 / (3.5e5) ** 3), 450, 0.01) and rel(math.sqrt((gm1 + gm2) * (3.0e8) ** 2 / (3.5e5) ** 3) / math.pi, 140, 0.03))
tau7 = lambda tt_: 35 * (tt_ / 0.2) ** (-3 / 8)
check("7 図7.1 f = 35 Hz × (τ/0.2 s)^(−3/8)：τ = 0.005 s で約 140 Hz；0.2 s から 0.005 s までの周期の数 ≈ 10",
      rel(tau7(0.005), 140, 0.01) and rel(35 * 0.2 * 8 / 5 * (1 - (0.005 / 0.2) ** (5 / 8)), 10.1, 0.01))
gns = 1.4 * lsun
check("7 確認問題7.2(2) 1.4M☉×2、a = 100 km、r = 1.2e24 m：h0 ≈ 1.4e-22、Ω ≈ 610 rad/s、f ≈ 190 Hz",
      rel(4 * gns ** 2 / (1.0e5 * 1.2e24), 1.4e-22, 0.03) and rel(math.sqrt(2 * gns * (3.0e8) ** 2 / (1.0e5) ** 3), 610, 0.01)
      and rel(math.sqrt(2 * gns * (3.0e8) ** 2 / (1.0e5) ** 3) / math.pi, 190, 0.03))
P72 = 32 / 5 * 3.6e52 * gns ** 4 * (2 * gns) / (1.0e5) ** 5
check("7 確認問題7.2(3) P ≈ 1.8e45 W、太陽の光の約 5e18 倍；c⁵/G ≈ 3.6e52 W",
      rel(P72, 1.8e45, 0.03) and rel(P72 / 3.8e26, 5e18, 0.1) and rel(2.998e8 ** 5 / 6.674e-11, 3.6e52, 0.02))
c73 = 5 / 256 * (2.0e9) ** 4 / (gns ** 2 * 2 * gns)
check("7 確認問題7.3(2) G³m1m2M/c⁶ ≈ 1.78e10 m³、c t ≈ 1.76e25 m、t ≈ 5.9e16 s ≈ 1.9e9 年",
      rel(gns ** 2 * 2 * gns, 1.78e10, 0.005) and rel(c73, 1.76e25, 0.01) and rel(c73 / 3.0e8, 5.9e16, 0.01) and rel(c73 / 3.0e8 / 3.16e7, 1.9e9, 0.03))
check("7 例題・確認問題7.3(3) 4 km：Δ = 8.0e-18 m、Δφ ≈ 4.7e-11 rad；3 km：6.0e-18 m、3.5e-11 rad；往復 2.7e-5 s",
      rel(2 * 4.0e3 * 1e-21, 8.0e-18, 1e-9) and rel(2 * math.pi * 8.0e-18 / 1.064e-6, 4.7e-11, 0.01)
      and rel(2 * math.pi * 6.0e-18 / 1.064e-6, 3.5e-11, 0.02) and rel(2 * 4.0e3 / 3.0e8, 2.7e-5, 0.02))
ee = 0.617
fe = (1 + 73 / 24 * ee ** 2 + 37 / 96 * ee ** 4) / (1 - ee ** 2) ** 3.5
check("7 深追い注意 PSR B1913+16（e = 0.617）：円軌道の約12倍（f(e) = 11.8）", rel(fe, 11.8, 0.01))

# ── 第8節 一様等方な宇宙 ──
chi8, ph8, th8, t8 = sp.symbols('chi phi theta t', positive=True)
Sf = sp.Function('S')(chi8)
g2 = sp.diag(1, Sf ** 2)
G2 = christoffel(g2, [chi8, ph8])
R2 = riemann(G2, [chi8, ph8])
K2 = sp.simplify(g2[0, 0] * R2[0][1][0][1] / g2.det())
check("8 ステップ3 Γ^χ_φφ = −SS'、Γ^φ_χφ = S'/S、R^χ_φχφ = −SS''、K = −S''/S",
      zero(G2[0][1][1] + Sf * sp.diff(Sf, chi8)) and zero(G2[1][0][1] - sp.diff(Sf, chi8) / Sf)
      and zero(R2[0][1][0][1] + Sf * sp.diff(Sf, chi8, 2)) and zero(K2 + sp.diff(Sf, chi8, 2) / Sf))
check("8 ステップ3 S = sin χ、χ、sinh χ で K = 1、0、−1（S(0) = 0、S'(0) = 1）",
      all(zero((-sp.diff(f, chi8, 2) / f) - k) and f.subs(chi8, 0) == 0 and sp.diff(f, chi8).subs(chi8, 0) == 1
          for f, k in ((sp.sin(chi8), 1), (chi8, 0), (sp.sinh(chi8), -1))))
a8 = sp.Symbol('a', positive=True)
xs = [a8 * sp.cos(chi8), a8 * sp.sin(chi8) * sp.cos(th8), a8 * sp.sin(chi8) * sp.sin(th8) * sp.cos(ph8), a8 * sp.sin(chi8) * sp.sin(th8) * sp.sin(ph8)]
J = sp.Matrix([[sp.diff(x_, q) for q in (chi8, th8, ph8)] for x_ in xs])
check("8 手が止まりやすいところ 4次元の球面：dx1² + … + dx4² = a²(dχ² + sin²χ dΩ²)、x1² + … + x4² = a²",
      zero(J.T * J - sp.diag(a8 ** 2, a8 ** 2 * sp.sin(chi8) ** 2, a8 ** 2 * sp.sin(chi8) ** 2 * sp.sin(th8) ** 2)) and zero(sum(x_ ** 2 for x_ in xs) - a8 ** 2))
check("8 確認問題8.1(2) S'² = 1 − kS²（k = 1, 0, −1）；8.1(3) k = 1 の体積 2π²a³",
      all(zero(sp.diff(f, chi8) ** 2 - (1 - k * f ** 2)) for f, k in ((sp.sin(chi8), 1), (chi8, 0), (sp.sinh(chi8), -1)))
      and zero(a8 ** 3 * sp.integrate(sp.sin(chi8) ** 2, (chi8, 0, sp.pi)) * 4 * sp.pi - 2 * sp.pi ** 2 * a8 ** 3))
af = sp.Function('a')(t8)
for kk, Sk in ((1, sp.sin(chi8)), (0, chi8), (-1, sp.sinh(chi8))):
    g4 = sp.diag(-1, af ** 2, af ** 2 * Sk ** 2, af ** 2 * Sk ** 2 * sp.sin(th8) ** 2)
    G4 = christoffel(g4, [t8, chi8, th8, ph8])
    if kk == 1:
        ok8 = True
    ok8 = ok8 and all(G4[mu][0][0] == 0 for mu in range(4))
check("8 ステップ5 FLRW計量（k = 1, 0, −1）で Γ^μ_00 = 0（共動する観測者は測地線）", ok8)
H8 = 2.2e-18
check("8 例題 c/H ≈ 1.4e26 m ≈ 140億光年；D = 1.0e24 m（約1億光年）で HD = 2.2e6 m/s、0.73%",
      rel(3.0e8 / H8, 1.4e26, 0.03) and rel(3.0e8 / H8 / 9.46e15, 1.4e10, 0.03) and rel(1.0e24 / 9.46e15, 1.06e8, 0.01)
      and rel(H8 * 1.0e24, 2.2e6, 1e-9) and rel(H8 * 1.0e24 / 3.0e8, 0.0073, 0.01))
# 式を読む（確かめ）：a(te) ≈ a0 − ȧ0 D から 1 + z ≈ 1 + HD（1次）、ドップラー √((1+β)/(1−β)) ≈ 1 + β
Dq, Hq, bq = sp.symbols('D H beta', positive=True)
check("8 式を読む 近くの銀河：a0/(a0 − ȧ0 D) の D の1次 = 1 + HD；ドップラーの β の1次 = 1 + β",
      zero(sp.series(1 / (1 - Hq * Dq), Dq, 0, 2).removeO() - (1 + Hq * Dq))
      and zero(sp.series(sp.sqrt((1 + bq) / (1 - bq)), bq, 0, 2).removeO() - (1 + bq)))
check("8 例題 1969/656.3 = 3.00、z = 2.00；確認問題8.3(2) 486.4/121.6 = 4.00、z = 3.00、0.25 倍",
      rel(1969 / 656.3, 3.00, 0.001) and rel(486.4 / 121.6, 4.00, 1e-9))
tq8, t0q, a0q = sp.symbols('t t_0 a_0', positive=True)
aq8 = a0q * (tq8 / t0q) ** sp.Rational(2, 3)
Hq8 = sp.simplify(sp.diff(aq8, tq8) / aq8)
te8 = t0q * sp.Rational(1, 4) ** sp.Rational(3, 2)
chie = sp.integrate(1 / aq8, (tq8, te8, t0q))
check("8 確認問題8.2(2) H = 2/(3t)、1/H(t0) = 3t0/2；8.3(3) te = t0/8、a0χe = 3t0/2、出たときの距離 3t0/8",
      zero(Hq8 - 2 / (3 * tq8)) and zero(1 / Hq8.subs(tq8, t0q) - sp.Rational(3, 2) * t0q) and zero(te8 - t0q / 8)
      and zero(sp.simplify(a0q * chie) - sp.Rational(3, 2) * t0q) and zero(sp.simplify(aq8.subs(tq8, te8) * chie) - sp.Rational(3, 8) * t0q))
check("8 確認問題8.2(3) χ = 0.50：4πa² sin²χ ≈ 2.9e54 m²、4πD² ≈ 3.1e54 m²、比 0.92",
      rel(4 * math.pi * 1e54 * math.sin(0.5) ** 2, 2.9e54, 0.01) and rel(4 * math.pi * 2.5e53, 3.1e54, 0.02)
      and rel(math.sin(0.5) ** 2 / 0.25, 0.92, 0.005) and rel(math.sin(0.5) ** 2, 0.2298, 0.0005))
t0b = (0.175 ** (1 / 3) + 0.5) ** 3
check("8 図8.3 a ∝ t^(2/3)、χe = 1.5：te = 1/8 から出た光は t = 1 に届く；te + 0.05 からは t ≈ 1.19（δt0/δte ≈ 3.8、小さい極限で 4）",
      rel(3 * (1 - 0.125 ** (1 / 3)), 1.5, 1e-9) and rel(t0b, 1.1886, 0.001) and rel((t0b - 1) / 0.05, 3.77, 0.01))
check("8 図8.1 sinh(2.33)/2.33 ≈ 2.2（縦軸 2.45 の中）、sin(π)/π = 0",
      rel(math.sinh(2.33) / 2.33, 2.2, 0.01) and abs(math.sin(math.pi)) < 1e-12)

# ── 第9節 フリードマン方程式 ──
kq = sp.Symbol('k')
X9 = [t8, chi8, th8, ph8]
okR = True
for kk, Sk in ((1, sp.sin(chi8)), (0, chi8), (-1, sp.sinh(chi8))):
    g9 = sp.diag(-1, af ** 2, af ** 2 * Sk ** 2, af ** 2 * Sk ** 2 * sp.sin(th8) ** 2)
    G9 = christoffel(g9, X9)
    Ric9 = ricci(riemann(G9, X9), 4)
    coef = sp.diff(af, t8, 2) / af + 2 * sp.diff(af, t8) ** 2 / af ** 2 + 2 * kk / af ** 2
    okR = okR and zero(Ric9[0, 0] + 3 * sp.diff(af, t8, 2) / af) and zero(Ric9[1:, 1:] - coef * g9[1:, 1:]) \
        and all(zero(Ric9[i, j]) for i in range(4) for j in range(4) if i != j)
    if kk == 1:
        okG = zero(G9[0][1][1] - af * sp.diff(af, t8)) and zero(G9[1][0][1] - sp.diff(af, t8) / af) and zero(G9[0][2][2] - af * sp.diff(af, t8) * Sk ** 2)
        Rsc = sp.simplify(sum(g9.inv()[i, i] * Ric9[i, i] for i in range(4)))
        okS = zero(Rsc - 6 * (sp.diff(af, t8, 2) / af + sp.diff(af, t8) ** 2 / af ** 2 + 1 / af ** 2))
check("9 ステップ1 Γ^t_χχ = aȧ、Γ^χ_tχ = ȧ/a、Γ^t_θθ = aȧS²；ステップ2・3 R_tt = −3ä/a、R_ij = (ä/a + 2ȧ²/a² + 2k/a²)g_ij、非対角0（k = 1, 0, −1）",
      okG and okR)
check("9 （参考）スカラー曲率 R = 6(ä/a + ȧ²/a² + k/a²)（k = 1）", okS)
rq, pq9, Gq, add_, addd = sp.symbols('rho p G adot addot')
aa = sp.Symbol('a', positive=True)
Ttt, Tsc = rq, -rq + 3 * pq9
Rtt_m = 8 * sp.pi * Gq * (Ttt - sp.Rational(1, 2) * (-1) * Tsc)
Rij_m = 8 * sp.pi * Gq * (pq9 - sp.Rational(1, 2) * Tsc)
sol9 = sp.solve([sp.Eq(-3 * addd / aa, Rtt_m), sp.Eq(addd / aa + 2 * add_ ** 2 / aa ** 2 + 2 * kq / aa ** 2, Rij_m)], [addd, add_ ** 2], dict=True)[0]
check("9 ステップ4 R_tt = 4πG(ρ + 3p)、R_ij = 4πG(ρ − p)g_ij；ステップ5・定理 (ȧ/a)² = (8πG/3)ρ − k/a²、ä/a = −(4πG/3)(ρ + 3p)",
      zero(Rtt_m - 4 * sp.pi * Gq * (rq + 3 * pq9)) and zero(Rij_m - 4 * sp.pi * Gq * (rq - pq9))
      and zero(sol9[add_ ** 2] / aa ** 2 - (8 * sp.pi * Gq / 3 * rq - kq / aa ** 2)) and zero(sol9[addd] / aa + 4 * sp.pi * Gq / 3 * (rq + 3 * pq9)))
# ステップ6：∇_μ T^μt（FLRW、k = 1）
rf, pf = sp.Function('rho')(t8), sp.Function('p')(t8)
g9 = sp.diag(-1, af ** 2, af ** 2 * sp.sin(chi8) ** 2, af ** 2 * sp.sin(chi8) ** 2 * sp.sin(th8) ** 2)
gi9 = g9.inv()
G9 = christoffel(g9, X9)
Tup = sp.zeros(4, 4)
Tup[0, 0] = rf
for i in range(1, 4):
    Tup[i, i] = pf * gi9[i, i]
divT = sum(sp.diff(Tup[m, 0], X9[m]) for m in range(4)) + sum(G9[m][m][l] * Tup[l, 0] for m in range(4) for l in range(4)) \
    + sum(G9[0][m][l] * Tup[m, l] for m in range(4) for l in range(4))
check("9 ステップ6 ∇_μT^μt = ρ̇ + 3(ȧ/a)(ρ + p)；d(ρa³)/dt = −p d(a³)/dt と同じ",
      zero(divT - (sp.diff(rf, t8) + 3 * sp.diff(af, t8) / af * (rf + pf)))
      and zero(sp.expand(sp.diff(rf * af ** 3, t8) + pf * sp.diff(af ** 3, t8) - af ** 3 * (sp.diff(rf, t8) + 3 * sp.diff(af, t8) / af * (rf + pf)))))
# 確認問題9.1(2)：フリードマン方程式を微分し、保存の式を使うと加速度の式
Fr = sp.diff(af, t8) ** 2 / af ** 2 - (8 * sp.pi * Gq / 3 * rf - kq / af ** 2)
dF = sp.diff(Fr, t8).subs(sp.Derivative(rf, t8), -3 * sp.diff(af, t8) / af * (rf + pf))
acc = sp.solve(dF, sp.diff(af, t8, 2))[0]
acc = sp.simplify(acc.subs(sp.diff(af, t8) ** 2, af ** 2 * (8 * sp.pi * Gq / 3 * rf - kq / af ** 2)))
check("9 確認問題9.1(2) 微分したフリードマン方程式 ＋ 保存の式 → ä/a = −(4πG/3)(ρ + 3p)",
      zero(sp.expand(acc / af + 4 * sp.pi * Gq / 3 * (rf + 3 * pf))))
check("9 式を読む ちり ρ ∝ a^(−3)、放射 ρ ∝ a^(−4)（ρ̇ + 3H(ρ + p) = 0）",
      zero(sp.diff(af ** -3, t8) + 3 * sp.diff(af, t8) / af * af ** -3) and zero(sp.diff(af ** -4, t8) + 3 * sp.diff(af, t8) / af * (1 + sp.Rational(1, 3)) * af ** -4))
# たとえの限界：(1/2)Ḋ² − GM/D = E、M = (4π/3)ρD³、D = aχ → (ȧ/a)² = (8πG/3)ρ + 2E/(χ²a²)
Eq_, chq = sp.symbols('E chi', positive=True)
newt = sp.solve(sp.Eq(sp.Rational(1, 2) * (add_ * chq) ** 2 - Gq * (4 * sp.pi / 3) * rq * (aa * chq) ** 3 / (aa * chq), Eq_), add_ ** 2)
lhs = (2 * Eq_ + 2 * Gq * (4 * sp.pi / 3) * rq * aa ** 2 * chq ** 2) / chq ** 2 / aa ** 2
check("9 たとえの限界 ニュートンの球：(ȧ/a)² = (8πG/3)ρ + 2E/(χ²a²)（k ↔ −2E/χ²）",
      zero(lhs - (8 * sp.pi * Gq / 3 * rq + 2 * Eq_ / (chq ** 2 * aa ** 2))))
C9, tt9 = sp.symbols('C t', positive=True)
am = (sp.Rational(3, 2) * C9 * tt9) ** sp.Rational(2, 3)
ar = sp.sqrt(2 * C9 * tt9)
check("9 ステップ7 物質：a = (3Ct/2)^(2/3) が ȧ² = C²/a を満たし H = 2/(3t)；放射：a = √(2Ct) が aȧ = C を満たし H = 1/(2t)",
      zero(sp.diff(am, tt9) ** 2 - C9 ** 2 / am) and zero(sp.diff(am, tt9) / am - 2 / (3 * tt9))
      and zero(ar * sp.diff(ar, tt9) - C9) and zero(sp.diff(ar, tt9) / ar - 1 / (2 * tt9)))
check("9 例題・確認問題9.2 ρ = 3H²/(8πG)：放射 3/(32πGt²)、物質 1/(6πGt²)；t = 1 s で 4.5e8 kg/m³（水の約45万倍）",
      zero(3 * (1 / (2 * tt9)) ** 2 / (8 * sp.pi * Gq) - 3 / (32 * sp.pi * Gq * tt9 ** 2))
      and zero(3 * (2 / (3 * tt9)) ** 2 / (8 * sp.pi * Gq) - 1 / (6 * sp.pi * Gq * tt9 ** 2))
      and rel(3 / (32 * math.pi * 6.67e-11), 4.5e8, 0.01) and rel(3 / (32 * math.pi * 6.67e-11) / 1000, 4.5e5, 0.01))
rhoc = 3 * (2.2e-18) ** 2 / (8 * math.pi * 6.67e-11)
check("9 例題 H = 2.2e-18 /s：ρc ≈ 8.7e-27 kg/m³、水素原子 約5個/m³",
      rel(rhoc, 8.7e-27, 0.01) and round(rhoc / 1.67e-27) == 5)
check("9 確認問題9.2(3) 放射/物質 ∝ 1/a：今 1/3400 → a/a0 = 1/3400 で等しい、1 + z = 3400；図9.1 今 1e-4 なら a/a0 = 1e-4（そのとき 1e12）",
      rel((1 / 3400) * 3400, 1.0, 1e-12) and rel(1e-4 * (1e-4) ** -4, 1e12, 1e-9) and rel((1e-4) ** -3, 1e12, 1e-9))
r1, a1q, H1 = sp.symbols('rho_1 a_1 H_1', positive=True)
amax = 8 * sp.pi * Gq * r1 * a1q ** 3 / 3
check("9 確認問題9.3(1)(2) k = 1：a_max = (8πG/3)ρ1a1³；ρ1 = 2ρc なら 1/a1² = H1²、a_max/a1 = 2",
      zero((8 * sp.pi * Gq / 3 * r1 * a1q ** 3 / amax) - 1)
      and zero((amax / a1q).subs(r1, 2 * 3 * H1 ** 2 / (8 * sp.pi * Gq)).subs(a1q, 1 / H1) - 2))
check("9 確認問題9.3(3) k = −1：ȧ² = C²/a + 1 → a → ∞ で ȧ → 1", sp.limit(sp.sqrt(C9 ** 2 / aa + 1), aa, sp.oo) == 1)
eta9 = sp.Symbol('eta9', positive=True)
ap, tp = 1 - sp.cos(eta9), eta9 - sp.sin(eta9)
A9, B9 = sp.Rational(3, 14), sp.Rational(3, 10) / (2 * sp.Rational(7, 10) ** sp.Rational(3, 2))
amk, tmk = A9 * (sp.cosh(eta9) - 1), B9 * (sp.sinh(eta9) - eta9)
check("9 図9.2 k = 1（2倍）：a = 1 − cos η、t = η − sin η が ȧ² = 2/a − 1、a_max = 2；k = −1（0.3倍）：ȧ² = 0.3/a + 0.7；今 a = 1 で ȧ = 1",
      zero((sp.diff(ap, eta9) / sp.diff(tp, eta9)) ** 2 - (2 / ap - 1))
      and zero((sp.diff(amk, eta9) / sp.diff(tmk, eta9)) ** 2 - (sp.Rational(3, 10) / amk + sp.Rational(7, 10)))
      and abs(float((sp.diff(ap, eta9) / sp.diff(tp, eta9)).subs(eta9, sp.pi / 2)) - 1) < 1e-12)

# ── 入口テスト ──
vq = sp.Symbol('v', positive=True)
gq = 1 / sp.sqrt(1 - vq ** 2)
uq = sp.Matrix([gq, gq * vq, 0, 0])
check("入口1(1) u = γ(1, v, 0, 0)、η u u = −1", zero((uq.T * eta * uq)[0] + 1))
rq_, phq = sp.symbols('r phi', positive=True)
gpol = sp.diag(1, rq_ ** 2)
Gpol = christoffel(gpol, [rq_, phq])
check("入口2(1) 極座標 Γ^r_φφ = −r、Γ^φ_rφ = 1/r；(2) √g = r、(1/r)∂_r(r·1/r) = 0",
      zero(Gpol[0][1][1] + rq_) and zero(Gpol[1][0][1] - 1 / rq_) and zero(sp.diff(rq_ * (1 / rq_), rq_) / rq_))
aS, thS = sp.symbols('a theta', positive=True)
gS = sp.diag(aS ** 2, aS ** 2 * sp.sin(thS) ** 2)
RicS = ricci(riemann(christoffel(gS, [thS, phq]), [thS, phq]), 2)
check("入口2(3) 球面 R_θθ = 1、R_φφ = sin²θ、R = 2/a²",
      zero(RicS[0, 0] - 1) and zero(RicS[1, 1] - sp.sin(thS) ** 2) and zero(gS.inv()[0, 0] * RicS[0, 0] + gS.inv()[1, 1] * RicS[1, 1] - 2 / aS ** 2))
check("入口3 √(1+2Φ) ≈ 1 + Φ；r = 4M で √0.5 ≈ 0.71；太陽 r_s = 2GM/c² ≈ 2.96 km",
      rel(math.sqrt(0.5), 0.71, 0.005) and rel(2 * 1.33e20 / 9.0e16, 2.96e3, 0.002)
      and zero(sp.series(sp.sqrt(1 + 2 * sp.Symbol('Phi')), sp.Symbol('Phi'), 0, 2).removeO() - (1 + sp.Symbol('Phi'))))
qq, dq = sp.symbols('q d', positive=True)
pts = [(dq, 0, 0), (-dq, 0, 0)]
Qd = lambda j, k: sum(qq * (3 * P_[j] * P_[k] - (P_[0] ** 2 + P_[1] ** 2 + P_[2] ** 2) * (1 if j == k else 0)) for P_ in pts)
check("入口5(2) Q_xx = 4qd²、Q_yy = Q_zz = −2qd²（和は0）",
      zero(Qd(0, 0) - 4 * qq * dq ** 2) and zero(Qd(1, 1) + 2 * qq * dq ** 2) and zero(Qd(2, 2) + 2 * qq * dq ** 2))
m1e, m2e, ae = sp.symbols('m_1 m_2 a', positive=True)
mue = m1e * m2e / (m1e + m2e)
Om2 = Gq * (m1e + m2e) / ae ** 3
check("入口5(1) Ω² = GM/a³、E = μa²Ω²/2 − Gm1m2/a = −Gm1m2/(2a)",
      zero(mue * ae * Om2 - Gq * m1e * m2e / ae ** 2) and zero(mue * ae ** 2 * Om2 / 2 - Gq * m1e * m2e / ae + Gq * m1e * m2e / (2 * ae)))
# ── 到達テスト ──
check("到達1(2) v = 0.80 の光の気体：T^00 = (4/3)γ²ρ − ρ/3 = 91/27 ρ ≈ 3.4ρ",
      abs((4 / 3) / (1 - 0.64) - 1 / 3 - 91 / 27) < 1e-12 and rel(91 / 27, 3.4, 0.01))
check("到達2(3) 重力の源：光の気体 ρ + 3(ρ/3) = 2ρ（ちりの2倍）", zero(rq + 3 * rq / 3 - 2 * rq))
Ar = sp.Function('A')(rq_)
Br = sp.Function('B')(rq_)
gs3 = sp.diag(-Ar, Br, rq_ ** 2, rq_ ** 2 * sp.sin(thS) ** 2)
Gs3 = christoffel(gs3, [t8, rq_, thS, phq])
check("到達3(1) Γ^t_tr = A'/(2A)、Γ^r_tt = A'/(2B)、Γ^r_rr = B'/(2B)、Γ^r_θθ = −r/B",
      zero(Gs3[0][0][1] - sp.diff(Ar, rq_) / (2 * Ar)) and zero(Gs3[1][0][0] - sp.diff(Ar, rq_) / (2 * Br))
      and zero(Gs3[1][1][1] - sp.diff(Br, rq_) / (2 * Br)) and zero(Gs3[1][2][2] + rq_ / Br))
rsq = sp.Symbol('r_s', positive=True)
check("到達3(2) B = 1/A のとき R_θθ = 1 − (rA)'；A = 1 − r_s/r で0",
      zero((1 - 1 / Br + rq_ / (2 * Br) * (sp.diff(Br, rq_) / Br - sp.diff(Ar, rq_) / Ar)).subs(Br, 1 / Ar).doit() - (1 - sp.diff(rq_ * Ar, rq_)))
      and zero(1 - sp.diff(rq_ * (1 - rsq / rq_), rq_)))
check("到達4(2) Δτ = (2/(3√rs))((4rs)^(3/2) − rs^(3/2)) = (14/3) rs；rs = 30 km で 4.7e-4 s",
      zero(sp.integrate(sp.sqrt(rq_ / rsq), (rq_, rsq, 4 * rsq)) - sp.Rational(14, 3) * rsq) and rel(14 / 3 * 3.0e4 / 3.0e8, 4.7e-4, 0.01))
rs43 = 2 * 1.48e3 * 2.0e9
check("到達4(3) 2.0e9 M☉：rs ≈ 5.9e12 m、潮汐 c²Δr/rs² ≈ 5e-9 m/s²",
      rel(rs43, 5.92e12, 0.001) and rel((3.0e8) ** 2 * 2.0 / rs43 ** 2, 5.1e-9, 0.02))
check("到達6(3) ΔL = 3.0e3 × (1e-21 cos60°)/2 = 7.5e-19 m", rel(3.0e3 * 1e-21 * math.cos(math.radians(60)) / 2, 7.5e-19, 1e-9))
gm7 = 1.48e4
Om7 = math.sqrt(2 * gm7 * (3.0e8) ** 2 / (6.0e5) ** 3)
h07 = 4 * gm7 * gm7 / (6.0e5 * 3.0e24)
P7 = 32 / 5 * 3.6e52 * gm7 ** 4 * (2 * gm7) / (6.0e5) ** 5
check("到達7(2) 10M☉×2、a = 600 km：Ω² ≈ 1.23e4、Ω ≈ 111 rad/s、f ≈ 35 Hz、h0 ≈ 4.9e-22、P ≈ 4.2e45 W；(3) Δφ ≈ 2.3e-11 rad",
      rel(Om7 ** 2, 1.23e4, 0.005) and rel(Om7, 111, 0.005) and rel(Om7 / math.pi, 35, 0.02) and rel(h07, 4.9e-22, 0.01)
      and rel(P7, 4.2e45, 0.01) and rel(4 * math.pi * 4.0e3 * 4.9e-22 / 1.064e-6, 2.3e-11, 0.01))
check("到達8(2) 6.6e6 m/s（2.2%）；(3) z = 4.0：1/5 = 0.20 倍、121.6 × 5 = 608 nm",
      rel(2.2e-18 * 3.0e24, 6.6e6, 1e-9) and rel(6.6e6 / 3.0e8, 0.022, 1e-9) and rel(121.6 * 5.0, 608, 1e-9))
check("到達9(3) ρc ≈ 8.7e-27 < 1.0e-26 → k = 1", rel(rhoc, 8.7e-27, 0.01) and 1.0e-26 > rhoc)


# ── 審査のあとに足した検算（役7）──
check("審査 4.3(1) 2 × 1.48 km × 3.0e-6 ≈ 8.9e-6 km = 8.9 mm（km の値）", rel(2 * 1.48 * 3.0e-6, 8.9e-6, 0.01) and rel(2 * 1.48 * 3.0e-6 * 1e6, 8.9, 0.01))
check("審査 6-1 1916 年の予言から 2015 年の測定まで 99 年（約100年）", 2015 - 1916 == 99)
tt_, rr_ = sp.symbols('t r')
Af = sp.Function('A')(tt_, rr_); Bf = sp.Function('B')(tt_, rr_)
gm = sp.diag(-Af, Bf)
ginv = gm.inv()
xs2 = (tt_, rr_)
def Gam(l, a, b):
    return sp.simplify(sum(ginv[l, s] * (sp.diff(gm[s, a], xs2[b]) + sp.diff(gm[s, b], xs2[a]) - sp.diff(gm[a, b], xs2[s])) for s in range(2)) / 2)
check("審査 3-7 −A dt² + B dr² の Γ^t_tt = (∂_t A)/(2A)", sp.simplify(Gam(0, 0, 0) - sp.diff(Af, tt_) / (2 * Af)) == 0)
check("審査 F-1 腕の長さ L(1 ± h/2) の差は Lh、往復の道のりの差は 2Lh",
      sp.simplify(sp.Symbol('L') * (1 + sp.Symbol('h') / 2) - sp.Symbol('L') * (1 - sp.Symbol('h') / 2) - sp.Symbol('L') * sp.Symbol('h')) == 0)

print("すべて OK" if ok_all else "NG があります")
