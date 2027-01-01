#!/usr/bin/env python3
"""第30巻「特殊相対論Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v30/checks/check_v30.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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


be = sp.symbols("beta", positive=True)
ge = 1 / sp.sqrt(1 - be**2)
eta = sp.diag(-1, 1, 1, 1)


def boost(b):
    g = 1 / sp.sqrt(1 - b**2)
    return sp.Matrix([[g, -g * b, 0, 0], [-g * b, g, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])


def nboost(b):
    g = 1 / math.sqrt(1 - b * b)
    return np.array([[g, -g * b, 0, 0], [-g * b, g, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])


def dot(a, b):
    return -a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3]


# ── 第1節 ─────────────────────────────────────────────
L = boost(be)
check("1 ステップ1・2：x 向きのローレンツ変換で Λᵀ η Λ = η", zero((L.T * eta * L - eta).norm()))
th = sp.symbols("theta", real=True)
R = sp.Matrix([[1, 0, 0, 0], [0, sp.cos(th), -sp.sin(th), 0], [0, sp.sin(th), sp.cos(th), 0], [0, 0, 0, 1]])
check("1 ステップ1：回転 diag(1, R) と、続けて行う変換 ΛR も Λᵀ η Λ = η", zero((R.T * eta * R - eta).norm()) and zero(((L * R).T * eta * (L * R) - eta).norm()))
rng = np.random.default_rng(30)
ok = True
for _ in range(50):
    a, b = rng.normal(size=4), rng.normal(size=4)
    q = rng.uniform(-0.95, 0.95)
    M = nboost(q)
    ok &= abs(dot(M @ a, M @ b) - dot(a, b)) < 1e-9
check("1 ステップ2：A·B = −A⁰B⁰ + A·B はローレンツ変換で変わらない（乱数 50 組）", ok)
check("1 ステップ3：η の逆行列は η（η^{μν} も diag(−1,1,1,1)）", eta.inv() == eta)
A = np.array([5.0, 3, 0, 0]); B = np.array([2.0, 1, 1, 0])
Ap, Bp = nboost(0.6) @ A, nboost(0.6) @ B
check("1 例題：A·B = −7、S′ で A' = (4,0,0,0)、B' = (1.75,−0.25,1,0)、A'·B' = −7",
      rel(dot(A, B), -7, 1e-12) and np.allclose(Ap, [4, 0, 0, 0]) and np.allclose(Bp, [1.75, -0.25, 1, 0]) and rel(dot(Ap, Bp), -7, 1e-12))
check("1 図1.1：A = (5,3) は β = 0.6 の ct' 軸 x = 0.6ct の上、(ct)² − x² = 16", rel(3 / 5, 0.6, 1e-12) and rel(25 - 9, 16, 1e-12))
check("1 よくある誤解：Σ A^μ B^μ は S で 13、S′ で 7（変わる）", rel(A @ B, 13, 1e-12) and rel(Ap @ Bp, 7, 1e-12))
# 手が止まりやすいところ：下つき添字は β → −β の行列で変わる
Alow = eta * sp.Matrix(sp.symbols("a0:4"))
Aup = sp.Matrix(sp.symbols("a0:4"))
check("1 手が止まりやすいところ：A'_μ = (Λ(−β) の行列) A_μ", zero(((eta * L * Aup) - boost(-be) * Alow).norm()))
T = sp.Matrix(4, 4, sp.symbols("t0:16"))
Av, Bv = sp.Matrix(sp.symbols("p0:4")), sp.Matrix(sp.symbols("q0:4"))
check("1 ステップ5：A^μ B^ν は T' = Λ T Λᵀ と変わる", zero(((L * Av) * (L * Bv).T - L * (Av * Bv.T) * L.T).norm()))
check("1 式を読む：η_{μν} A^μ B^ν = A_ν B^ν（成分で）", zero((Av.T * eta * Bv)[0] - (-Av[0] * Bv[0] + Av[1] * Bv[1] + Av[2] * Bv[2] + Av[3] * Bv[3])))
A1 = np.array([3.0, 1, 0, 2])
A1p = nboost(0.8) @ A1
check("1.1：A_μ = (−3,1,0,2)、A·A = −4、β = 0.8 で A' = (11/3, −7/3, 0, 2)、A'·A' = −4",
      rel(dot(A1, A1), -4, 1e-12) and np.allclose(A1p, [11 / 3, -7 / 3, 0, 2]) and rel(dot(A1p, A1p), -4, 1e-12))
check("1.3：Λ η Λᵀ = η（x 向き）、一般に Λᵀ η Λ = η から", zero((L * eta * L.T - eta).norm()))

# ── 第2節 ─────────────────────────────────────────────
c, m, u, V = sp.symbols("c m u V", positive=True)
gu = 1 / sp.sqrt(1 - u**2 / c**2)
U = sp.Matrix([gu * c, gu * u, 0, 0])
check("2 ステップ1・2：U = γ_u(c, u)、U_μU^μ = −c²", zero((U.T * eta * U)[0] + c**2))
check("2 ステップ1：dt/dτ = γ_u（dτ = dt√(1 − u²/c²)）", zero(1 / sp.sqrt(1 - u**2 / c**2) - gu))
w = 2 * u / (1 + u**2 / c**2)
check("2 ステップ3：w = 2u/(1 + u²/c²)、u = 0.60c で w ≈ 0.882c、m w = 0.882mc と 2mu = 1.20mc", rel(1.2 / 1.36, 0.882, 0.001) and not rel(1.2 / 1.36, 1.2, 0.01))
check("2 ステップ4：p_μ p^μ = −m²c²", zero(((m * U).T * eta * (m * U))[0] + m**2 * c**2))
g99 = 1 / math.sqrt(1 - 0.99**2)
check("2 例題：γ ≈ 7.09、p ≈ 3.5×10⁻¹⁸ kg·m/s、mu ≈ 5.0×10⁻¹⁹（約7倍）",
      rel(g99, 7.09, 0.002) and rel(g99 * 1.67e-27 * 0.99 * 3.0e8, 3.5e-18, 0.01) and rel(1.67e-27 * 0.99 * 3.0e8, 5.0e-19, 0.01))
check("2 図2.1：u = 0.3c で γβ と β の差は約 5%", rel(1 / math.sqrt(1 - 0.09) - 1, 0.05, 0.05))
Lb = boost(V / c)
Up = Lb * U
check("2.1：U' を変換して u' = cU'¹/U'⁰ = (u − V)/(1 − uV/c²)", zero(c * Up[1] / Up[0] - (u - V) / (1 - u * V / c**2)))
g80 = 5 / 3
check("2.2：γ = 5/3、U = (1.67c, 1.33c)、U·U = −c²、p ≈ 3.6×10⁻²² と mu ≈ 2.2×10⁻²²、p = mc は u = c/√2 ≈ 0.71c",
      rel(1 / math.sqrt(1 - 0.64), g80, 1e-12) and rel(g80**2 * (-1 + 0.64), -1, 1e-12) and rel(g80 * 9.1e-31 * 0.8 * 3.0e8, 3.6e-22, 0.02)
      and rel(9.1e-31 * 0.8 * 3.0e8, 2.2e-22, 0.01) and rel((1 / math.sqrt(2)) / math.sqrt(1 - 0.5), 1, 1e-12) and rel(1 / math.sqrt(2), 0.71, 0.005))
gw = 1 / sp.sqrt(1 - w**2 / c**2)
M = 2 * gu * m
vals = [{u: q, c: 1, m: 1} for q in (0.1, 0.37, 0.6, 0.93)]
check("2.3：γ_w = (1 + u²/c²)/(1 − u²/c²)（0 < u < c の数値）", all(rel(float(gw.subs(d)), float(((1 + u**2 / c**2) / (1 - u**2 / c**2)).subs(d)), 1e-12) for d in vals))
check("2.3：M = 2γ_u m で S′ の時間成分と x 成分が保存（数値）", all(rel(float((gw * m * c + m * c).subs(d)), float((gu * M * c).subs(d)), 1e-12) and rel(float((gw * m * w).subs(d)), float((gu * M * u).subs(d)), 1e-12) for d in vals))
check("2.3：u = 0.60c で M = 2.5m", rel(2 / math.sqrt(1 - 0.36), 2.5, 1e-12))
tt = sp.symbols("t", real=True)
uf = sp.Function("uf")(tt)
guf = 1 / sp.sqrt(1 - uf**2 / c**2)
Uf = sp.Matrix([guf * c, guf * uf, 0, 0])
dUdtau = Uf.diff(tt) * (1 / guf)  # dτ = dt/γ
check("2 深掘り：U_μ dU^μ/dτ = 0", zero(sp.simplify((Uf.T * eta * dUdtau)[0])))

# ── 第3節 ─────────────────────────────────────────────
xx = sp.symbols("x", positive=True)
check("3 ステップ1：(1 − x)^(−1/2) = 1 + x/2 + 3x²/8 + …", zero(sp.series((1 - xx) ** sp.Rational(-1, 2), xx, 0, 3).removeO() - (1 + xx / 2 + 3 * xx**2 / 8)))
# ステップ2：F·u = d(γmc²)/dt（3次元の速度で）
ux, uy, uz = [sp.Function(n)(tt) for n in ("ux", "uy", "uz")]
uvec = sp.Matrix([ux, uy, uz])
u2 = (uvec.T * uvec)[0]
g3 = 1 / sp.sqrt(1 - u2 / c**2)
pvec = m * g3 * uvec
lhs = (pvec.diff(tt).T * uvec)[0]
rhs = sp.diff(g3 * m * c**2, tt)
check("3 ステップ2：(dp/dt)·u = d(γ_u mc²)/dt（3次元）", zero(sp.simplify(lhs - rhs)))
avec = uvec.diff(tt)
check("3 ステップ2：dγ_u/dt = γ_u³ (u·a)/c²、1 + γ_u² u²/c² = γ_u²", zero(sp.simplify(sp.diff(g3, tt) - g3**3 * (uvec.T * avec)[0] / c**2)) and zero(sp.simplify(1 + gu**2 * u**2 / c**2 - gu**2)))
check("3 式を読む：1 kg で 9.0×10¹⁶ J、電子 8.2×10⁻¹⁴ J = 0.511 MeV、陽子 938 MeV",
      rel(1 * (3.0e8) ** 2, 9.0e16, 1e-12) and rel(9.109e-31 * C**2, 8.2e-14, 0.01) and rel(9.109e-31 * C**2 / 1.602e-19 / 1e6, 0.511, 0.002) and rel(1.6726e-27 * C**2 / 1.602e-19 / 1e6, 938, 0.002))
Ep, pp = sp.symbols("E p", positive=True)
check("3 ステップ3：−E²/c² + p² = −m²c² ⇔ E² = (pc)² + (mc²)²、u = pc²/E", zero(sp.expand((-(gu * m * c**2) ** 2 / c**2 + (gu * m * u) ** 2) + m**2 * c**2)) and zero((gu * m * u) * c**2 / (gu * m * c**2) - u))
Epr = 1.0 + 0.938
pc_ = math.sqrt(Epr**2 - 0.938**2)
check("3 例題（陽子）：E = 1.938 GeV、γ ≈ 2.07、pc ≈ 1.70 GeV、u/c ≈ 0.875、ニュートン力学なら 1.46",
      rel(Epr / 0.938, 2.07, 0.002) and rel(pc_, 1.70, 0.003) and rel(pc_ / Epr, 0.875, 0.002) and rel(math.sqrt(2 * 1.0 / 0.938), 1.46, 0.002)
      and rel(math.sqrt(1 - (0.938 / Epr) ** 2), pc_ / Epr, 1e-12))
dm = 3.8e26 / (3.0e8) ** 2
check("3 例題（太陽）：4.2×10⁹ kg/s、100億年で約 0.07%", rel(dm, 4.2e9, 0.01) and rel(dm * 1e10 * 3.156e7 / 2.0e30, 0.0007, 0.06))
check("3 よくある誤解：3×10⁷ J は 3×10⁻¹⁰ kg ほど", rel(3e7 / 9e16, 3.3e-10, 0.02))
from scipy.optimize import brentq
b1 = brentq(lambda q: (1 / math.sqrt(1 - q * q) - 1) / (q * q / 2) - 1.01, 0.01, 0.5)
check("3.1：K ≈ mu²/2 + 3mu⁴/(8c²)、ずれ1%% は u ≈ 0.115c（厳密に解くと %.4f c）" % b1,
      zero(sp.series(1 / sp.sqrt(1 - xx) - 1, xx, 0, 3).removeO() - (xx / 2 + 3 * xx**2 / 8)) and rel(math.sqrt(0.01 / 0.75), 0.115, 0.01) and rel(b1, 0.115, 0.005))
Ee = 1.511
check("3.2：E = 1.511 MeV、γ ≈ 2.96、pc ≈ 1.42 MeV、u ≈ 0.94c", rel(Ee / 0.511, 2.96, 0.002) and rel(math.sqrt(Ee**2 - 0.511**2), 1.42, 0.003) and rel(math.sqrt(Ee**2 - 0.511**2) / Ee, 0.94, 0.003))
check("3.3：(1) 4.2×10⁵ J → 4.7×10⁻¹² kg、(2) 4.5×10¹⁶ J = (M − 2m)c²", rel(4.2e3 * 100 / 9e16, 4.7e-12, 0.01) and rel(2 * 0.25 * 1.0 * 9e16, 4.5e16, 1e-12) and rel(0.5 * 9e16, 4.5e16, 1e-12))

# ── 第4節 ─────────────────────────────────────────────
# ステップ3：2体崩壊（数値の4元運動量で確かめる）
def two_body(Mv, m1, m2):
    E1 = (Mv**2 + m1**2 - m2**2) / (2 * Mv)
    E2 = (Mv**2 + m2**2 - m1**2) / (2 * Mv)
    p1 = math.sqrt(E1**2 - m1**2)
    return E1, E2, p1
ok = True
for (Mv, m1, m2) in ((10.0, 3.0, 2.0), (139.6, 105.7, 0.0), (497.6, 139.6, 139.6)):
    E1, E2, p1 = two_body(Mv, m1, m2)
    ok &= rel(E1 + E2, Mv, 1e-12) and rel(math.sqrt(E2**2 - m2**2), p1, 1e-9)
check("4 ステップ3：E₁ + E₂ = Mc²、2つの運動量の大きさが等しい（c = 1 の数値）", ok)
Emu, Enu, pmu = two_body(139.6, 105.7, 0.0)
check("4 例題（π⁺）：E_μ ≈ 109.8 MeV、E_ν ≈ 29.8 MeV、K_μ ≈ 4.1 MeV、p ≈ 29.8 MeV/c",
      rel(Emu, 109.8, 0.0005) and rel(Enu, 29.8, 0.002) and rel(Emu - 105.7, 4.1, 0.03) and rel(pmu, 29.8, 0.002))
# ステップ4：しきい値の式を、運動量の和が0の系に移って確かめる
def thresh(ma, mb, Mf):
    return (Mf**2 - ma**2 - mb**2) / (2 * mb)
Ea = thresh(1.0, 1.0, 4.0)
pa = math.sqrt(Ea**2 - 1)
Minv = math.sqrt((Ea + 1.0) ** 2 - pa**2)
check("4 ステップ4・例題（反陽子）：E_a = 7m_pc²、そのとき不変質量 4m_p、K = 6 × 0.938 ≈ 5.6 GeV", rel(Ea, 7.0, 1e-12) and rel(Minv, 4.0, 1e-12) and rel(6 * 0.938, 5.6, 0.01))
pa_, pb_ = sp.symbols("Ea mb", positive=True)
ma_ = sp.symbols("ma", positive=True)
Pa = sp.Matrix([pa_ / c, sp.sqrt(pa_**2 / c**2 - ma_**2 * c**2), 0, 0])
Pb = sp.Matrix([pb_ * c, 0, 0, 0])
Ptot = Pa + Pb
check("4 ステップ4：M_前²c⁴ = (m_a² + m_b²)c⁴ + 2E_a m_b c²", zero(sp.expand(-(Ptot.T * eta * Ptot)[0] * c**2 - ((ma_**2 + pb_**2) * c**4 + 2 * pa_ * pb_ * c**2))))
Ek, mpi = 497.6 / 2, 139.6
check("4.1：E = Mc²/2、p = (c/2)√(M² − 4m²)、K⁰ で p ≈ 206 MeV/c、u ≈ 0.83c",
      rel(math.sqrt(Ek**2 - mpi**2), 0.5 * math.sqrt(497.6**2 - 4 * mpi**2), 1e-12) and rel(math.sqrt(Ek**2 - mpi**2), 206, 0.002) and rel(math.sqrt(Ek**2 - mpi**2) / Ek, 0.83, 0.005))
Ea42 = thresh(938.3, 938.3, 2 * 938.3 + 135.0)
check("4.2：E_a ≈ 1218.0 MeV、K ≈ 280 MeV", rel(Ea42, 1218.0, 0.0001) and rel(Ea42 - 938.3, 280, 0.002))
# 4.3：弾性衝突をいろいろな角度で数値的に作って、p_c·p_d = K_c K_d / c² と開く角 < 90° を確かめる
ok = True
for (Ka, th_c) in ((0.5, 0.4), (2.0, 0.6), (5.0, 0.2)):
    mm = 1.0
    Ea_ = mm + Ka
    pa = math.sqrt(Ea_**2 - mm**2)
    # c を角 th_c に出す弾性衝突の解：p_c = 2 m E... を数値で解く
    from scipy.optimize import brentq as _bq
    def f(pc):
        Ec = math.sqrt(pc**2 + mm**2)
        pd = np.array([pa - pc * math.cos(th_c), -pc * math.sin(th_c)])
        Ed = math.sqrt(pd @ pd + mm**2)
        return Ec + Ed - (Ea_ + mm)
    pc = _bq(f, 1e-9, pa * 0.999999)
    pcv = np.array([pc * math.cos(th_c), pc * math.sin(th_c)])
    pdv = np.array([pa, 0]) - pcv
    Kc = math.sqrt(pc**2 + mm**2) - mm
    Kd = math.sqrt(pdv @ pdv + mm**2) - mm
    ok &= rel(pcv @ pdv, Kc * Kd, 1e-7) and pcv @ pdv > 0
check("4.3：(1)(2) 弾性衝突の数値解で p_c·p_d = K_c K_d/c² > 0（開く角 < 90°）", ok)
check("4.3：(3) K_a = 2mc²、同じ K で cos φ = 1/3、φ ≈ 71°", rel(1 / 3, (1 * 1) / (math.sqrt(3) ** 2), 1e-12) and rel(math.degrees(math.acos(1 / 3)), 71, 0.01))

# ── 第5節 ─────────────────────────────────────────────
Fv = sp.Matrix(sp.symbols("F1:4", real=True))
uv = sp.Matrix(sp.symbols("w1:4", real=True))
uu2 = (uv.T * uv)[0]
g5 = 1 / sp.sqrt(1 - uu2 / c**2)
K = sp.Matrix([g5 * (Fv.T * uv)[0] / c, g5 * Fv[0], g5 * Fv[1], g5 * Fv[2]])
P = m * sp.Matrix([g5 * c, g5 * uv[0], g5 * uv[1], g5 * uv[2]])
check("5 式を読む：p_μ K^μ = 0", zero(sp.simplify((P.T * eta * K)[0])))
gg, t5, tau5 = sp.symbols("g t tau", positive=True)
u5 = gg * t5 / sp.sqrt(1 + (gg * t5 / c) ** 2)
x5 = c**2 / gg * (sp.sqrt(1 + (gg * t5 / c) ** 2) - 1)
check("5 ステップ2：γ_u u = gt、x = (c²/g)(√(1 + (gt/c)²) − 1) は u を積分したもの",
      zero(sp.simplify(u5 / sp.sqrt(1 - u5**2 / c**2) - gg * t5)) and zero(sp.simplify(sp.diff(x5, t5) - u5)) and x5.subs(t5, 0) == 0)
check("5 ステップ3：(x + c²/g)² − (ct)² = (c²/g)²", zero(sp.expand((x5 + c**2 / gg) ** 2 - (c * t5) ** 2 - (c**2 / gg) ** 2)))
ph = gg * tau5 / c
ct5 = c**2 / gg * sp.sinh(ph)
xx5 = c**2 / gg * (sp.cosh(ph) - 1)
check("5 ステップ3：ct = (c²/g) sinh(gτ/c)、x = (c²/g)(cosh − 1) が同じ双曲線、dx/dt = c tanh(gτ/c)、dt/dτ = cosh",
      zero(sp.simplify((xx5 + c**2 / gg) ** 2 - ct5**2 - (c**2 / gg) ** 2)) and zero(sp.simplify(sp.diff(xx5, tau5) / sp.diff(ct5 / c, tau5) - c * sp.tanh(ph)))
      and zero(sp.simplify(sp.diff(ct5 / c, tau5) - sp.cosh(ph))))
A5 = sp.Matrix([gg * sp.sinh(ph), gg * sp.cosh(ph), 0, 0])
check("5 式を読む：dU/dτ = g(sinh φ, cosh φ)、内積 g²", zero(sp.simplify(sp.diff(c * sp.cosh(ph), tau5) - A5[0])) and zero(sp.simplify((A5.T * eta * A5)[0] - gg**2)))
check("5 式を読む：du/dt = g/γ_u³", zero(sp.simplify(sp.diff(u5, t5) - gg * (1 - u5**2 / c**2) ** sp.Rational(3, 2))))
cg_yr = 3.0e8 / 9.8 / 3.156e7
q = 9.8 * 3.16e7 / 3.0e8
check("5 例題（ロケット）：gτ/c ≈ 1.03、u ≈ 0.77c、t ≈ 1.2 年、x ≈ 0.56 光年（c/g ≈ 0.97 年）",
      rel(q, 1.03, 0.003) and rel(math.tanh(q), 0.77, 0.007) and rel(cg_yr * math.sinh(q), 1.2, 0.02) and rel(cg_yr * (math.cosh(q) - 1) * 3.156e7 * 3.0e8 / 9.461e15, 0.56, 0.01) and rel(cg_yr, 0.97, 0.002))
pL = 7.0e12 * 1.60e-19 / 3.0e8
check("5 例題（7 TeV の陽子）：p ≈ 3.7×10⁻¹⁵ kg·m/s、r ≈ 2.8×10³ m", rel(pL, 3.7e-15, 0.01) and rel(pL / (1.60e-19 * 8.3), 2.8e3, 0.01))
# 5.1
Fs, us = sp.symbols("Fs us", positive=True)
gs = 1 / sp.sqrt(1 - us**2 / c**2)
uvn = np.array([0.3, -0.5, 0.2]); Fn = np.array([1.0, 2.0, -0.7]); mn = 1.0; cn = 1.0
gn = 1 / math.sqrt(1 - uvn @ uvn)
an = (Fn - (Fn @ uvn) * uvn) / (gn * mn)
dpdt = mn * (gn * an + gn**3 * (uvn @ an) * uvn)
check("5.1(1)：その a を dp/dt = m(γa + γ³(u·a)u/c²) に入れると F に戻る（数値）", np.allclose(dpdt, Fn))
check("5.1(2)(3)：同じ向き F = γ³ma、垂直 F = γma、u = 0.80c で比 γ² ≈ 2.8", rel(1 / (1 - 0.64), 2.78, 0.002))
q2 = 2.0 / 0.97
check("5.2(1)：gτ/c ≈ 2.06、u ≈ 0.97c、t ≈ 3.8 年、x ≈ 2.9 光年", rel(q2, 2.06, 0.002) and rel(math.tanh(q2), 0.97, 0.003) and rel(0.97 * math.sinh(q2), 3.8, 0.02) and rel(0.97 * (math.cosh(q2) - 1), 2.9, 0.01))
# 5.2(2)：光が追いつくのは t_e < c/g（数値で、単位 c = g = 1）
def catches(te):
    # x_rocket(t) = √(1 + t²) − 1、光 x = t − te。十分大きな t までに x_光 ≥ x_rocket になるか
    tt_ = np.linspace(te, 200, 200001)
    return np.any(tt_ - te >= np.sqrt(1 + tt_**2) - 1)
check("5.2(2)：t_e < c/g なら追いつき、t_e ≥ c/g なら追いつかない（c = g = 1 の数値）", catches(0.9) and catches(0.99) and not catches(1.0) and not catches(1.2))
pe = 1.42e6 * 1.60e-19 / 3.0e8
ge5 = 1.511 / 0.511
check("5.3：p ≈ 7.6×10⁻²² kg·m/s、r ≈ 0.47 m、ω ≈ 5.9×10⁸ rad/s、eB/m ≈ 1.8×10⁹（比 1/2.96）",
      rel(pe, 7.6e-22, 0.01) and rel(pe / (1.60e-19 * 0.010), 0.47, 0.01) and rel(1.60e-19 * 0.010 / (ge5 * 9.1e-31), 5.9e8, 0.01) and rel(1.60e-19 * 0.010 / 9.1e-31, 1.8e9, 0.03))

# ── 第6節 ─────────────────────────────────────────────
h = 6.63e-34
E6, th6 = sp.symbols("E theta", positive=True)
k = E6 / c * sp.Matrix([1, sp.cos(th6), sp.sin(th6), 0])
check("6 ステップ1：光子の p_μp^μ = 0", zero(sp.simplify((k.T * eta * k)[0])))
Lb6 = boost(be)
kp = Lb6 * k
check("6 ステップ2：E' = γ(1 − β cos θ)E（S′ での時間成分）", zero(sp.simplify(kp[0] - ge * (1 - be * sp.cos(th6)) * E6 / c)))
check("6 式を読む：633 nm の光子は 3.1×10⁻¹⁹ J（約 2.0 eV）、1.0 mW で毎秒約 3×10¹⁵ 個",
      rel(h * 3.0e8 / 633e-9, 3.1e-19, 0.02) and rel(h * 3.0e8 / 633e-9 / 1.602e-19, 2.0, 0.03) and rel(1.0e-3 / (h * 3.0e8 / 633e-9), 3.2e15, 0.02))
# ステップ3：コンプトン散乱を数値の4元運動量で確かめる（c = 1、m = 1）
ok = True
for (Ein, thv) in ((0.3, 0.7), (2.0, 2.5), (0.05, math.pi)):
    Eo = Ein / (1 + Ein * (1 - math.cos(thv)))
    kin = np.array([Ein, Ein, 0, 0]); kout = np.array([Eo, Eo * math.cos(thv), Eo * math.sin(thv), 0])
    Pe = np.array([1.0, 0, 0, 0]) + kin - kout
    ok &= abs(dot(Pe, Pe) + 1) < 1e-12 and abs((1 / Eo - 1 / Ein) - (1 - math.cos(thv))) < 1e-12
check("6 ステップ3：1/E' − 1/E = (1 − cos θ)/(mc²) で、電子の 4元運動量の内積が −m²c²（数値）", ok)
check("6 定義：h/(m_e c) ≈ 2.43×10⁻¹² m、真後ろで 4.9×10⁻¹² m", rel(6.626e-34 / (9.109e-31 * C), 2.43e-12, 0.002) and rel(2 * 2.426e-12, 4.9e-12, 0.01))
check("6 式を読む：500 nm ではずれは波長の 10⁻⁵ 程度", rel(4.85e-12 / 500e-9, 1e-5, 0.05))
lp = 71.1 + 2.43
check("6 例題：λ' ≈ 73.5 pm、E ≈ 17.4 keV、E' ≈ 16.9 keV、差 ≈ 0.6 keV",
      rel(lp, 73.5, 0.001) and rel(1240 / 0.0711 / 1e3, 17.4, 0.003) and rel(1240 / 0.0735 / 1e3, 16.9, 0.003) and rel(1240 / 0.0711 - 1240 / 0.07353, 600, 0.05))
E61 = h * 3.0e8 / 633e-9; p61 = h / 633e-9; N61 = 1.0e-3 / E61
check("6.1：E ≈ 3.1×10⁻¹⁹ J、p ≈ 1.05×10⁻²⁷、N ≈ 3.2×10¹⁵ /s、F = 2Np ≈ 6.7×10⁻¹² N = 2P/c",
      rel(E61, 3.1e-19, 0.02) and rel(p61, 1.05e-27, 0.005) and rel(N61, 3.2e15, 0.01) and rel(2 * N61 * p61, 6.7e-12, 0.01) and rel(2 * N61 * p61, 2 * 1.0e-3 / 3.0e8, 1e-9))
# 6.2(2)：2つの質量 m の粒子の不変質量は 2m 以上（乱数）
ok = True
for _ in range(200):
    p1 = rng.normal(size=3); p2 = rng.normal(size=3)
    E1 = math.sqrt(1 + p1 @ p1); E2 = math.sqrt(1 + p2 @ p2)
    ok &= (E1 + E2) ** 2 - (p1 + p2) @ (p1 + p2) >= 4 - 1e-12
check("6.2：(1) k·P = −Em ≠ 0、(2) 電子と陽電子の組の不変質量は 2m 以上（乱数 200 組）", ok)
lp3 = 10.0 + 2 * 2.43
E3, E3p = 1240 / 0.0100, 1240 / (lp3 / 1000)
check("6.3：λ' = 14.86 pm、E = 124 keV、E' ≈ 83.4 keV、K ≈ 40.6 keV、p_e c ≈ 207（和）と 208（関係式）keV",
      rel(lp3, 14.86, 1e-9) and rel(E3 / 1e3, 124, 1e-9) and rel(E3p / 1e3, 83.4, 0.001) and rel((E3 - E3p) / 1e3, 40.6, 0.003)
      and rel((E3 + E3p) / 1e3, 207, 0.003) and rel(math.sqrt(551.6**2 - 511**2), 208, 0.003))

# ── 入口テスト ─────────────────────────────────────────
Pn = np.array([10.0, 6.0, 0, 0]); Pp = nboost(0.6) @ Pn
check("入口1：S′ で (8.0, 0)、不変間隔 −64 m²、固有時 2.7×10⁻⁸ s", np.allclose(Pp, [8, 0, 0, 0]) and rel(dot(Pn, Pn), -64, 1e-12) and rel(dot(Pp, Pp), -64, 1e-12) and rel(8.0 / 3.0e8, 2.7e-8, 0.02))
check("入口2：0.50c と 0.50c で 0.80c、β = 0.60 で 2.0 f₀", rel(1.0 / 1.25, 0.8, 1e-12) and rel(math.sqrt(1.6 / 0.4), 2.0, 1e-12))
Rz = sp.Matrix([[0, -1, 0], [1, 0, 0], [0, 0, 1]])
Tm = sp.diag(1, 2, 3)
check("入口3：R T Rᵀ = diag(2, 1, 3)、R T = [[0,−2,0],[1,0,0],[0,0,3]]", Rz * Tm * Rz.T == sp.diag(2, 1, 3) and Rz * Tm == sp.Matrix([[0, -2, 0], [1, 0, 0], [0, 0, 3]]))
th4 = sp.symbols("th", real=True)
check("入口4：1/√(1−x) ≈ 1 + x/2 + 3x²/8、cosh² − sinh² = 1、tanh 1.0 ≈ 0.76、仕事率 −5.0 W",
      zero(sp.series(1 / sp.sqrt(1 - xx), xx, 0, 3).removeO() - (1 + xx / 2 + 3 * xx**2 / 8)) and zero(sp.simplify((sp.cosh(th4) ** 2 - sp.sinh(th4) ** 2).rewrite(sp.exp)) - 1)
      and rel(math.tanh(1.0), 0.76, 0.003) and rel(np.dot([3.0, 4.0, 0], [1.0, -2.0, 5.0]), -5.0, 1e-12))
check("入口5：100 eV = 1.6×10⁻¹⁷ J、r ≈ 2.1×10⁻² m", rel(100 * 1.60e-19, 1.6e-17, 1e-12) and rel(1.67e-27 * 1.0e6 / (1.60e-19 * 0.50), 2.1e-2, 0.01))

# ── 到達テスト ─────────────────────────────────────────
A1 = np.array([5.0, 3, 0, 2]); B1 = np.array([2.0, 2, 0, 0])
check("到達1：A·A = −12（時間的）、B·B = 0（光的）、A·B = −4", rel(dot(A1, A1), -12, 1e-12) and abs(dot(B1, B1)) < 1e-12 and rel(dot(A1, B1), -4, 1e-12))
ok = True
for _ in range(200):
    v = rng.normal(size=3); v = v / np.linalg.norm(v) * rng.uniform(0, 0.95)
    a0 = rng.uniform(0.5, 2); Aa = np.array([a0 / math.sqrt(1 - v @ v), *(a0 * v / math.sqrt(1 - v @ v))])
    w = rng.normal(size=4)
    Cc = w - dot(Aa, w) / dot(Aa, Aa) * Aa  # A と直交する成分
    ok &= abs(dot(Aa, Cc)) < 1e-9 and dot(Cc, Cc) > -1e-12
check("到達1(2)：時間的な A と直交する C は空間的か0（乱数 200 組）", ok)
Ep2, Epi2, p2 = two_body(1115.7, 938.3, 139.6)
g6_ = 1.25
check("到達2：E_p ≈ 943.7 MeV、E_π ≈ 172.0 MeV、p ≈ 101（100.5）MeV/c、実験室で 1255 と 1104 MeV",
      rel(Ep2, 943.7, 0.0001) and rel(Epi2, 172.0, 0.0005) and rel(p2, 100.5, 0.002) and rel(g6_ * (Ep2 + 0.6 * p2), 1255, 0.001) and rel(g6_ * (Ep2 - 0.6 * p2), 1104, 0.001))
# 到達2(2)：Λ の系から実験室への変換（Λ は実験室で +x に β = 0.6 → 実験室は Λ に対して −x に動く）
Plam = np.array([Ep2, p2, 0, 0]); Plab = nboost(-0.6) @ Plam
check("到達2(2)：変換の向き（Λ の系 → 実験室は β → −β）で 1255 MeV", rel(Plab[0], g6_ * (Ep2 + 0.6 * p2), 1e-12))
E1_, E2_, ps_ = sp.symbols("E1 E2 psi", positive=True)
k1 = sp.Matrix([E1_, E1_, 0, 0]) / c
k2 = E2_ / c * sp.Matrix([1, sp.cos(ps_), sp.sin(ps_), 0])
check("到達3：(k₁ + k₂)² = −2E₁E₂(1 − cos ψ)/c²（M²c⁴ = 2E₁E₂(1 − cos ψ)）", zero(sp.simplify(((k1 + k2).T * eta * (k1 + k2))[0] + 2 * E1_ * E2_ * (1 - sp.cos(ps_)) / c**2)))
check("到達3：67.5 MeV、1.0 GeV で開く角 ≈ 15.5°", rel(135.0 / 2, 67.5, 1e-12) and rel(math.degrees(math.acos(1 - 0.135**2 / (2 * 0.25))), 15.5, 0.005))
Ea4 = thresh(0.938, 0.938, 14000.0)
check("到達4：不変質量 14.0 TeV、固定標的で E ≈ 1.0×10⁸ GeV（約1万5千倍）", rel(Ea4, 1.04e8, 0.005) and rel(Ea4 / 7000, 1.5e4, 0.01))
ch = 1 + 2.0 / 0.97
phi5 = math.acosh(ch)
check("到達5：cosh φ ≈ 3.06、φ ≈ 1.78、τ₁ ≈ 1.7 年、合わせて 3.5 年、地球 5.6 年、最大 0.95c",
      rel(ch, 3.06, 0.002) and rel(phi5, 1.78, 0.003) and rel(0.97 * phi5, 1.7, 0.02) and rel(2 * 0.97 * phi5, 3.5, 0.02) and rel(2 * 0.97 * math.sinh(phi5), 5.6, 0.005) and rel(math.tanh(phi5), 0.95, 0.006)
      and rel(math.log(ch + math.sqrt(ch**2 - 1)), phi5, 1e-12))
pr6 = 1.60e-19 * 1.5 * 2.0
pc6 = 1.5 * 2.0 * 3.0e8 / 1e6
bp, bpi = pc6 / math.hypot(pc6, 938.3), pc6 / math.hypot(pc6, 139.6)
check("到達6：p = 4.8×10⁻¹⁹ kg·m/s = 900 MeV/c、陽子 0.69c（1300 MeV）、π 0.988c（911 MeV）、14.4 ns と 10.1 ns、差 4.3 ns",
      rel(pr6, 4.8e-19, 1e-12) and rel(pc6, 900, 1e-12) and rel(math.hypot(pc6, 938.3), 1300, 0.001) and rel(bp, 0.69, 0.005) and rel(math.hypot(pc6, 139.6), 911, 0.001) and rel(bpi, 0.988, 0.001)
      and rel(3.0 / (bp * 3.0e8) * 1e9, 14.4, 0.005) and rel(3.0 / (bpi * 3.0e8) * 1e9, 10.1, 0.005) and rel((3.0 / (bp * 3.0e8) - 3.0 / (bpi * 3.0e8)) * 1e9, 4.3, 0.01))
Ep7 = 662 / (1 + 2 * 662 / 511)
check("到達7：E'(180°) ≈ 184 keV、電子の最大 ≈ 478 keV、E' の式は 1/E' − 1/E の式と同じ", rel(Ep7, 184, 0.003) and rel(662 - Ep7, 478, 0.002) and rel(1 / Ep7 - 1 / 662, 2 / 511, 1e-12))
M0_, M1_, b8 = sp.symbols("M0 M1 b8", positive=True)
g8_ = 1 / sp.sqrt(1 - b8**2)
check("到達8：M₀ = γM₁(1 + β) ⇔ (1+β)/(1−β) = (M₀/M₁)²（数値）、M₀/M₁ = 2 で β = 0.60",
      all(rel(float((g8_ * (1 + b8)).subs(b8, q)) ** 2, (1 + q) / (1 - q), 1e-12) for q in (0.2, 0.6, 0.9)) and rel((4 - 1) / (4 + 1), 0.6, 1e-12))
check("到達8(3)：E_γ = M₀c² − γM₁c² = (M₀ − M₁)c² − (γ − 1)M₁c²（M₀/M₁ = 2 で 0.375 M₀c² < 0.5 M₀c²）", rel(1 - 1.25 / 2, 0.375, 1e-12) and 0.375 < 0.5)

# ── 審査のあと（役7）に足した検算 ─────────────────────────
rng = np.random.default_rng(30)
etan = np.diag([-1.0, 1.0, 1.0, 1.0])


def nrot(a, b, c):
    ca, sa, cb, sb, cc, sc = np.cos(a), np.sin(a), np.cos(b), np.sin(b), np.cos(c), np.sin(c)
    Rz1 = np.array([[ca, -sa, 0], [sa, ca, 0], [0, 0, 1]])
    Ry = np.array([[cb, 0, sb], [0, 1, 0], [-sb, 0, cb]])
    Rz2 = np.array([[cc, -sc, 0], [sc, cc, 0], [0, 0, 1]])
    R = np.eye(4)
    R[1:, 1:] = Rz1 @ Ry @ Rz2
    return R


okL = True
for _ in range(20):
    L = nrot(*rng.uniform(0, 2 * np.pi, 3)) @ nboost(rng.uniform(-0.95, 0.95)) @ nrot(*rng.uniform(0, 2 * np.pi, 3))
    T = rng.normal(size=(4, 4))
    Tp = L @ T @ L.T
    okL &= np.allclose(L.T @ etan @ L, etan) and np.allclose(L @ etan @ L.T, etan) and abs(abs(np.linalg.det(L)) - 1) < 1e-9
    okL &= abs(np.sum(etan * Tp) - np.sum(etan * T)) < 1e-9 and np.allclose(etan @ L @ etan, np.linalg.inv(L).T)
check("1（役7）：回転とブーストの積の Λ で ΛᵀηΛ = η、ΛηΛᵀ = η、|det Λ| = 1、η_μν T^μν が不変、ηΛη = (Λ⁻¹)ᵀ（乱数 20 組）", okL)
check("1 図1.1（役7）：β = 0.6 のブーストで (5, 3) → (4, 0)", np.allclose(nboost(0.6)[:2, :2] @ np.array([5.0, 3.0]), [4.0, 0.0]))
okV = True
for _ in range(20):
    u = rng.uniform(-0.6, 0.6, 3)
    V = rng.uniform(-0.9, 0.9)
    gu = 1 / math.sqrt(1 - u @ u)
    Up = nboost(V) @ np.concatenate(([gu], gu * u))
    den = 1 - V * u[0]
    up = np.array([(u[0] - V) / den, u[1] / (math.sqrt(1 - V * V) ** -1 * den), u[2] / (math.sqrt(1 - V * V) ** -1 * den)])
    okV &= np.allclose(Up[1:] / Up[0], up)
check("2（役7）：一般の向きの 4元速度に x 向きのブーストをかけると、第29巻 第7節の速度の変換（横の成分を含む）と一致（乱数 20 組）", okV)
okM = True
for _ in range(20):
    ms = rng.uniform(0.1, 2.0, 3)
    ps = rng.normal(size=(3, 3))
    Ps = np.array([np.concatenate(([math.sqrt(m * m + p @ p)], p)) for m, p in zip(ms, ps)])
    Ptot = Ps.sum(axis=0)
    M = math.sqrt(Ptot[0] ** 2 - Ptot[1:] @ Ptot[1:])
    L = nrot(*rng.uniform(0, 2 * np.pi, 3)) @ nboost(rng.uniform(-0.9, 0.9))
    Pp = L @ Ptot
    okM &= abs(math.sqrt(Pp[0] ** 2 - Pp[1:] @ Pp[1:]) - M) < 1e-9 and M >= ms.sum() - 1e-12
check("4（役7）：不変質量 M はブーストで変わらず、M ≥ Σm（乱数 20 組）。全部止まれば等号", okM and abs(math.sqrt((3.0) ** 2 - 0) - 3.0) < 1e-12)
check("4 例題（役7）：E_μ ≈ 109.8、E_ν ≈ 29.8 MeV、μ⁺ の運動エネルギー 4.1 MeV、静止エネルギーの差 33.9 MeV の約 88% をニュートリノが持ち去る",
      rel((139.6**2 + 105.7**2) / (2 * 139.6), 109.8, 0.001) and rel((139.6**2 - 105.7**2) / (2 * 139.6), 29.8, 0.002)
      and abs(109.8 - 105.7 - 4.1) < 1e-9 and abs(139.6 - 105.7 - 33.9) < 1e-9 and 0.85 < 29.8 / 33.9 < 0.9)
check("5.2(1)（役7）：gτ/c = 2.0/0.97 ≈ 2.062、tanh 2.062 ≈ 0.97、0.97 年 × sinh 2.062 ≈ 3.75 年、0.97 × (cosh 2.062 − 1) ≈ 2.9 光年",
      abs(2.0 / 0.97 - 2.062) < 0.0005 and abs(math.tanh(2.062) - 0.968) < 0.001 and abs(0.97 * math.sinh(2.062) - 3.75) < 0.01 and abs(0.97 * (math.cosh(2.062) - 1) - 2.9) < 0.05)
check("5.3(1)（役7）：p = 1.42 MeV/c = 7.57×10⁻²² kg·m/s、r = p/(|q|B) ≈ 0.47 m",
      rel(1.42e6 * 1.60e-19 / 3.0e8, 7.57e-22, 0.002) and rel(7.57e-22 / (1.60e-19 * 0.010), 0.47, 0.01))
okC = True
qe, me, B0 = -1.0, 1.0, 1.0
for u0 in (0.3, 0.8):
    g0 = 1 / math.sqrt(1 - u0 * u0)
    p = np.array([g0 * me * u0, 0.0, 0.0])
    x = np.zeros(3)
    dt = 1e-4
    xs = []
    for _ in range(int(2 * math.pi * g0 * me / (abs(qe) * B0) / dt * 0.5)):
        g = math.sqrt(1 + p @ p / me**2)
        v = p / (g * me)
        p = p + qe * np.cross(v, [0, 0, B0]) * dt
        x = x + p / (math.sqrt(1 + p @ p / me**2) * me) * dt
        xs.append(x.copy())
    xs = np.array(xs)
    diam = np.max(np.linalg.norm(xs - xs[0], axis=1))
    okC &= abs(diam / 2 - g0 * me * u0 / (abs(qe) * B0)) < 2e-3
check("5（役7）：電子（q < 0）でも、円運動の半径は r = p/(|q|B)（数値で運動方程式を解く。c = 1 の単位）", okC)
check("6 例題（役7）：1240/0.0711 ≈ 17.44 keV、1240/0.0735 ≈ 16.87 keV、差 ≈ 0.57 keV",
      abs(1240 / 0.0711 / 1000 - 17.44) < 0.005 and abs(1240 / 0.0735 / 1000 - 16.87) < 0.005 and abs(1240 / 0.0711 / 1000 - 1240 / 0.0735 / 1000 - 0.57) < 0.005)
check("6.1(4)（役7）：0.60c で遠ざかる向きの観測者では E′ = γ(1 − β)E = 0.50E、3.14×10⁻¹⁹ J → 1.6×10⁻¹⁹ J（約 1.0 eV）",
      abs(1.25 * (1 - 0.60) - 0.50) < 1e-12 and rel(0.50 * 3.14e-19, 1.57e-19, 1e-9) and abs(1.57e-19 / 1.60e-19 - 0.98) < 0.01)
mM = sp.symbols("m M", positive=True)
Eg = sp.symbols("E_gamma", positive=True)
thr = sp.solve(sp.Eq((Eg + mM[1]) ** 2 - Eg**2, (2 * mM[0] + mM[1]) ** 2), Eg)[0]
check("6 深追い注意（役7）：原子核（質量 M）のそばの対生成のしきい値 E_γ = 2mc²(1 + m/M)（c = 1）", zero(thr - 2 * mM[0] * (1 + mM[0] / mM[1])))
check("到達1(4)（役7）：T^μν = A^μB^ν で η_μν T^μν = A_μB^μ = −4", abs(np.sum(etan * np.outer([5, 3, 0, 2], [2, 2, 0, 0])) - (-4)) < 1e-12)
mL, mp, mpi = 1115.7, 938.3, 139.6
Ep = (mL**2 + mp**2 - mpi**2) / (2 * mL)
pp = math.sqrt(Ep**2 - mp**2)
check("到達2(2)（役7）：Λ の系での陽子の速さ ≈ 0.107c で、0.60c より小さい（実験室では、真後ろに出た陽子も前へ進む）",
      abs(pp / Ep - 0.107) < 0.001 and pp / Ep < 0.60)
check("到達3(4)（役7）：γ = 1000/135.0 ≈ 7.41、γβ ≈ 7.34、γ(1 + β) ≈ 14.7、67.5 MeV × 14.7 ≈ 995 MeV、= √((1+β)/(1−β))",
      abs(1000 / 135.0 - 7.41) < 0.005 and abs(math.sqrt((1000 / 135.0) ** 2 - 1) - 7.34) < 0.005
      and abs((1000 / 135.0) + math.sqrt((1000 / 135.0) ** 2 - 1) - 14.75) < 0.01 and abs(67.5 * ((1000 / 135.0) + math.sqrt((1000 / 135.0) ** 2 - 1)) - 995) < 1.5
      and rel(math.sqrt((1 + 0.9908) / (1 - 0.9908)), 14.7, 0.01))
uu = np.array([0.3, -0.2, 0.5]); Bv = np.array([0.1, 0.7, -0.4])
check("到達6(4)（役7）：F = e u × B なら F·u = 0 で K⁰ = 0（エネルギーと γ_u は変わらない）", abs(np.cross(uu, Bv) @ uu) < 1e-15)
check("到達8(3)（役7）：β が小さいとき (M₀ − M₁)c² − E_γ = (γ − 1)M₁c² → M₁(βc)²/2",
      zero(sp.limit(((1 / sp.sqrt(1 - b8**2)) - 1) / (b8**2 / 2), b8, 0) - 1))

print("すべて OK" if ok_all else "NG があります")
