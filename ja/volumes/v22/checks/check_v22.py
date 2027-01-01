#!/usr/bin/env python3
"""第22巻「物質中の電磁場」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v22/checks/check_v22.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import sympy as sp

x, y, z, t = sp.symbols("x y z t", real=True)
r, s, th = sp.symbols("r s theta", positive=True)
a, b, d, R, A_, Q, q, I, V, k, ell, L, w, g_ = sp.symbols("a b d R A Q q I V k ell L w g", positive=True)
mu0, eps0, er, mur, E0, P0, M0, N_, rho, rhom, grav = sp.symbols("mu_0 epsilon_0 epsilon_r mu_r E_0 P_0 M N rho rho_m g_grav", positive=True)
e_ = sp.Symbol("e", positive=True)
pi = sp.pi
MU0, EPS0, E_CH, K4 = 4 * math.pi * 1e-7, 8.85e-12, 1.6e-19, 4 * math.pi * 8.85e-12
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


def zv(Vv):
    return all(zz(c) for c in Vv)


def grad(f):
    return sp.Matrix([sp.diff(f, x), sp.diff(f, y), sp.diff(f, z)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def lap(f):
    return sp.diff(f, x, 2) + sp.diff(f, y, 2) + sp.diff(f, z, 2)


# ── 第1節　分極 ─────────────────────────────────────────
dd = sp.Symbol("d_n", positive=True)
Ecl = sp.Symbol("E", positive=True)
# 電子雲（電荷 -Ze、半径 a）の中の電場は (−Ze) r / (4π ε0 a³)。原子核のつり合い Ze E − (Ze)² d/(4πε0a³) = 0
Zs = sp.Symbol("Z", positive=True)
dsol = sp.solve(sp.Eq(Zs * e_ * Ecl - (Zs * e_) ** 2 * dd / (4 * pi * eps0 * a**3), 0), dd)[0]
check("第1節・到達1(1)：p = Ze d = 4πε0a³E（Z によらない）", zz(Zs * e_ * dsol - 4 * pi * eps0 * a**3 * Ecl))
a0 = 0.53e-10
check("第1節：(0.53e-10)³ ≈ 1.5e-31 m³、9/2 倍 ≈ 6.7e-31 m³", rel(a0**3, 1.5e-31, 0.01) and rel(4.5 * a0**3, 6.7e-31, 0.01))
dH = K4 * 1.5e-31 * 1.0e6 / E_CH
check("第1節：水素のずれ d ≈ 1.0e-16 m、d/a ≈ 2e-6", rel(dH, 1.0e-16, 0.05) and rel(dH / a0, 2e-6, 0.05))
alAr = K4 * 1.64e-30
PAr = 2.7e25 * alAr * 1.0e5
check("第1節：アルゴン α ≈ 1.82e-40、P ≈ 4.9e-10 C/m²、P/(ε0E) ≈ 5.6e-4", rel(alAr, 1.82e-40, 0.01) and rel(PAr, 4.9e-10, 0.01) and rel(PAr / (EPS0 * 1e5), 5.6e-4, 0.02) and rel(EPS0 * 1e5, 8.85e-7, 0.001))
check("確認1.1：a ≈ 1.18e-10 m、p ≈ 1.8e-35 C·m、d ≈ 1.1e-16 m", rel((1.64e-30) ** (1 / 3), 1.18e-10, 0.01) and rel(alAr * 1e5, 1.82e-35, 0.01) and rel(alAr * 1e5 / E_CH, 1.1e-16, 0.05))
Pw = 3.3e28 * 6.2e-30
check("確認1.2：P ≈ 0.20 C/m²、7.0e-5/0.20 ≈ 3.5e-4", rel(Pw, 0.20, 0.03) and rel(7.0e-5 / 0.20, 3.5e-4, 0.03))
check("確認1.3：Nα/ε0 = 4πN·α/(4πε0)", zz(N_ * sp.Symbol("al") / eps0 - 4 * pi * N_ * sp.Symbol("al") / (4 * pi * eps0)))

# ── 第2節　分極電荷 ──────────────────────────────────────
# 一様に分極した球：+ρ0 の球（中心 d/2）と −ρ0 の球（中心 −d/2）の中の電場の和
rho0 = sp.Symbol("rho_0", positive=True)
dv = sp.Matrix(sp.symbols("d1 d2 d3", real=True))
rv = sp.Matrix([x, y, z])
Ein = rho0 * (rv - dv / 2) / (3 * eps0) - rho0 * (rv + dv / 2) / (3 * eps0)
check("第2節：一様に分極した球の中 E = −P/(3ε0)（P = ρ0 d）", zv(Ein + rho0 * dv / (3 * eps0)))
check("第2節：外の双極子モーメント ρ0(4πR³/3)d = (4πR³/3)P", zz(rho0 * 4 * pi * R**3 / 3 - 4 * pi * R**3 / 3 * rho0))
Pv = k * rv
check("確認2.2：ρb = −3k、σb = kR、合計 0、中の E = −kr/ε0 = −P/ε0", zz(-div(Pv) + 3 * k) and zz(-3 * k * 4 * pi * R**3 / 3 + k * R * 4 * pi * R**2) and zz((-4 * pi * k * r**3 / eps0) / (4 * pi * r**2) + k * r / eps0))

# ── 第3節　電束密度 ─────────────────────────────────────
tt = sp.Symbol("t_s", positive=True)
C31 = eps0 * A_ / (d - tt + tt / er)
check("確認3.1：C = ε0A/(d − t + t/εr)、t=0 で ε0A/d、t=d で εrε0A/d", zz(C31.subs(tt, 0) - eps0 * A_ / d) and zz(C31.subs(tt, d) - er * eps0 * A_ / d))
check("確認3.2：内側の面の分極電荷の合計 −(1 − 1/εr)q、外側 +(1 − 1/εr)q（合計 0）", zz(-(1 - 1 / er) * q / (4 * pi * a**2) * 4 * pi * a**2 + (1 - 1 / er) * q / (4 * pi * b**2) * 4 * pi * b**2))
check("確認3.3：2π×2.3×8.85e-12/ln3.5 ≈ 1.0e-10 F/m", rel(2 * math.pi * 2.3 * EPS0 / math.log(1.75 / 0.50), 1.0e-10, 0.03))

# ── 第4節　境界条件（電場） ───────────────────────────────
check("第4節 図4.1：tanθ2 = 3 tan30° → θ2 ≈ 60°", abs(math.degrees(math.atan(3 * math.tan(math.radians(30)))) - 60) < 0.5)
t41 = 80 * math.tan(math.radians(10))
check("確認4.1：tanθ2 ≈ 14.1、θ2 ≈ 86°、E2/E1 ≈ 0.17", rel(t41, 14.1, 0.01) and abs(math.degrees(math.atan(t41)) - 86) < 0.5 and rel(math.sin(math.radians(10)) / math.sin(math.radians(86)), 0.174, 0.01))
rr = sp.sqrt(x**2 + y**2 + z**2)


def sphere_ok(eps_in, eps_out, Ain, Bout):
    """球の中 φ = −A z、外 φ = −E0 z + B z / r³ が、ラプラス方程式と r = R の条件を満たすか"""
    phin = -Ain * z
    phout = -E0 * z + Bout * z / rr**3
    lap_ok = zz(lap(phin)) and zz(lap(phout))
    # 球座標で r = R の条件を見る（z = r cosθ）
    rs, c = sp.symbols("r_s c", positive=True)
    pin = phin.subs(z, rs * c)
    pout = (-E0 * rs * c + Bout * c / rs**2)
    cont = zz((pin - pout).subs(rs, R))
    dn = zz((-eps_in * sp.diff(pin, rs) + eps_out * sp.diff(pout, rs)).subs(rs, R))
    return lap_ok and cont and dn


Ad = 3 * E0 / (er + 2)
Bd = (er - 1) / (er + 2) * E0 * R**3
check("第4節・到達4(1)：誘電体の球 E中 = 3E0/(εr+2)、外の係数 (εr−1)/(εr+2)E0R³ が条件を満たす", sphere_ok(er * eps0, eps0, Ad, Bd))
check("到達4(2)：εr → ∞ で A → 0、B → E0R³（導体球）", sp.limit(Ad, er, sp.oo) == 0 and zz(sp.limit(Bd, er, sp.oo) - E0 * R**3))
Ac = 3 * er * E0 / (2 * er + 1)
check("到達4(3)：誘電体の中の球形のすき間 E = 3εrE0/(2εr+1)（条件を満たす）、εr → ∞ で 3E0/2", sphere_ok(eps0, er * eps0, Ac, R**3 * (E0 - Ac)) and zz(sp.limit(Ac, er, sp.oo) - 3 * E0 / 2))
check("確認4.2：εr=4 で E中 = E0/2、P = (3/2)ε0E0、外の法線成分 2E0（θ=0）、D の法線 2ε0E0 でつながる", zz(Ad.subs(er, 4) - E0 / 2) and zz(eps0 * 3 * E0 / 2 - sp.Rational(3, 2) * eps0 * E0) and zz((E0 + 2 * Bd / R**3).subs(er, 4) - 2 * E0) and zz(4 * eps0 * E0 / 2 - eps0 * 2 * E0))

# ── 第5節　誘電体とエネルギー ─────────────────────────────
e1, e2, d1, d2 = sp.symbols("epsilon_1 epsilon_2 d_1 d_2", positive=True)
U51 = Q**2 / (2 * A_) * (d1 / e1 + d2 / e2)
C51 = A_ / (d1 / e1 + d2 / e2)
check("確認5.1：(1/2)∫D·E = Q²/(2C)", zz(U51 - Q**2 / (2 * C51)))
xx = sp.Symbol("x_in", positive=True)
Cslab = eps0 * w * (er * xx + (L - xx)) / d
check("第5節：板の力 (V²/2)dC/dx = ε0(εr−1)wV²/(2d)（x によらない）", zz(V**2 / 2 * sp.diff(Cslab, xx) - eps0 * (er - 1) * w * V**2 / (2 * d)))
Fsl = EPS0 * 2 * 0.10 * 1e6 / (2 * 1e-3)
check("第5節 例題：F ≈ 8.9e-4 N（約 0.09 g の重さ）", rel(Fsl, 8.9e-4, 0.01) and rel(Fsl / 9.8 * 1e3, 0.09, 0.02))
check("確認5.2：引き出す仕事 Q²/(2C0)(1 − 1/εr) > 0", zz(Q**2 / (2 * sp.Symbol("C0")) - Q**2 / (2 * er * sp.Symbol("C0")) - Q**2 / (2 * sp.Symbol("C0")) * (1 - 1 / er)))
check("確認5.3：h = ε0(εr−1)V²/(2ρm g d²) ≈ 6.0e-4 m", rel(EPS0 * 1.2 * 1e6 / (2 * 900 * 9.8 * 1e-6), 6.0e-4, 0.01))

# ── 第6節　磁化 ─────────────────────────────────────────
Mv = sp.Matrix([0, 0, k * x])
check("確認6.3：rot M = (0, −k, 0)、div(rot M) = 0、x=d の面電流 kd e_y", zv(rot(Mv) - sp.Matrix([0, -k, 0])) and zz(div(rot(Mv))) and zv((k * d * ez).cross(ex) - k * d * ey))
I61 = E_CH * 2.2e6 / (2 * math.pi * 0.53e-10)
m61 = E_CH * 2.2e6 * 0.53e-10 / 2
M61 = 8.5e28 * 2.2 * m61
check("確認6.1：I ≈ 1.1e-3 A、m ≈ 9.3e-24 A·m²、M ≈ 1.7e6 A/m、μ0M ≈ 2.2 T", rel(I61, 1.06e-3, 0.03) and rel(m61, 9.3e-24, 0.01) and rel(M61, 1.7e6, 0.04) and rel(MU0 * M61, 2.2, 0.03))
check("第6節 例題：M = 1.0e6 A/m で μ0M ≈ 1.26 T", rel(MU0 * 1.0e6, 1.26, 0.01))
check("確認6.2：m = Mt·πa² = 磁化 × 体積", zz(M0 * sp.Symbol("t_d") * pi * a**2 - M0 * (pi * a**2 * sp.Symbol("t_d"))))

# ── 第7節　磁場の強さ H ─────────────────────────────────
H7 = 500 * 0.50 / (2 * math.pi * 0.10)
check("第7節 例題：H ≈ 4.0e2 A/m、B ≈ 1.0 T、鉄心なし 5.0e-4 T", rel(H7, 4.0e2, 0.01) and rel(2000 * MU0 * H7, 1.0, 0.01) and rel(MU0 * H7, 5.0e-4, 0.01))
check("確認7.2：長い円柱（横向き）H = −M/2、B = μ0M/2；板 H = −M、B = 0", zz((mu0 * (-M0 / 2 + M0)) - mu0 * M0 / 2) and zz(mu0 * (-M0 + M0)))
check("確認7.3：内側の側面の磁化電流の合計 (μr−1)NI、合わせて μr NI", zz((mur - 1) * N_ * I / (2 * pi * r) * 2 * pi * r - (mur - 1) * N_ * I) and zz(N_ * I + (mur - 1) * N_ * I - mur * N_ * I))
# 一様に磁化した球：表面の面電流 K = M sinθ e_φ の輪を重ねて、中心の磁場を数値積分
nseg = 20000
Bc = 0.0
for i in range(nseg):
    thc = (i + 0.5) * math.pi / nseg
    Bc += 0.5 * math.sin(thc) ** 3 * (math.pi / nseg)  # μ0 M = 1、半径 1
check("第7節・到達7(2)：一様に磁化した球の中心の磁場 = (2/3)μ0M（面電流の輪の重ね合わせ）", abs(Bc - 2 / 3) < 1e-6)
# 中心以外の点（z 軸上 z0）でも同じ値になるか
z0 = 0.4
Bz = 0.0
for i in range(nseg):
    thc = (i + 0.5) * math.pi / nseg
    rho_r, zr = math.sin(thc), math.cos(thc)
    dI = math.sin(thc) * (math.pi / nseg)
    Bz += dI * rho_r**2 / (2 * (rho_r**2 + (zr - z0) ** 2) ** 1.5)
check("到達7(2)：球の中の軸上の点（z = 0.4R）でも B = (2/3)μ0M（一様）", abs(Bz - 2 / 3) < 1e-5)
check("到達7(3)：同軸の磁化電流 内側 +χI、外側 −χI、B = μ0(1+χ)I/(2πs)", zz(sp.Symbol("chi") * I / (2 * pi * a) * 2 * pi * a - sp.Symbol("chi") * I) and zz(mu0 * (I + sp.Symbol("chi") * I) / (2 * pi * s) - mu0 * (1 + sp.Symbol("chi")) * I / (2 * pi * s)))

# ── 第8節　物質中のマクスウェル方程式 ────────────────────────
Px, Py, Pz = [sp.Function(n_)(x, y, z, t) for n_ in ("P_x", "P_y", "P_z")]
Pf = sp.Matrix([Px, Py, Pz])
rhob = -div(Pf)
check("第8節：分極電荷の連続の式 ∂ρb/∂t + div(∂P/∂t) = 0", zz(sp.diff(rhob, t) + div(sp.diff(Pf, t))))
Mx, My, Mz = [sp.Function(n_)(x, y, z, t) for n_ in ("M_x", "M_y", "M_z")]
Mf = sp.Matrix([Mx, My, Mz])
Ex_, Ey_, Ez_ = [sp.Function(n_)(x, y, z, t) for n_ in ("E_x", "E_y", "E_z")]
Ef = sp.Matrix([Ex_, Ey_, Ez_])
Jf = sp.Matrix([sp.Function(n_)(x, y, z, t) for n_ in ("J_x", "J_y", "J_z")])
Bf = sp.Matrix([sp.Function(n_)(x, y, z, t) for n_ in ("B_x", "B_y", "B_z")])
# rot B = μ0(Jf + ∂P/∂t + rot M) + μ0ε0∂E/∂t のとき、rot(B/μ0 − M) − Jf − ∂(ε0E + P)/∂t は rot B − (右辺) に比例
lhs = rot(Bf / mu0 - Mf) - Jf - sp.diff(eps0 * Ef + Pf, t)
orig = (rot(Bf) - mu0 * (Jf + sp.diff(Pf, t) + rot(Mf)) - mu0 * eps0 * sp.diff(Ef, t)) / mu0
check("第8節：rot H − Jf − ∂D/∂t = (rot B − μ0J − μ0ε0∂E/∂t)/μ0（書き直し）", zv(lhs - orig))
check("確認8.1(1)：div(rot H) = 0 から ∂ρf/∂t + div Jf = 0（div(rot) = 0）", zz(div(rot(Mf))))
check("確認8.1(2)：∂P/∂t ÷ ∂D/∂t = 1 − 1/εr（εr = 5 で 0.8）", zz((er * eps0 - eps0) / (er * eps0) - (1 - 1 / er)) and abs(1 - 1 / 5 - 0.8) < 1e-12)
# 境界条件：n × (K × n) = K（K は面にそう）、スカラー三重積の巡回
Kv = sp.Matrix([sp.Symbol("K1"), sp.Symbol("K2"), 0])
nv = ez
tv = sp.Matrix([sp.cos(th), sp.sin(th), 0])
check("第8節：n×(K×n) = K（K ⟂ n）、K·(n×t) = t·(K×n)", zv(nv.cross(Kv.cross(nv)) - Kv) and zz(Kv.dot(nv.cross(tv)) - tv.dot(Kv.cross(nv))))
check("第8節：右ねじの向き n×t（n = e_z、t = e_x なら e_y）", zv(ez.cross(ex) - ey))
Kz = sp.Symbol("Kz", positive=True)
check("第8節 式を読む：e_s×(0 − K e_z) = K e_φ（φ=0 で e_s = e_x、e_φ = e_y）", zv(ex.cross(-Kz * ez) - Kz * ey))
check("第8節：tan80°/1000 ≈ 5.7e-3", rel(math.tan(math.radians(80)) / 1000, 5.7e-3, 0.01))
den8 = 1.0e-3 + (2 * math.pi * 0.10 - 1.0e-3) / 2000
B8 = MU0 * 250 / den8
check("第8節 例題：分母 ≈ 1.3e-3 m（3.1e-4 を含む）、B ≈ 0.24 T、すき間なし ≈ 1.0 T", rel((2 * math.pi * 0.10 - 1e-3) / 2000, 3.1e-4, 0.02) and rel(den8, 1.3e-3, 0.02) and rel(B8, 0.24, 0.02) and rel(2000 * MU0 * 250 / (2 * math.pi * 0.10), 1.0, 0.01))
Hsym = sp.Symbol("Bs", positive=True)
Bring = sp.solve(sp.Eq(Hsym / (mur * mu0) * (2 * pi * R - g_) + Hsym / mu0 * g_, N_ * I), Hsym)[0]
check("第8節 例題：B = μ0NI/(g + (2πR − g)/μr)", zz(Bring - mu0 * N_ * I / (g_ + (2 * pi * R - g_) / mur)))
den82 = 2.0e-3 + (2 * math.pi * 0.10 - 2.0e-3) / 2000
check("確認8.2：g = 2.0 mm で分母 ≈ 2.3e-3、B ≈ 0.14 T（0.24 T の約6割）、μr → ∞ で μ0NI/g", rel(den82, 2.3e-3, 0.01) and rel(MU0 * 250 / den82, 0.14, 0.03) and abs(MU0 * 250 / den82 / B8 - 0.6) < 0.05 and zz(sp.limit(Bring, mur, sp.oo) - mu0 * N_ * I / g_))
Bn, Bt = 1.5 * math.cos(math.radians(60)), 1.5 * math.sin(math.radians(60)) / 1500
check("確認8.3：Bn = 0.75 T、Bt ≈ 8.7e-4 T、|B| ≈ 0.75 T、θ ≈ 0.066°", abs(Bn - 0.75) < 1e-9 and rel(Bt, 8.7e-4, 0.01) and rel(math.hypot(Bn, Bt), 0.75, 0.001) and abs(math.degrees(math.atan(Bt / Bn)) - 0.066) < 0.002)

# ── 入口テスト ───────────────────────────────────────────
check("入口1(1)：E·4πr² = ρ(4πr³/3)/ε0 → E = ρr/(3ε0)", zz(rho * (4 * pi * r**3 / 3) / eps0 / (4 * pi * r**2) - rho * r / (3 * eps0)))
F2 = sp.Matrix([x, y, z])
check("入口2(1)：流束 4πR³ = ∫div F dV", zz(R * 4 * pi * R**2 - div(F2) * 4 * pi * R**3 / 3))
f2, A2 = x * y, sp.Matrix([x, 0, z])
check("入口2(2)：div(fA) = f div A + A·∇f = 3xy", zz(div(f2 * A2) - 3 * x * y) and zz(f2 * div(A2) + A2.dot(grad(f2)) - 3 * x * y))
Ue = eps0 / 2 * (Q / (eps0 * A_)) ** 2 * A_ * d
check("入口3：C = ε0A/d、U = Q²d/(2ε0A) = Q²/(2C)、F = dU/dd = Q²/(2ε0A)", zz(Ue - Q**2 / (2 * eps0 * A_ / d)) and zz(sp.diff(Ue, d) - Q**2 / (2 * eps0 * A_)))
check("入口5(2)：div(rot B) = 0 から ∂ρ/∂t + div J = 0", zz(div(rot(Bf))))

# ── 到達テスト ───────────────────────────────────────────
aHe = (2.1e-31) ** (1 / 3)
pHe = K4 * 2.1e-31 * 1.0e6
PHe = 2.7e25 * pHe
check("到達1：a ≈ 5.9e-11 m、p ≈ 2.3e-35 C·m、P ≈ 6.3e-10 C/m²、χe ≈ 7.1e-5（2通り）", rel(aHe, 5.9e-11, 0.01) and rel(pHe, 2.3e-35, 0.02) and rel(PHe, 6.3e-10, 0.01) and rel(PHe / (EPS0 * 1e6), 7.1e-5, 0.01) and rel(4 * math.pi * 2.7e25 * 2.1e-31, 7.1e-5, 0.01))
# 到達2：板 0<x<d、P = P0 x/d
Px2 = P0 * x / d
rb2 = -sp.diff(Px2, x)
check("到達2(2)：ρb = −P0/d、σb(d) = P0、σb(0) = 0、合計 0", zz(rb2 + P0 / d) and zz(Px2.subs(x, d) - P0) and zz(Px2.subs(x, 0)) and zz(rb2 * d + P0))
xp = sp.Symbol("xp", positive=True)
# 面電荷の重ね合わせ：位置 X の電場 = Σ σ/(2ε0) sign(X − x′)
Eplanes = (sp.integrate(rb2, (xp, 0, x)) - sp.integrate(rb2, (xp, x, d)) - P0) / (2 * eps0)
check("到達2(3)：板の中 E = −P0x/(ε0d)（面の重ね合わせ）、外 0、D = 0", zz(Eplanes + P0 * x / (eps0 * d)) and zz(-(rb2 * d + P0) / (2 * eps0)) and zz(eps0 * (-P0 * x / (eps0 * d)) + Px2))
check("到達3：C = (εr+1)ε0A/(2d)、正の極板に接する面の σb = −(εr−1)ε0V/d、和 = ε0V/d", zz(er * eps0 * V / d * A_ / 2 + eps0 * V / d * A_ / 2 - (er + 1) * eps0 * A_ / (2 * d) * V) and zz(er * eps0 * V / d - (er - 1) * eps0 * V / d - eps0 * V / d))
Es = V / (s * sp.log(b / a))
U5 = sp.Rational(1, 2) * (er * eps0 * xx + eps0 * (ell - xx)) * sp.integrate(Es**2 * 2 * pi * s, (s, a, b))
C5 = 2 * pi * eps0 * (ell + (er - 1) * xx) / sp.log(b / a)
check("到達5(2)：∫E ds = V、U = CV²/2 で C = 2πε0(ℓ + (εr−1)x)/ln(b/a)", zz(sp.integrate(Es, (s, a, b)) - V) and zz(U5 - C5 * V**2 / 2))
F5 = V**2 / 2 * sp.diff(C5, xx)
hh = sp.solve(sp.Eq(rhom * grav * pi * (b**2 - a**2) * sp.Symbol("h"), F5), sp.Symbol("h"))[0]
check("到達5(3)：F = πε0(εr−1)V²/ln(b/a)、h = ε0(εr−1)V²/(ρm g (b²−a²) ln(b/a))", zz(F5 - pi * eps0 * (er - 1) * V**2 / sp.log(b / a)) and zz(hh - eps0 * (er - 1) * V**2 / (rhom * grav * (b**2 - a**2) * sp.log(b / a))))
Qs = sp.Symbol("Q_c", positive=True)
check("到達5(3)：電荷一定の −∂(Q²/2C)/∂x = (Q²/2C²)dC/dx", zz(-sp.diff(Qs**2 / (2 * C5), xx) - Qs**2 / (2 * C5**2) * sp.diff(C5, xx)))
# 到達6：M = k s e_z（円柱座標で rot は −dMz/ds e_φ）。デカルトで確かめる
M6 = sp.Matrix([0, 0, k * sp.sqrt(x**2 + y**2)])
J6 = rot(M6)
sxy = sp.sqrt(x**2 + y**2)
ephi = sp.Matrix([-y / sxy, x / sxy, 0])
check("到達6(2)：rot M = −k e_φ、K = ka e_φ、半平面を通る電流の合計 0", zv(sp.simplify(J6 + k * ephi)) and zv((k * a * ez).cross(ex) - k * a * ey) and zz(sp.integrate(-k, (s, 0, a)) + k * a))
sp_ = sp.Symbol("sp", positive=True)
check("到達6(3)：B(s) = μ0(ka + ∫_s^a (−k) ds′) = μ0ks = μ0M", zz(mu0 * (k * a + sp.integrate(-k, (sp_, s, a))) - mu0 * k * s))
c8 = 2 * math.pi * 0.05
den_t8 = 5.0e-4 + (c8 - 5.0e-4) / 1000
check("到達8(3)：2πR ≈ 0.314 m、分母 ≈ 8.1e-4 m、μ0NI ≈ 5.03e-4、B ≈ 0.62 T", rel(c8, 0.314, 0.001) and rel(den_t8, 8.1e-4, 0.01) and rel(MU0 * 400, 5.03e-4, 0.001) and rel(MU0 * 400 / den_t8, 0.62, 0.01))
check("到達8(4)：tanθ = tan45°/1000 = 1.0e-3、θ ≈ 0.057°", abs(math.tan(math.radians(45)) / 1000 - 1e-3) < 1e-12 and abs(math.degrees(math.atan(1e-3)) - 0.057) < 0.001)

# ── 審査のあとに足した検算 ─────────────────────────────
check("審査 1-1：1 m³ に 10²⁸ 個なら、1辺 10⁻⁷ m の立方体に 10⁷ 個", rel(1e28 * (1e-7) ** 3, 1e7, 1e-9))
check("審査 1.2：比は丸めずに 7.0e-5/(3.3e28 × 6.2e-30) ≈ 3.4e-4", rel(7.0e-5 / (3.3e28 * 6.2e-30), 3.4e-4, 0.01))
Pp, e0s = sp.symbols("P epsilon_0", positive=True)
check("審査 2.3(3)：球のすぐ外 2P/(3ε0)、すぐ内 −P/(3ε0)、差 P/ε0 = σb/ε0", sp.simplify(2 * (4 * sp.pi / 3) * Pp / (4 * sp.pi * e0s) - 2 * Pp / (3 * e0s)) == 0 and sp.simplify(2 * Pp / (3 * e0s) + Pp / (3 * e0s) - Pp / e0s) == 0)
t1 = math.radians(30); t2 = math.atan(3 * math.tan(t1))
check("審査 4-3：図4.1 の θ2 = 60°、長さの比 sinθ1/sinθ2 ≈ 0.577", abs(math.degrees(t2) - 60) < 1e-9 and abs(math.sin(t1) / math.sin(t2) - 0.577) < 0.001)
er, E0s, thv = sp.symbols("epsilon_r E_0 theta", positive=True)
sb = 3 * e0s * E0s * sp.cos(thv) * (er - 1) / (er + 2)
check("審査 4.2(4)：σb = 3ε0E0cosθ(εr − 1)/(εr + 2) → εr → ∞ で 3ε0E0cosθ", sp.simplify(sp.limit(sb, er, sp.oo) - 3 * e0s * E0s * sp.cos(thv)) == 0)
qv, Qv, Av, d1, d2, ep1, ep2 = sp.symbols("q Q A d_1 d_2 epsilon_1 epsilon_2", positive=True)
dW = (qv / (ep1 * Av) * Av * d1 + qv / (ep2 * Av) * Av * d2) / Av
check("審査 5.1(1)：∫E·δD dV を 0〜Q で足すと Q²/(2A)(d1/ε1 + d2/ε2)", sp.simplify(sp.integrate(dW, (qv, 0, Qv)) - Qv**2 / (2 * Av) * (d1 / ep1 + d2 / ep2)) == 0)
M61 = 8.5e28 * 2.2 * 9.3e-24
check("審査 6.1(2)：M ≈ 1.74×10⁶ A/m、μ0M ≈ 2.2 T", rel(M61, 1.74e6, 0.003) and rel(4e-7 * math.pi * M61, 2.2, 0.01))
check("審査 8.3：tanθ = 8.7e-4/0.75 ≈ 1.16e-3、θ ≈ 0.066°", rel(8.7e-4 / 0.75, 1.16e-3, 0.002) and abs(math.degrees(math.atan(8.7e-4 / 0.75)) - 0.066) < 0.001)
check("審査 F-1：p = 1.11e-10 × 2.1e-31 × 1e6 ≈ 2.33e-35、P = 2.7e25 × 2.33e-35 ≈ 6.3e-10", rel(1.11e-10 * 2.1e-31 * 1e6, 2.33e-35, 0.003) and rel(2.7e25 * 2.33e-35, 6.3e-10, 0.005))
r0 = sp.symbols("rho_0", positive=True)
rx, ry, rz, dx_, dy_, dz_ = sp.symbols("r_x r_y r_z d_x d_y d_z", real=True)
rv = sp.Matrix([rx, ry, rz]); dv = sp.Matrix([dx_, dy_, dz_])
Ein = r0 * (rv - dv / 2) / (3 * e0s) - r0 * (rv + dv / 2) / (3 * e0s)
check("審査 F-11：ずらして重ねた2つの球の中の電場 = −ρ0 d/(3ε0) = −P/(3ε0)（一様）", all(sp.simplify(Ein[i] + r0 * dv[i] / (3 * e0s)) == 0 for i in range(3)))

print("すべて OK" if ok_all else "NG があります")
