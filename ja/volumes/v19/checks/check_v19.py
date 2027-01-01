#!/usr/bin/env python3
"""第19巻「静磁場」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v19/checks/check_v19.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import pathlib
import warnings

import numpy as np
import sympy as sp
from scipy.integrate import quad, dblquad, IntegrationWarning

warnings.simplefilter("ignore", IntegrationWarning)

x, y, z = sp.symbols("x y z", real=True)
r, s, th = sp.symbols("r s theta", positive=True)
a, b, c_, d, R, L, q, Q, Q1, Q2, sig, eps0, E0, A = sp.symbols("a b c d R L q Q Q_1 Q_2 sigma epsilon_0 E_0 A", positive=True)
mu0, I, n_, v_, m_, B, ell, K_ = sp.symbols("mu_0 I n v m B ell K", positive=True)
MU0 = 1.2566e-6
E_CH = 1.6e-19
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
nCu = 8.96e3 / 0.0635 * 6.02e23
check("例題：銅の自由電子 8.5e28 /m³、1.0 A・1.0 mm² で v = 7.4e-5 m/s", close(nCu / 1e28, 8.49, 0.01) and close(1.0e6 / (8.5e28 * 1.6e-19) / 1e-5, 7.35, 0.01))
check("式を読む：銅線 1.0 m・1.0 mm² で R = 0.017 Ω", close(1.0 / (6.0e7 * 1.0e-6), 0.0167, 0.0001))
check("ステップ7：一様な導線で J E A L = I V、I²R = V²/R", zz((I / A) * (I / A / sig) * A * L - I * (I * L / (sig * A))) and zz(I**2 * (L / (sig * A)) - (I * L / (sig * A)) ** 2 / (L / (sig * A))))
J11 = 3.0 / 2.0e-6
check("1.1：J = 1.5e6 A/m²、v = 1.1e-4 m/s、1 m に 9.1e3 s", close(J11 / 1e6, 1.5, 1e-9) and close(J11 / (8.5e28 * 1.6e-19) / 1e-4, 1.10, 0.01) and close(1 / (J11 / (8.5e28 * 1.6e-19)) / 1e3, 9.07, 0.02))
check("1.2：J1 = 2.0e6、E1 = 3.3e-2、J2 = 5.0e5、E2 = 8.3e-3", close(2.0 / 1.0e-6 / 6.0e7, 0.0333, 0.0001) and close(2.0 / 4.0e-6 / 6.0e7, 0.00833, 0.00001))
s_ = sp.symbols("s", positive=True)
V13 = sp.integrate(I / (2 * pi * sig * s_ * ell), (s_, a, b))
check("1.3：J = I/(2πsℓ)、R = ln(b/a)/(2πσℓ)", zz(sp.simplify(V13 / I - sp.log(b / a) / (2 * pi * sig * ell))))

# ── 第2節 ─────────────────────────────────────────
print("第2節")
vx, vy = sp.Function("v_x"), sp.Function("v_y")
t, w, v0 = sp.symbols("t omega v_0", positive=True)
Bv = sp.Matrix([0, 0, B]); vv = sp.Matrix([sp.Symbol("v_x"), sp.Symbol("v_y"), 0])
check("ステップ3：v × B = (v_y B, −v_x B, 0)", sp.simplify(vv.cross(Bv) - sp.Matrix([sp.Symbol("v_y") * B, -sp.Symbol("v_x") * B, 0])) == sp.zeros(3, 1))
VX, VY = v0 * sp.cos(w * t), -v0 * sp.sin(w * t)
check("ステップ4：v_x = v0 cos ωt、v_y = −v0 sin ωt が v'_x = ωv_y、v'_y = −ωv_x を満たす", zz(sp.diff(VX, t) - w * VY) and zz(sp.diff(VY, t) + w * VX))
X, Y = sp.integrate(VX, (t, 0, t)), sp.integrate(VY, (t, 0, t))
check("ステップ4：x = (v0/ω)sin ωt、y = (v0/ω)(cos ωt − 1)、円 x² + (y + v0/ω)² = (v0/ω)²", zz(X - v0 / w * sp.sin(w * t)) and zz(Y - v0 / w * (sp.cos(w * t) - 1)) and zz(sp.simplify(X**2 + (Y + v0 / w) ** 2 - (v0 / w) ** 2)))
check("ステップ4：時計回り（x の速度が正のとき y が下がる：θ が減る）", zz(sp.diff(sp.atan2(Y + v0 / w, X), t).subs(t, 0.3).subs({w: 1, v0: 1}) + 1))
check("式を読む：m v²/r = q v B（r = mv/(qB)）", zz(m_ * v_**2 / (m_ * v_ / (q * B)) - q * v_ * B))
check("例題：電子 r = 0.11 m、ω = 8.8e6 rad/s", close(9.1e-31 * 1.0e6 / (1.6e-19 * 5.0e-5), 0.114, 0.001) and close(1.6e-19 * 5.0e-5 / 9.1e-31 / 1e6, 8.79, 0.01))
vp = math.sqrt(2 * 1.6e-13 / 1.67e-27)
check("2.1：v = 1.4e7 m/s、r = 0.14 m、T = 6.6e-8 s", close(vp / 1e7, 1.384, 0.002) and close(1.67e-27 * vp / 1.6e-19, 0.1445, 0.001) and close(2 * math.pi * 1.67e-27 / 1.6e-19 / 1e-8, 6.56, 0.01))
r12 = 1 / 0.50 * math.sqrt(2 * 12 * 1.66e-27 * 1.0e3 / 1.6e-19)
check("2.2：r = (1/B)√(2mV/e)、r12 = 3.2 cm、r14 = 3.4 cm", close(r12, 0.0316, 0.0002) and close(r12 * math.sqrt(14 / 12), 0.0341, 0.0002) and zz(m_ * sp.sqrt(2 * q * sp.Symbol("V", positive=True) / m_) / (q * B) - 1 / B * sp.sqrt(2 * m_ * sp.Symbol("V", positive=True) / q)))
check("2.3：r = √3 m v/(2eB)、1周で π m v/(eB)", zz(m_ * sp.sqrt(3) / 2 * v_ / (q * B) - sp.sqrt(3) * m_ * v_ / (2 * q * B)) and zz(v_ / 2 * 2 * pi * m_ / (q * B) - pi * m_ * v_ / (q * B)))

# ── 第3節 ─────────────────────────────────────────
print("第3節")
ex, ey, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
check("図3.1(a)：右（x）× 上（y）= 手前（z）なので力は ⊙", ex.cross(ey) == ez)
th, a_, b_ = sp.symbols("theta a b", positive=True)
nh = sp.Matrix([0, sp.sin(th), sp.cos(th)]); wh = sp.Matrix([0, sp.cos(th), -sp.sin(th)])
check("ステップ4：(e_x, ŵ, n̂) は右手系（e_x × ŵ = n̂）", sp.simplify(ex.cross(wh) - nh) == sp.zeros(3, 1))
Bz = B * ez; sv = sp.Symbol("s", real=True)
# 4辺（n̂ のまわりに反時計回り：e_x → ŵ → −e_x → −ŵ）
sides = [(-a_ / 2 * ex - b_ / 2 * wh, ex, a_), (a_ / 2 * ex - b_ / 2 * wh, wh, b_), (a_ / 2 * ex + b_ / 2 * wh, -ex, a_), (-a_ / 2 * ex + b_ / 2 * wh, -wh, b_)]
Ftot = sp.zeros(3, 1); Ntot = sp.zeros(3, 1); Nb = sp.zeros(3, 1)
for start, d, L in sides:
    r = start + sv * d
    dF = I * d.cross(Bz)
    Ftot += (dF * L)
    Nside = (r.cross(dF)).applyfunc(lambda e: sp.integrate(e, (sv, 0, L)))
    Ntot += Nside
    if L == b_:
        Nb += Nside
check("ステップ3：一様な磁場で閉じた導線の力の合計は 0", sp.simplify(Ftot) == sp.zeros(3, 1))
check("ステップ4：トルク = I a b B sin θ e_x、長さ b の辺のトルクは 0", sp.simplify(Ntot - I * a_ * b_ * B * sp.sin(th) * ex) == sp.zeros(3, 1) and sp.simplify(Nb) == sp.zeros(3, 1))
check("ステップ5：トルク = (I A n̂) × B", sp.simplify(Ntot - (I * a_ * b_ * nh).cross(Bz)) == sp.zeros(3, 1))
check("ステップ4：長さ a の辺の力は ∓IaB e_y（+ŵ 側の辺で +e_y）", sp.simplify((I * (-ex)).cross(Bz) * a_ - I * a_ * B * ey) == sp.zeros(3, 1))
check("ステップ4：作用線の距離 b sin θ（b ŵ の e_y に垂直な成分 = z 成分の大きさ）", zz((b_ * wh)[2] ** 2 - (b_ * sp.sin(th)) ** 2) and zz((b_ * wh).dot(ey) ** 2 + (b_ * wh)[2] ** 2 - b_**2))
# 図3.1(b)：画面の右 = y、上 = z、手前 = x。+ŵ 側（右下）の力は右、トルク +e_x は手前向き = 反時計回り、n̂ は B へ近づく
check("図3.1(b)：トルク +e_x で n̂ の B からの角が減る（dθ/dt ∝ −sin θ）", zz(sp.simplify(ex.cross(nh).dot(sp.diff(nh, th)) + 1)))
# ホール効果
qv = sp.Symbol("v", positive=True); w_, t_ = sp.symbols("w t", positive=True)
check("例題：粒子の符号によらず −y の側へ（q v = |q|v e_x の向き）", (ex.cross(ez) == -ey) and (sp.Integer(-1) * (-ex)).cross(ez) == -ey)
check("例題：V_H = vBw = IB/(nqt)（I = nqvwt）", zz((qv * B * w_).subs(qv, I / (n_ * q * w_ * t_)) - I * B / (n_ * q * t_)))
check("例題：銅で V_H = 7.4e-7 V", close(1.0 * 1.0 / (8.5e28 * 1.6e-19 * 1.0e-4) / 1e-7, 7.35, 0.01))
ph, R_ = sp.symbols("phi R", positive=True)
dl = sp.Matrix([-R_ * sp.sin(ph), R_ * sp.cos(ph), 0])
check("3.1：dl × B = RB(cos φ, sin φ, 0)dφ、F = 2IRB e_y", sp.simplify(dl.cross(Bz) - R_ * B * sp.Matrix([sp.cos(ph), sp.sin(ph), 0])) == sp.zeros(3, 1) and sp.simplify((I * dl.cross(Bz)).applyfunc(lambda e: sp.integrate(e, (ph, 0, pi))) - 2 * I * R_ * B * ey) == sp.zeros(3, 1))
check("3.1(2)：まっすぐな導線 I(−2R e_x) × B e_z = 2IRB e_y", sp.simplify((I * (-2 * R_) * ex).cross(Bz) - 2 * I * R_ * B * ey) == sp.zeros(3, 1))
check("3.2：最大 1.5e-3 N·m、半分は 30° と 150°", close(50 * 0.10 * 6.0e-4 * 0.50, 1.5e-3, 1e-6) and close(math.sin(math.radians(30)), 0.5, 1e-12) and close(math.sin(math.radians(150)), 0.5, 1e-12))
check("3.3：n = 6.3e21 /m³（銅の約 1e-7 倍）", close(1.0e-2 * 0.20 / (1.6e-19 * 5.0e-4 * 4.0e-3) / 1e21, 6.25, 0.01) and close(6.25e21 / 8.5e28, 7.4e-8, 0.1e-8))

# ── 第4節 ─────────────────────────────────────────
print("第4節")
s_, zq, z1, z2, al = sp.symbols("s z' z_1 z_2 alpha", real=True)
sp_ = sp.Symbol("s", positive=True)
check("ステップ2：(0,0,dz') × (s,0,−z') = (0, s dz', 0)", sp.Matrix([0, 0, 1]).cross(sp.Matrix([sp_, 0, -zq])) == sp.Matrix([0, sp_, 0]))
check("ステップ3：z' = s tan α で dz'/(s²+z'²)^(3/2) = cos α dα / s²", zz(sp.simplify(sp.diff(sp_ * sp.tan(al), al) / (sp_**2 + (sp_ * sp.tan(al)) ** 2) ** sp.Rational(3, 2) - sp.cos(al) / sp_**2).subs(al, 0.37)))
F = lambda z, sv: z / (sv**2 * math.sqrt(sv**2 + z**2))
import scipy.integrate as si
val = si.quad(lambda z: 1 / (1.3**2 + z**2) ** 1.5, -0.7, 2.1)[0]
check("ステップ3：∫ = (1/s²)(z2/√(s²+z2²) − z1/√(s²+z1²))、sin(atan(z/s)) = z/√(s²+z²)", close(val, F(2.1, 1.3) - F(-0.7, 1.3), 1e-9) and close(math.sin(math.atan(2.1 / 1.3)), 2.1 / math.sqrt(1.3**2 + 2.1**2), 1e-12))
check("ステップ4：sin α2 − sin α1 → 2、B = μ0 I/(2πs)", zz(sp.limit(z2 / sp.sqrt(sp_**2 + z2**2), z2, sp.oo) - sp.limit(z1 / sp.sqrt(sp_**2 + z1**2), z1, -sp.oo) - 2))
check("ステップ4：1.0 A、1.0 cm で 2.0e-5 T", close(1e-7 * 2 * 1.0 / 0.010, 2.0e-5, 1e-9))
check("定理の後：μ0/(4π) = 1.000e-7", close(1.25663706212e-6 / (4 * math.pi), 1.0e-7, 1e-12))
check("図4.1(a)：右 = x、上 = z なら y は紙面の裏向き（⊗）", sp.Matrix([0, 1, 0]).cross(sp.Matrix([1, 0, 0])) == sp.Matrix([0, 0, -1]))
check("例題：e_z × e_y = −e_x（引き合う）、1 m・1 A で 2e-7 N", ez.cross(ey) == -ex and close(1.25663706212e-6 * 1 * 1 / (2 * math.pi * 1), 2.0e-7, 1e-12))
a4 = sp.Symbol("a", positive=True)
Bside = mu0 * I / (4 * pi * a4 / 2) * 2 * sp.sin(pi / 4)
check("4.1：1辺 √2 μ0 I/(2πa)、合計 2√2 μ0 I/(πa)、下の辺は +z", zz(Bside - sp.sqrt(2) * mu0 * I / (2 * pi * a4)) and zz(4 * Bside - 2 * sp.sqrt(2) * mu0 * I / (pi * a4)) and sp.Matrix([1, 0, 0]).cross(sp.Matrix([-zq, a4 / 2, 0])) == sp.Matrix([0, 0, a4 / 2]))
check("4.1(2)：1.1e-5 T", close(2 * math.sqrt(2) * 4 * math.pi * 1e-7 * 1.0 / (math.pi * 0.10), 1.131e-5, 0.002e-5))
# 4.1 を数値のビオ-サバールで確かめる
def bs_segment(P, A, Bp, n=4000):
    import numpy as np
    t = (np.arange(n) + 0.5) / n
    pts = A[None, :] + t[:, None] * (Bp - A)[None, :]
    dl = (Bp - A) / n
    R = P[None, :] - pts
    return 1e-7 * np.sum(np.cross(dl[None, :], R) / np.linalg.norm(R, axis=1)[:, None] ** 3, axis=0)
import numpy as np
cs = [np.array(v, float) for v in ((-0.05, -0.05, 0), (0.05, -0.05, 0), (0.05, 0.05, 0), (-0.05, 0.05, 0))]
Bsq = sum(bs_segment(np.zeros(3), cs[i], cs[(i + 1) % 4]) for i in range(4))
check("4.1：数値積分でも中心の B = 1.13e-5 T（+z）", close(Bsq[2], 1.131e-5, 0.003e-5) and abs(Bsq[0]) < 1e-12)
check("4.2(1)：半無限 μ0 I/(4πs)", zz(mu0 * I / (4 * pi * sp_) * (1 - 0) - mu0 * I / (4 * pi * sp_)))
check("4.2(2)：x 部分の向き (1,0,0)×(−x',−a,0) = (0,0,−a)、y 部分は平行", sp.Matrix([1, 0, 0]).cross(sp.Matrix([-zq, -a4, 0])) == sp.Matrix([0, 0, -a4]) and sp.Matrix([0, 1, 0]).cross(sp.Matrix([0, -a4 - zq, 0])) == sp.zeros(3, 1))
Bl = bs_segment(np.array([0, -0.1, 0.0]), np.array([-2000.0, 0, 0]), np.zeros(3), n=400000) + bs_segment(np.array([0, -0.1, 0.0]), np.zeros(3), np.array([0, 2000.0, 0]), n=4000)
check("4.2(2)：数値積分でも μ0 I/(4πa)（a = 0.1、I = 1）で −z", close(-Bl[2], 1e-7 / 0.1, 0.002e-6))
check("4.3：4.0e-5 T、(0,1,0)×(0,−y',−s) = (−s,0,0) で西、53°", close(2e-7 * 10 / 0.050, 4.0e-5, 1e-9) and sp.Matrix([0, 1, 0]).cross(sp.Matrix([0, -zq, -sp_])) == sp.Matrix([-sp_, 0, 0]) and close(math.degrees(math.atan(4 / 3)), 53.13, 0.01))

# ── 第5節 ─────────────────────────────────────────
print("第5節")
php, zr = sp.symbols("phi' z", real=True)
Rr = sp.Symbol("R", positive=True)
cr = sp.Matrix([-sp.sin(php), sp.cos(php), 0]).cross(sp.Matrix([-Rr * sp.cos(php), -Rr * sp.sin(php), zr]))
check("ステップ1：(−sin φ', cos φ', 0) × (−R cos φ', −R sin φ', z) = (z cos φ', z sin φ', R)", sp.simplify(cr - sp.Matrix([zr * sp.cos(php), zr * sp.sin(php), Rr])) == sp.zeros(3, 1))
Bvec = (mu0 * I / (4 * pi) * Rr * cr / (Rr**2 + zr**2) ** sp.Rational(3, 2)).applyfunc(lambda e: sp.integrate(sp.simplify(e), (php, 0, 2 * pi)))
Bring = mu0 * I * Rr**2 / (2 * (Rr**2 + zr**2) ** sp.Rational(3, 2))
check("ステップ2・定理：B = μ0 I R²/(2(R²+z²)^(3/2)) e_z（x, y 成分は 0）", sp.simplify(Bvec - sp.Matrix([0, 0, Bring])) == sp.zeros(3, 1))
check("式を読む：(z, 0, R)·(−R, 0, z) = 0", zz(sp.Matrix([zr, 0, Rr]).dot(sp.Matrix([-Rr, 0, zr]))))
check("ステップ3：中心 μ0 I/(2R)、10 cm・1.0 A で 6.3e-6 T", zz(Bring.subs(zr, 0) - mu0 * I / (2 * Rr)) and close(4 * math.pi * 1e-7 * 1.0 / 0.20, 6.28e-6, 0.01e-6))
zp_ = sp.Symbol("z", positive=True)
check("ステップ3：遠くで μ0 I R²/(2z³) = (μ0/4π)·2m/z³（m = IπR²）", zz(sp.limit(Bring.subs(zr, zp_) * zp_**3, zp_, sp.oo) - mu0 * I * Rr**2 / 2) and zz(mu0 * I * Rr**2 / (2 * zp_**3) - mu0 / (4 * pi) * 2 * (I * pi * Rr**2) / zp_**3))
# 定理を、数値のビオ-サバール（円を細かい線分に分ける）でも確かめる
def bs_loop(P, Rv=1.0, z0=0.0, n=2000):
    ph = (np.arange(n) + 0.5) * 2 * np.pi / n
    pts = np.stack([Rv * np.cos(ph), Rv * np.sin(ph), np.full(n, z0)], axis=1)
    dl = np.stack([-np.sin(ph), np.cos(ph), np.zeros(n)], axis=1) * Rv * 2 * np.pi / n
    Rv_ = P[None, :] - pts
    return 1e-7 * np.sum(np.cross(dl, Rv_) / np.linalg.norm(Rv_, axis=1)[:, None] ** 3, axis=0)
Bn = bs_loop(np.array([0, 0, 0.7]))
check("定理：数値積分でも軸の上 z = 0.7R の値と一致", close(Bn[2], 4 * math.pi * 1e-7 / (2 * (1 + 0.49) ** 1.5), 1e-10) and abs(Bn[0]) < 1e-12)
# 図のデータ：楕円積分の A_φ から求めた磁場が、数値のビオ-サバールと一致すること（軸から離れた点）
from scipy.special import ellipk, ellipe
def psi_l(sv, zv, a=1.0, z0=0.0):
    m = 4 * a * sv / ((a + sv) ** 2 + (zv - z0) ** 2)
    k = math.sqrt(m)
    return sv * (1 / k * math.sqrt(a / sv) * ((1 - m / 2) * ellipk(m) - ellipe(m)))
sv0, zv0, hh = 0.6, 0.4, 1e-5
Bs_psi = -(psi_l(sv0, zv0 + hh) - psi_l(sv0, zv0 - hh)) / (2 * hh) / sv0 * 4e-7  # μ0 I/π = 4e-7（I = 1）
Bz_psi = (psi_l(sv0 + hh, zv0) - psi_l(sv0 - hh, zv0)) / (2 * hh) / sv0 * 4e-7
Bn2 = bs_loop(np.array([sv0, 0, zv0]))
check("図5.1(b)：磁束関数 ψ = s A_φ から求めた B が、数値のビオ-サバールと一致（軸から離れた点）", close(Bs_psi, Bn2[0], 1e-9 * abs(Bn2[0]) + 1e-12) and close(Bz_psi, Bn2[2], 1e-9 * abs(Bn2[2]) + 1e-12))
import json as _json
fld = _json.loads((pathlib.Path(__file__).resolve().parents[1] / "fieldlines.json").read_text())
check("図5.1(b)：内側の矢印は上向き、外側は下向き（電流は右で ⊗：+y = 紙面の裏向き、z 軸の正の側から見て反時計回り）", all((dy > 0) == (abs(x) < 1) for x, y, dx, dy in fld["loop"]["arrows"]) and bs_loop(np.array([0.0, 0, 0]))[2] > 0)
check("図5.2(b)：内側の矢印は上向き", all(dy > 0 for x, y, dx, dy in fld["solenoid"]["arrows"] if abs(x) < 0.5))
u_ = sp.Symbol("u", real=True); z1s, z2s = sp.symbols("z_1 z_2", real=True)
Fu = u_ / (Rr**2 * sp.sqrt(Rr**2 + u_**2))
check("ステップ5：∫du/(R²+u²)^(3/2) の原始関数 u/(R²√(R²+u²))", zz(sp.simplify(sp.diff(Fu, u_) - 1 / (Rr**2 + u_**2) ** sp.Rational(3, 2))))
nI = sp.Symbol("nI", positive=True)
Bsol = mu0 * nI / 2 * ((z2s - zr) / sp.sqrt(Rr**2 + (z2s - zr) ** 2) - (z1s - zr) / sp.sqrt(Rr**2 + (z1s - zr) ** 2))
check("ステップ5：μ0 n I R²/2 × [原始関数] = 式", zz(sp.simplify(mu0 * nI * Rr**2 / 2 * (Fu.subs(u_, z2s - zr) - Fu.subs(u_, z1s - zr)) - Bsol)))
check("ステップ6：両端が遠いと μ0 n I、端では μ0 n I/2", zz(sp.limit(sp.limit(Bsol, z2s, sp.oo), z1s, -sp.oo) - mu0 * nI) and zz(sp.limit(Bsol.subs(z2s, zr), z1s, -sp.oo) - mu0 * nI / 2))
# ソレノイドの式を、円電流の数値の和でも確かめる（R = 0.02、z1 = −0.1、z2 = 0.1、中央）
zk_ = -0.1 + (np.arange(4000) + 0.5) * 0.2 / 4000
Bsum = sum(1.25663706e-6 * (1000 * 0.5 * 0.2 / 4000) * 0.02**2 / (2 * (0.02**2 + zk**2) ** 1.5) for zk in zk_)
check("5.3(2)：円電流の数値の和でも 6.2e-4 T", close(Bsum, 6.16e-4, 0.01e-4))
check("例題：5.0e-3 T、MRI で nI = 1.2e6 A/m", close(4 * math.pi * 1e-7 * 2000 * 2.0, 5.03e-3, 0.01e-3) and close(1.5 / (4 * math.pi * 1e-7), 1.19e6, 0.01e6))
fu = (Rr**2 + u_**2) ** sp.Rational(-3, 2)
check("5.1：f'' = 3(4u² − R²)(R²+u²)^(−7/2)、d = R、B(0) = (4/5)^(3/2) μ0 I/R", zz(sp.simplify(sp.diff(fu, u_, 2) - 3 * (4 * u_**2 - Rr**2) * (Rr**2 + u_**2) ** sp.Rational(-7, 2))) and sp.solve(sp.Eq(4 * (sp.Symbol("d", positive=True) / 2) ** 2, Rr**2), sp.Symbol("d", positive=True)) == [Rr] and zz(sp.simplify(mu0 * I * Rr**2 * fu.subs(u_, Rr / 2) - (sp.Rational(4, 5)) ** sp.Rational(3, 2) * mu0 * I / Rr)) and close(0.8**1.5, 0.7155, 1e-4))
Bh = lambda zv, dv: mu0 * I * Rr**2 / 2 * (fu.subs(u_, zv - dv / 2) + fu.subs(u_, zv + dv / 2))
check("5.1：d = R で B(z) の z の1〜3次の係数が 0", all(zz(sp.simplify(sp.diff(Bh(zr, Rr), zr, kk).subs(zr, 0))) for kk in (1, 2, 3)))
check("5.2：円弧 μ0 I θ0/(4πa)、θ0 = 2π で μ0 I/(2a)", zz((mu0 * I * 2 * pi / (4 * pi * Rr)) - mu0 * I / (2 * Rr)))
phs = (np.arange(2000) + 0.5) * 1.0 / 2000  # 中心角 1 rad の円弧（半径 0.1）を数値で
pts = np.stack([0.1 * np.cos(phs), 0.1 * np.sin(phs), np.zeros(2000)], axis=1)
dls = np.stack([-np.sin(phs), np.cos(phs), np.zeros(2000)], axis=1) * 0.1 / 2000
Barc = 1e-7 * np.sum(np.cross(dls, -pts) / np.linalg.norm(pts, axis=1)[:, None] ** 3, axis=0)
check("5.2：数値でも円弧の中心の磁場 = 1e-7 × θ0/a", close(Barc[2], 1e-7 * 1.0 / 0.1, 1e-12))
check("5.3：6.3e-4、6.2e-4、3.1e-4 T", close(4 * math.pi * 1e-7 * 1000 * 0.5, 6.28e-4, 0.01e-4) and close(0.10 / math.sqrt(0.02**2 + 0.10**2), 0.9806, 1e-4) and close(4 * math.pi * 1e-7 * 1000 * 0.5 / 2 * 0.20 / math.sqrt(0.02**2 + 0.20**2), 3.126e-4, 0.002e-4))

# ── 第6節 ─────────────────────────────────────────
print("第6節")
xp, yp, zp2 = sp.symbols("x' y' z'", real=True)
Rv6 = sp.Matrix([x - xp, y - yp, z - zp2]); Rn6 = sp.sqrt(Rv6.dot(Rv6))
G6 = Rv6 / Rn6**3
grad = lambda f: sp.Matrix([sp.diff(f, v) for v in (x, y, z)])
div = lambda F: sum(sp.diff(F[i], v) for i, v in enumerate((x, y, z)))
rot = lambda F: sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])
check("ステップ1：G = −∇(1/|r − r'|)", sp.simplify(G6 + grad(1 / Rn6)) == sp.zeros(3, 1))
Jx, Jy, Jz = sp.symbols("J_x J_y J_z", real=True)
Jc = sp.Matrix([Jx, Jy, Jz])
check("ステップ2：div(J × G) = 0（J は r によらない）、rot G = 0", zz(sp.simplify(div(Jc.cross(G6)))) and sp.simplify(rot(G6)) == sp.zeros(3, 1))
check("ステップ3：(G × n)_x = (e_x × G)·n、(J × G)·n = J·(G × n)", (lambda n_: zz(sp.expand(G6.cross(n_)[0] - ex.cross(G6).dot(n_))) and zz(sp.expand(Jc.cross(G6).dot(n_) - Jc.dot(G6.cross(n_)))))(sp.Matrix(sp.symbols("n_x n_y n_z"))))
# ステップ3：e_x × G の流束は、r' を囲む面でも 0（数値で、r' を中心からずらした球面）
def flux_exG(center, rp, Rs=1.0, n=400):
    th_ = (np.arange(n) + 0.5) * np.pi / n
    ph_ = (np.arange(2 * n) + 0.5) * np.pi / n
    TH, PH = np.meshgrid(th_, ph_, indexing="ij")
    nv = np.stack([np.sin(TH) * np.cos(PH), np.sin(TH) * np.sin(PH), np.cos(TH)], axis=-1)
    P = center + Rs * nv
    Rv = P - rp
    Gv = Rv / np.linalg.norm(Rv, axis=-1)[..., None] ** 3
    F = np.cross(np.array([1.0, 0, 0]), Gv)
    return np.sum(np.sum(F * nv, axis=-1) * Rs**2 * np.sin(TH)) * (np.pi / n) ** 2
def flux_G(center, rp, Rs=1.0, n=400):
    th_ = (np.arange(n) + 0.5) * np.pi / n
    ph_ = (np.arange(2 * n) + 0.5) * np.pi / n
    TH, PH = np.meshgrid(th_, ph_, indexing="ij")
    nv = np.stack([np.sin(TH) * np.cos(PH), np.sin(TH) * np.sin(PH), np.cos(TH)], axis=-1)
    Rv = center + Rs * nv - rp
    Gv = Rv / np.linalg.norm(Rv, axis=-1)[..., None] ** 3
    return np.sum(np.sum(Gv * nv, axis=-1) * Rs**2 * np.sin(TH)) * (np.pi / n) ** 2
check("ステップ3：e_x × G の流束は、r' が中でも外でも 0（比べると G の流束は、中なら 4π）", abs(flux_exG(np.zeros(3), np.array([0.3, -0.2, 0.25]))) < 1e-4 and abs(flux_exG(np.zeros(3), np.array([1.7, 0.4, 0.2]))) < 1e-4 and close(flux_G(np.zeros(3), np.array([0.3, -0.2, 0.25])) / (4 * math.pi), 1.0, 1e-4))
# 磁場の流束が 0：円電流の磁場（楕円積分の式。まず数値のビオ-サバールと一致を確かめる）の、円電流と交わる球面の流束
def Bloop_e(sv, zv, a=1.0):
    D = np.sqrt((a + sv) ** 2 + zv**2); m = 4 * a * sv / D**2
    K, E = ellipk(m), ellipe(m); q = (a - sv) ** 2 + zv**2
    return 2e-7 / sv * zv / D * (-K + (a**2 + sv**2 + zv**2) / q * E), 2e-7 / D * (K + (a**2 - sv**2 - zv**2) / q * E)
_b = bs_loop(np.array([0.6, 0, 0.4]))
check("定理（準備）：円電流の磁場の楕円積分の式が、数値のビオ-サバールと一致", close(float(Bloop_e(0.6, 0.4)[0]), _b[0], 1e-10 * 1e-7) and close(float(Bloop_e(0.6, 0.4)[1]), _b[2], 1e-10 * 1e-7))
def flux_B_loop(center, Rs, n=400):
    th_ = (np.arange(n) + 0.5) * np.pi / n
    ph_ = (np.arange(2 * n) + 0.5) * np.pi / n
    TH, PH = np.meshgrid(th_, ph_, indexing="ij")
    nv = np.stack([np.sin(TH) * np.cos(PH), np.sin(TH) * np.sin(PH), np.cos(TH)], axis=-1)
    P = center + Rs * nv
    sv = np.hypot(P[..., 0], P[..., 1]); zv = P[..., 2]
    Bs_, Bz_ = Bloop_e(sv, zv)
    Bn = Bs_ * (P[..., 0] * nv[..., 0] + P[..., 1] * nv[..., 1]) / sv + Bz_ * nv[..., 2]
    w = Rs**2 * np.sin(TH) * (np.pi / n) ** 2
    return np.sum(Bn * w), np.sum(np.abs(Bn) * w)
net6, abs6 = flux_B_loop(np.array([0.9, 0.1, 0.2]), 0.5)
check("定理：円電流と交わる（電流が中を通る）球面の磁場の流束は 0（数値、出入りする流束の 1% 未満）", abs(net6) < 0.01 * abs6)
Bz_ax = mu0 * I * Rr**2 / (2 * (Rr**2 + zr**2) ** sp.Rational(3, 2))
Bs_ex = -sp.Symbol("s") / 2 * sp.diff(Bz_ax, zr)
check("例題：B_s = 3μ0 I R² s z/(4(R²+z²)^(5/2))", zz(sp.simplify(Bs_ex - 3 * mu0 * I * Rr**2 * sp.Symbol("s") * zr / (4 * (Rr**2 + zr**2) ** sp.Rational(5, 2)))))
# 例題を数値で：軸から s = 0.05 の点の B_s（ビオ-サバール）と比べる
Bn6 = bs_loop(np.array([0.05, 0.0, 0.6]))
check("例題：数値のビオ-サバールの B_s と一致（s = 0.05R、z = 0.6R）", close(Bn6[0], 3 * 4 * math.pi * 1e-7 * 0.05 * 0.6 / (4 * (1 + 0.36) ** 2.5), 0.005 * abs(Bn6[0])))
cc = sp.Symbol("c")
check("6.1：(a)(b)(d) は発散 0、(c) は 3c", zz(div(cc * sp.Matrix([x, y, -2 * z]))) and zz(div(cc * sp.Matrix([y, -x, 0]))) and zz(div(cc * sp.Matrix([x, y, z])) - 3 * cc) and zz(div(cc * sp.Matrix([y * z, z * x, x * y]))))
a6, h6 = sp.symbols("a h", positive=True)
check("6.2：側面 2πca²h、上 −2πca²h、下 0、合計 0", zz(cc * a6 * 2 * pi * a6 * h6 - 2 * pi * cc * a6**2 * h6) and zz(-2 * cc * h6 * pi * a6**2 + 2 * pi * cc * a6**2 * h6))
Bz63 = mu0 * nI / 2 * (1 - zr / sp.sqrt(Rr**2 + zr**2))
check("6.3：軸の上の式は第5節の z1 → −∞、z2 = 0", zz(sp.simplify(sp.limit(Bsol.subs(z2s, 0), z1s, -sp.oo) - Bz63)))
Bs63 = -sp.Symbol("s") / 2 * sp.diff(Bz63, zr)
check("6.3：B_s = μ0 n I s R²/(4(R²+z²)^(3/2))、端で μ0 n I s/(4R)", zz(sp.simplify(Bs63 - mu0 * nI * sp.Symbol("s") * Rr**2 / (4 * (Rr**2 + zr**2) ** sp.Rational(3, 2)))) and zz(sp.simplify(Bs63.subs(zr, 0) - mu0 * nI * sp.Symbol("s") / (4 * Rr))))

# ── 第7節 ─────────────────────────────────────────
print("第7節")
Fx, Fy, Fz = [sp.Function(nm)(x, y, z) for nm in ("F_x", "F_y", "F_z")]
Fv = sp.Matrix([Fx, Fy, Fz]); Kx, Ky, Kz = sp.symbols("K_x K_y K_z", real=True); Kv = sp.Matrix([Kx, Ky, Kz])
KdotgradF = sp.Matrix([Kx * sp.diff(Fv[i], x) + Ky * sp.diff(Fv[i], y) + Kz * sp.diff(Fv[i], z) for i in range(3)])
check("ステップ2：rot(F × G) = (G·∇)F − G div F（G は r によらない）", sp.simplify(rot(Fv.cross(Kv)) - (KdotgradF - Kv * div(Fv))) == sp.zeros(3, 1))
# ステップ3：∫(G·∇_u) f dV_u = −4π f(0)（f はなめらかで遠くで 0）。直交座標の格子で数値積分して確かめる
hq = 0.05; gq = (np.arange(160) - 79.5) * hq  # 原点をはさんで対称な格子（原点の近くの点が ±h/2 にそろう）
UX, UY, UZ = np.meshgrid(gq, gq, gq, indexing="ij")
cq = np.array([0.4, -0.3, 0.2])
fq = np.exp(-((UX - cq[0]) ** 2 + (UY - cq[1]) ** 2 + (UZ - cq[2]) ** 2))
dfx, dfy, dfz = -2 * (UX - cq[0]) * fq, -2 * (UY - cq[1]) * fq, -2 * (UZ - cq[2]) * fq
U3 = (UX**2 + UY**2 + UZ**2) ** 1.5
val7 = np.sum((UX * dfx + UY * dfy + UZ * dfz) / U3) * hq**3
check("ステップ3：∫(G·∇_u)f dV = −4π f(0)（数値、1% 以内）", close(val7, -4 * math.pi * math.exp(-np.sum(cq**2)), 0.01 * 4 * math.pi * math.exp(-np.sum(cq**2))))
del UX, UY, UZ, fq, dfx, dfy, dfz, U3
# アンペールの法則（積分の形）を、円電流の磁場（楕円積分の式）で：導線を囲む長方形と囲まない長方形
def circ_rect(s0, s1, z0, z1, n=4000):
    t = (np.arange(n) + 0.5) / n
    tot = 0.0
    # 上の辺（z = z1、s が s0 → s1）、右の辺（s = s1、z が z1 → z0）、下の辺（z = z0、s1 → s0）、左の辺（s = s0、z0 → z1）
    for (sa, za, sb, zb) in ((s0, z1, s1, z1), (s1, z1, s1, z0), (s1, z0, s0, z0), (s0, z0, s0, z1)):
        sv = sa + (sb - sa) * t; zv = za + (zb - za) * t
        Bs_, Bz_ = Bloop_e(sv, zv)
        tot += np.sum(Bs_ * (sb - sa) / n + Bz_ * (zb - za) / n)
    return tot
mu0v = 4e-7 * math.pi
check("定理：円電流の導線（φ = 0 で +y 向き）を囲む長方形の循環 = μ0 I、囲まないと 0（数値）", close(circ_rect(0.6, 1.4, -0.5, 0.5), mu0v, 1e-6 * mu0v) and abs(circ_rect(1.2, 1.8, 0.1, 0.6)) < 1e-6 * mu0v)
check("ステップ5：μ0 I/(2πs) e_φ = (μ0 I/2π)(−y, x, 0)/(x²+y²)、外で rot = 0", (lambda Bw: sp.simplify(rot(Bw)) == sp.zeros(3, 1))(mu0 * I / (2 * pi) * sp.Matrix([-y, x, 0]) / (x**2 + y**2)))
aa = sp.Symbol("a", positive=True)
check("7.1(1)：1辺の積分 = μ0 I/4、4辺で μ0 I", zz(sp.integrate(mu0 * I / (2 * pi) * aa / (aa**2 + y**2), (y, -aa, aa)) - mu0 * I / 4))
th7 = np.linspace(0, 2 * np.pi, 20001)[:-1] + np.pi / 20000
px, py = 2 * 1.0 + np.cos(th7), np.sin(th7); dpx, dpy = -np.sin(th7), np.cos(th7)
circ2 = np.sum(2e-7 * (-py * dpx + px * dpy) / (px**2 + py**2)) * (2 * np.pi / 20000)
check("7.1(2)：囲まない円の循環 0（数値）、角は ±π/6 の範囲", abs(circ2) < 1e-12 and close(math.asin(1 / 2), math.pi / 6, 1e-12))
Jv = sp.Symbol("J", positive=True)
B72 = mu0 * Jv / 2 * sp.Matrix([-y, x, 0])
check("7.2：rot B = μ0 J e_z、半径 s の円の循環 μ0 J π s²", sp.simplify(rot(B72) - sp.Matrix([0, 0, mu0 * Jv])) == sp.zeros(3, 1) and zz(mu0 * Jv * sp.Symbol("s") / 2 * 2 * pi * sp.Symbol("s") - mu0 * Jv * pi * sp.Symbol("s") ** 2))

# ── 第8節 ─────────────────────────────────────────
print("第8節")
A1, A2, A3, C1, C2, C3 = sp.symbols("A_1 A_2 A_3 C_1 C_2 C_3", real=True)
orig = sp.Matrix([A1, A2, A3]).cross(sp.Matrix([C1, C2, C3])); mirr = sp.Matrix([A1, -A2, A3]).cross(sp.Matrix([C1, -C2, C3]))
check("ステップ2：鏡に映した部分の外積は x, z の符号が逆、y は同じ", sp.simplify(mirr - sp.Matrix([-orig[0], orig[1], -orig[2]])) == sp.zeros(3, 1))
check("式を読む（比べる）：電場（r − r' そのもの）は鏡の面に垂直な成分（y）が打ち消す", sp.Matrix([C1, C2, C3]) + sp.Matrix([C1, -C2, C3]) == sp.Matrix([2 * C1, 0, 2 * C3]))
sv8, a8 = sp.symbols("s a", positive=True)
Bin = mu0 * I * sv8 / (2 * pi * a8**2); Bout = mu0 * I / (2 * pi * sv8)
check("ステップ3：2πs B = μ0 I s²/a²（中）、μ0 I（外）、s = a でつながる", zz(2 * pi * sv8 * Bin - mu0 * I * sv8**2 / a8**2) and zz(2 * pi * sv8 * Bout - mu0 * I) and zz((Bin - Bout).subs(sv8, a8)))
# ステップ3を数値で：一様な太い導線（半径 1）の中の点の磁場を、細い直線電流の重ね合わせ（断面の格子）で
hh = 0.01; gg = (np.arange(200) - 99.5) * hh
GX, GY = np.meshgrid(gg, gg, indexing="ij"); inside = GX**2 + GY**2 <= 1.0
Iw = 1.0 / np.sum(inside)  # 全電流 1 A を格子の点に等分
def Bwire_at(px, py):
    dx, dy = px - GX[inside], py - GY[inside]
    r2 = dx**2 + dy**2
    return np.sum(2e-7 * Iw * (-dy) / r2), np.sum(2e-7 * Iw * dx / r2)
bx8, by8 = Bwire_at(0.503, 0.0)
check("ステップ3：数値でも中の B = μ0 I s/(2πa²)（s = 0.5a、1% 以内）", close(by8, 2e-7 * 0.503, 0.01 * 2e-7 * 0.503) and abs(bx8) < 0.01 * abs(by8))
check("例題：同軸ケーブルの外は囲む電流 0", zz(I - I))
L8, nI8 = sp.symbols("L nI", positive=True)
check("ステップ4：L(B中 − B外) = μ0 n L I、B中 = μ0 n I（第5節）なら B外 = 0", zz(sp.solve(sp.Eq(L8 * (mu0 * nI8 - sp.Symbol("Bo")), mu0 * nI8 * L8), sp.Symbol("Bo"))[0]))
check("図8.1(b)：右の壁（x > 0）の e_φ は +y（右 = x、上 = z なら紙面の裏向き ⊗）、中の磁場は +z", sp.Matrix([0, 1, 0]).cross(sp.Matrix([1, 0, 0])) == sp.Matrix([0, 0, -1]))
# 長方形2の向き：内の辺を上へ、外の辺を下へ（図の右 = x、上 = z）は時計回りで、法線は紙面の裏向き（+y）＝ 右の壁の電流の向き
check("ステップ4：長方形2の法線（内を上へ・外を下へ）は +y で、右の壁の電流（+e_φ = +y）を正に数える", (lambda v1, v2: v1.cross(v2))(sp.Matrix([0, 0, 1]), sp.Matrix([1, 0, 0]))[1] > 0)
N8 = sp.Symbol("N", positive=True)
check("ステップ5：2πs B = μ0 N I", zz(2 * pi * sv8 * mu0 * N8 * I / (2 * pi * sv8) - mu0 * N8 * I))
# ステップ5を数値で：トロイダルコイル（長方形の断面、s = 1〜1.2、z = −0.1〜0.1、N = 60）の芯の中の点の磁場をビオ-サバールで
def toroid_B(P, N=60, s1=1.0, s2=1.2, hz=0.1, m=60):
    tot = np.zeros(3)
    for k in range(N):
        ph0 = 2 * np.pi * (k + 0.5) / N
        er = np.array([np.cos(ph0), np.sin(ph0), 0.0]); ez_ = np.array([0, 0, 1.0])
        corners = [(s1, -hz), (s2, -hz), (s2, hz), (s1, hz)]  # 断面を s1→s2（下）→上→s1（上）→下 と回る
        for (sa, za), (sb, zb) in zip(corners, corners[1:] + corners[:1]):
            t = (np.arange(m) + 0.5) / m
            pts = (sa + (sb - sa) * t)[:, None] * er[None, :] + (za + (zb - za) * t)[:, None] * ez_[None, :]
            dl = ((sb - sa) * er + (zb - za) * ez_) / m
            R = P[None, :] - pts
            tot += 1e-7 * np.sum(np.cross(dl[None, :], R) / np.linalg.norm(R, axis=1)[:, None] ** 3, axis=0)
    return tot
Bt = toroid_B(np.array([1.1, 0.0, 0.0])); Bt_out = toroid_B(np.array([1.5, 0.0, 0.0]))
check("ステップ5：数値でも芯の中は μ0 N I/(2πs)（e_φ の向き、2% 以内）、外はほぼ 0", close(abs(Bt[1]), 2e-7 * 60 / 1.1, 0.02 * 2e-7 * 60 / 1.1) and abs(Bt[0]) < 0.02 * abs(Bt[1]) and abs(Bt[2]) < 0.02 * abs(Bt[1]) and np.linalg.norm(Bt_out) < 0.02 * abs(Bt[1]))
Kk, hk = sp.symbols("K h", positive=True)
check("ステップ6：2L B_y(−h) = μ0 K L、B = (μ0/2) K × n̂（上で −e_y）", zz(sp.solve(sp.Eq(2 * L8 * sp.Symbol("By"), mu0 * Kk * L8), sp.Symbol("By"))[0] - mu0 * Kk / 2) and (mu0 / 2 * Kk * ex.cross(ez)) == -mu0 * Kk / 2 * ey)
check("ステップ6：x 軸のまわりの 180° 回転で e_y → −e_y", sp.Matrix([[1, 0, 0], [0, -1, 0], [0, 0, -1]]) * ey == -ey)
# ステップ6を数値で：幅の広い（|y| ≤ 50）面電流を細い直線電流の和で
yw = (np.arange(200000) - 99999.5) * 0.0005
Bsheet = np.sum(2e-7 * 0.0005 * np.array([np.zeros_like(yw), -0.3 / (yw**2 + 0.09), -yw / (yw**2 + 0.09)]), axis=1)  # K = 1 A/m、点 (0,0,0.3)
check("ステップ6：数値でも面の上 0.3 で B_y = −μ0K/2（幅 100 で 1% 以内）", close(Bsheet[1], -2 * math.pi * 1e-7, 0.01 * 2 * math.pi * 1e-7) and abs(Bsheet[2]) < 1e-12)
check("式を読む（確かめ）：e_x × (0, −y_w, h) = (0, −h, −y_w)", ex.cross(sp.Matrix([0, -sp.Symbol("y_w"), hk])) == sp.Matrix([0, -hk, -sp.Symbol("y_w")]))
J0 = sp.Symbol("J_0", positive=True)
I81 = sp.integrate(J0 * sv8 / a8 * 2 * pi * sv8, (sv8, 0, a8))
check("8.1：I = 2πJ0a²/3、中 μ0J0s²/(3a)、外 μ0J0a²/(3s)、s = a で等しい", zz(I81 - 2 * pi * J0 * a8**2 / 3) and zz(mu0 * (2 * pi * J0 * sv8**3 / (3 * a8)) / (2 * pi * sv8) - mu0 * J0 * sv8**2 / (3 * a8)) and zz(mu0 * I81 / (2 * pi * sv8) - mu0 * J0 * a8**2 / (3 * sv8)) and zz((mu0 * J0 * sv8**2 / (3 * a8) - mu0 * J0 * a8**2 / (3 * sv8)).subs(sv8, a8)))
Bsh = lambda K_, nrm: mu0 / 2 * K_ * ex.cross(nrm)
check("8.2(1)：あいだ −μ0K e_y、外 0", sp.simplify(Bsh(Kk, ez) + Bsh(-Kk, -ez) + mu0 * Kk * ey) == sp.zeros(3, 1) and sp.simplify(Bsh(Kk, ez) + Bsh(-Kk, ez)) == sp.zeros(3, 1) and sp.simplify(Bsh(Kk, -ez) + Bsh(-Kk, -ez)) == sp.zeros(3, 1))
check("8.2(2)：あいだ 0、上 −μ0K e_y、下 +μ0K e_y", sp.simplify(Bsh(Kk, ez) + Bsh(Kk, -ez)) == sp.zeros(3, 1) and sp.simplify(2 * Bsh(Kk, ez) + mu0 * Kk * ey) == sp.zeros(3, 1) and sp.simplify(2 * Bsh(Kk, -ez) - mu0 * Kk * ey) == sp.zeros(3, 1))
check("8.3：2.0e-3 T、1.7e-3 T", close(2e-7 * 500 * 2.0 / 0.10, 2.0e-3, 1e-9) and close(2e-7 * 500 * 2.0 / 0.12, 1.667e-3, 0.001e-3))

# ── 第9節 ─────────────────────────────────────────
print("第9節")
check("ステップ1：rot(J/R) = ∇(1/R) × J = J × G（J は r によらない）", sp.simplify(rot(Jc / Rn6) - Jc.cross(G6)) == sp.zeros(3, 1))
gradp = lambda f: sp.Matrix([sp.diff(f, v) for v in (xp, yp, zp2)])
check("ステップ2：∇(1/R) = −∇'(1/R)、div(J/R) = J·∇(1/R)", sp.simplify(grad(1 / Rn6) + gradp(1 / Rn6)) == sp.zeros(3, 1) and zz(sp.simplify(div(Jc / Rn6) - Jc.dot(grad(1 / Rn6)))))
Jf = [sp.Function(nm)(xp, yp, zp2) for nm in ("j_x", "j_y", "j_z")]
divp = lambda F: sum(sp.diff(F[i], v) for i, v in enumerate((xp, yp, zp2)))
lhs9 = sp.Matrix(Jf).dot(grad(1 / Rn6)); rhs9 = -divp([f / Rn6 for f in Jf]) + divp(Jf) / Rn6
check("ステップ2：J·∇(1/R) = −div'(J/R) + (div'J)/R", zz(sp.simplify(lhs9 - rhs9)))
# 定理を数値で：円電流（半径 1）の A（積分の式）の回転が、楕円積分の B と一致。A_φ(s,z) = (μ0 I/4π)∮ cos φ' dl'/R
def Aphi_loop(sv, zv, n=20000):
    ph = (np.arange(n) + 0.5) * 2 * np.pi / n
    Rr_ = np.sqrt(sv**2 + 1 - 2 * sv * np.cos(ph) + zv**2)
    return 1e-7 * np.sum(np.cos(ph) / Rr_) * 2 * np.pi / n
sv9, zv9, h9 = 0.6, 0.4, 1e-4
Bs9 = -(Aphi_loop(sv9, zv9 + h9) - Aphi_loop(sv9, zv9 - h9)) / (2 * h9)
Bz9 = ((sv9 + h9) * Aphi_loop(sv9 + h9, zv9) - (sv9 - h9) * Aphi_loop(sv9 - h9, zv9)) / (2 * h9) / sv9
check("定理：円電流の A（積分の式）の回転が B と一致（数値）", close(Bs9, float(Bloop_e(sv9, zv9)[0]), 1e-6 * 1e-7) and close(Bz9, float(Bloop_e(sv9, zv9)[1]), 1e-6 * 1e-7))
check("式を読む（確かめ）：rot rot A = ∇ div A − ∇²A（成分）", sp.simplify(rot(rot(Fv)) - (grad(div(Fv)) - sp.Matrix([sum(sp.diff(Fv[i], v, 2) for v in (x, y, z)) for i in range(3)]))) == sp.zeros(3, 1))
nI9 = sp.Symbol("nI", positive=True); R9 = sp.Symbol("R", positive=True)
Ain = mu0 * nI9 / 2 * sp.Matrix([-y, x, 0]); Aout = mu0 * nI9 * R9**2 / 2 * sp.Matrix([-y, x, 0]) / (x**2 + y**2)
check("例題・9.2：中 rot A = μ0nI e_z、外 rot A = 0、どちらも div A = 0", sp.simplify(rot(Ain) - sp.Matrix([0, 0, mu0 * nI9])) == sp.zeros(3, 1) and sp.simplify(rot(Aout)) == sp.zeros(3, 1) and zz(sp.simplify(div(Ain))) and zz(sp.simplify(div(Aout))))
check("9.2(2)：s = R でつながる", sp.simplify((Aout - Ain).subs(y, sp.sqrt(R9**2 - x**2))) == sp.zeros(3, 1))
sp9 = sp.Symbol("s", positive=True)
check("例題：循環 2πs A_φ = μ0nIπs²（中）、μ0nIπR²（外）", zz(2 * pi * sp9 * mu0 * nI9 * sp9 / 2 - mu0 * nI9 * pi * sp9**2) and zz(2 * pi * sp9 * mu0 * nI9 * R9**2 / (2 * sp9) - mu0 * nI9 * pi * R9**2))
check("例題：中の A = (1/2)B × r（B = μ0nI e_z）", sp.simplify(Ain - (mu0 * nI9 * ez).cross(sp.Matrix([x, y, z])) / 2) == sp.zeros(3, 1))
Az91 = -mu0 * I / (2 * pi) * sp.log(sp.sqrt(x**2 + y**2) / sp.Symbol("s_0", positive=True))
check("9.1：rot(A_z e_z) = μ0 I/(2πs) e_φ", sp.simplify(rot(sp.Matrix([0, 0, Az91])) - mu0 * I / (2 * pi) * sp.Matrix([-y, x, 0]) / (x**2 + y**2)) == sp.zeros(3, 1))
al = sp.atan2(y, x)
check("9.3(1)：∇χ = A（χ = (μ0nIR²/2)α）", sp.simplify(grad(mu0 * nI9 * R9**2 / 2 * al) - Aout) == sp.zeros(3, 1))
check("9.3(2)：1周で χ は μ0nIπR² 増える", zz(mu0 * nI9 * R9**2 / 2 * 2 * pi - mu0 * nI9 * pi * R9**2))

# ── 第10節 ────────────────────────────────────────
print("第10節")
check("ステップ1：S e_z × r = S(−y, x, 0)", ez.cross(sp.Matrix([x, y, z])) == sp.Matrix([-y, x, 0]))
# ステップ1を数値で：任意の平らな閉曲線（楕円）で ∮(r·r')dl' = S e_z × r
tt = (np.arange(4000) + 0.5) * 2 * np.pi / 4000
ax_, by_ = 0.7, 0.4
xp_, yp_ = ax_ * np.cos(tt), by_ * np.sin(tt); dxp, dyp = -ax_ * np.sin(tt) * 2 * np.pi / 4000, by_ * np.cos(tt) * 2 * np.pi / 4000
rr = np.array([0.3, -1.1, 0.5])
integ = np.array([np.sum((rr[0] * xp_ + rr[1] * yp_) * dxp), np.sum((rr[0] * xp_ + rr[1] * yp_) * dyp), 0.0])
check("ステップ1：楕円で ∮(r·r')dl' = S e_z × r（数値）", np.allclose(integ, np.pi * ax_ * by_ * np.cross([0, 0, 1.0], rr), atol=1e-9))
mx, my, mz = sp.symbols("m_x m_y m_z", real=True); mv10 = sp.Matrix([mx, my, mz])
rv = sp.Matrix([x, y, z]); rn = sp.sqrt(x**2 + y**2 + z**2)
A10 = mu0 / (4 * pi) * mv10.cross(rv) / rn**3
B10 = mu0 / (4 * pi) * (3 * mv10.dot(rv) * rv / rn**5 - mv10 / rn**3)
check("ステップ2・定理：rot((μ0/4π) m × r/r³) = (μ0/4π)(3(m·r̂)r̂ − m)/r³", sp.simplify(rot(A10) - B10) == sp.zeros(3, 1))
check("ステップ2：(m·∇)(r/r³) = m/r³ − 3(m·r)r/r⁵", sp.simplify(sp.Matrix([mx * sp.diff((rv / rn**3)[i], x) + my * sp.diff((rv / rn**3)[i], y) + mz * sp.diff((rv / rn**3)[i], z) for i in range(3)]) - (mv10 / rn**3 - 3 * mv10.dot(rv) * rv / rn**5)) == sp.zeros(3, 1))
# 定理を、円電流（楕円積分の式）の遠くの磁場と比べる（半径 1、r = 30、θ = 50°）
rr10, th10 = 30.0, math.radians(50)
sB, zB = rr10 * math.sin(th10), rr10 * math.cos(th10)
Bs_l, Bz_l = (float(v) for v in Bloop_e(sB, zB))
mm = math.pi * 1.0  # I = 1、面積 π
rh = np.array([math.sin(th10), 0, math.cos(th10)])
Bd = 1e-7 * (3 * mm * rh[2] * rh - np.array([0, 0, mm])) / rr10**3
check("定理：円電流の遠くの磁場が双極子の式と一致（r = 30R で、ずれは |B| の 0.2% 未満。ずれは (R/r)² で小さくなる）", np.hypot(Bs_l - Bd[0], Bz_l - Bd[2]) < 2e-3 * np.hypot(Bd[0], Bd[2]))
check("式を読む：軸の上 2m、真ん中の平面 −m（どちらも (μ0/4π)/r³ の係数）", sp.simplify(B10.subs({mx: 0, my: 0, x: 0, y: 0}).subs(z, sp.Symbol("r", positive=True)) - mu0 / (4 * pi) * sp.Matrix([0, 0, 2 * mz]) / sp.Symbol("r", positive=True) ** 3) == sp.zeros(3, 1) and sp.simplify(B10.subs({mx: 0, my: 0, z: 0, y: 0}).subs(x, sp.Symbol("r", positive=True)) + mu0 / (4 * pi) * sp.Matrix([0, 0, mz]) / sp.Symbol("r", positive=True) ** 3) == sp.zeros(3, 1))
al10 = sp.Symbol("alpha"); mB = sp.Symbol("mB", positive=True)
check("ステップ3：dU = mB sin α dα から U = −mB cos α", zz(sp.diff(-mB * sp.cos(al10), al10) - mB * sp.sin(al10)))
a10 = sp.Symbol("a", positive=True); dBz = sp.Symbol("dBz")
check("ステップ4：e_φ × e_s = −e_z、e_φ × e_z = e_s（φ = 0：e_s = e_x、e_φ = e_y）、F_z = −2πIa B_s = m dB_z/dz", ey.cross(ex) == -ez and ey.cross(ez) == ex and zz(-2 * pi * I * a10 * (-(a10 / 2) * dBz) - I * pi * a10**2 * dBz))
# ステップ4を数値で：円電流（半径 1、z = 0）の軸の上 z0 に、半径 0.02 の小さな円電流を置き、力を数値で
z0_, a_s = 0.8, 0.02
ph4 = (np.arange(2000) + 0.5) * 2 * np.pi / 2000
Fz = 0.0
for p_ in ph4:
    Bs_, Bz_ = (float(v) for v in Bloop_e(a_s, z0_))
    Fz += 1.0 * a_s * (2 * np.pi / 2000) * (-Bs_)
dBdz = (2e-7 * math.pi * (1 / (1 + (z0_ + 1e-5) ** 2) ** 1.5 - 1 / (1 + (z0_ - 1e-5) ** 2) ** 1.5) / (2e-5))
check("ステップ4：数値でも F_z = m dB_z/dz（0.5% 以内）", close(Fz, math.pi * a_s**2 * dBdz, 5e-3 * abs(math.pi * a_s**2 * dBdz)))
check("例題：赤道 3.1e-5 T、極 6.1e-5 T", close(1e-7 * 8.0e22 / (6.4e6) ** 3, 3.05e-5, 0.01e-5) and close(2e-7 * 8.0e22 / (6.4e6) ** 3, 6.10e-5, 0.01e-5))
qq, MM, vv, rr5 = sp.symbols("q M v r", positive=True)
check("ステップ5：I = qv/(2πr)、m = qvr/2 = (q/2M)(Mvr)", zz(q * vv / (2 * pi * rr5) * pi * rr5**2 - q * vv * rr5 / 2) and zz(q * vv * rr5 / 2 - q / (2 * MM) * MM * vv * rr5))
Q10, w10, R10, M10 = sp.symbols("Q omega R M", positive=True)
th_ = sp.Symbol("theta")
m101 = sp.integrate(Q10 * w10 / (4 * pi) * sp.sin(th_) * pi * R10**2 * sp.sin(th_) ** 2, (th_, 0, pi))
check("10.1：m = QωR²/3、(Q/2M)(2/3)MR²ω = m", zz(m101 - Q10 * w10 * R10**2 / 3) and zz(Q10 / (2 * M10) * sp.Rational(2, 3) * M10 * R10**2 * w10 - m101))
m1_, m2_, d_ = sp.symbols("m_1 m_2 d", positive=True)
U1 = -mu0 / (4 * pi) * 2 * m1_ * m2_ / d_**3; U2 = mu0 / (4 * pi) * m1_ * m2_ / d_**3
check("10.2：一列なら U = −(μ0/4π)2m1m2/d³（d で増える＝引き合う）、横なら +(μ0/4π)m1m2/d³（反発）", sp.diff(U1, d_).is_positive and sp.diff(U2, d_).is_negative)
check("10.3：m = 9.3e-24 A·m²、L = 1.1e-34 J·s、比 8.8e10 C/kg", close(1.6e-19 * 2.2e6 * 5.3e-11 / 2, 9.33e-24, 0.01e-24) and close(9.1e-31 * 2.2e6 * 5.3e-11, 1.061e-34, 0.001e-34) and close(1.6e-19 / (2 * 9.1e-31), 8.79e10, 0.01e10))

# ── 入口テスト ────────────────────────────────────
print("入口テスト")
av, bv = sp.Matrix([1, 2, 0]), sp.Matrix([0, 1, 3])
cv = av.cross(bv)
check("入口1(1)：a × b = (6, −3, 1)、a・b と垂直", cv == sp.Matrix([6, -3, 1]) and cv.dot(av) == 0 and cv.dot(bv) == 0)
check("入口1(2)：(e_x × e_y) × e_y = −e_x、e_x × (e_y × e_y) = 0", ex.cross(ey).cross(ey) == -ex and ex.cross(ey.cross(ey)) == sp.zeros(3, 1) and ey.cross(ez) == ex and ez.cross(ex) == ey)
tt2, w2, r2, M2 = sp.symbols("t omega r M", positive=True)
rv2 = r2 * sp.Matrix([sp.cos(w2 * tt2), sp.sin(w2 * tt2), 0]); vv2 = sp.diff(rv2, tt2); aa2 = sp.diff(vv2, tt2)
check("入口2：a = −ω² r（大きさ rω²、中心向き）、L = M r² ω e_z", sp.simplify(aa2 + w2**2 * rv2) == sp.zeros(3, 1) and sp.simplify(rv2.cross(M2 * vv2) - M2 * r2**2 * w2 * ez) == sp.zeros(3, 1))
aa3 = sp.Symbol("a", positive=True); t3 = sp.Symbol("t", real=True)
E3 = lambda X, Y: sp.Matrix([-Y, X, 0])
circ3 = sp.integrate(E3(aa3 * sp.cos(t3), aa3 * sp.sin(t3)).dot(sp.Matrix([-aa3 * sp.sin(t3), aa3 * sp.cos(t3), 0])), (t3, 0, 2 * pi))
check("入口3：循環 2πa²、rot E = (0,0,2)、ストークスで 2·πa²", zz(circ3 - 2 * pi * aa3**2) and rot(E3(x, y)) == sp.Matrix([0, 0, 2]))
lam3, ell3, s3, eps3 = sp.symbols("lambda ell s epsilon_0", positive=True)
check("入口4(1)：2πsℓE = λℓ/ε0 → E = λ/(2πε0 s)", zz(sp.solve(sp.Eq(2 * pi * s3 * ell3 * sp.Symbol("E"), lam3 * ell3 / eps3), sp.Symbol("E"))[0] - lam3 / (2 * pi * eps3 * s3)))
rr5v = sp.Matrix(sp.symbols("x y z", real=True)); rp5 = sp.Matrix(sp.symbols("x' y' z'", real=True)); eps_ = sp.Symbol("epsilon", positive=True)
expr5 = 1 / sp.sqrt((rr5v - eps_ * rp5).dot(rr5v - eps_ * rp5))
ser5 = sp.series(expr5, eps_, 0, 2).removeO()
rn5 = sp.sqrt(rr5v.dot(rr5v))
check("入口5(1)：1/|r − εr'| の ε の1次まで = 1/r + ε (r·r')/r³", sp.simplify(ser5 - (1 / rn5 + eps_ * rr5v.dot(rp5) / rn5**3)) == 0)
pz, zp5 = sp.symbols("p z", positive=True)
check("入口5(2)：E_z = −d/dz [p/(4πε0 z²)] = 2p/(4πε0 z³)", zz(-sp.diff(pz / (4 * pi * eps3 * zp5**2), zp5) - 2 * pz / (4 * pi * eps3 * zp5**3)))

# ── 到達テスト ────────────────────────────────────
print("到達テスト")
aa1, bb1, L1, sg1, I1 = sp.symbols("a b L sigma I", positive=True)
zr1 = sp.Symbol("z", positive=True)
r1 = aa1 + (bb1 - aa1) * zr1 / L1
V1 = sp.integrate(I1 / (sg1 * pi * r1**2), (zr1, 0, L1))
check("到達1(2)：V = IL/(σπab)、R = L/(σπab)、a = b で L/(σπa²)", zz(sp.simplify(V1 - I1 * L1 / (sg1 * pi * aa1 * bb1))) and zz(sp.limit(V1 / I1, bb1, aa1) - L1 / (sg1 * pi * aa1**2)))
Q1 = sp.integrate((I1 / (pi * r1**2)) ** 2 / sg1 * pi * r1**2, (zr1, 0, L1))
check("到達1(3)：∫J·E dV = I²R", zz(sp.simplify(Q1 - I1**2 * L1 / (sg1 * pi * aa1 * bb1))))
mp_, e_, B2, R2 = 1.67e-27, 1.6e-19, 1.5, 0.50
K2 = (e_ * B2 * R2) ** 2 / (2 * mp_)
check("到達2：f = eB/(2πm) = 2.3e7 Hz、K = 4.3e-12 J = 27 MeV、約270周、6.25e13 個/s、約 2.7e2 W", close(e_ * B2 / (2 * math.pi * mp_), 2.29e7, 0.01e7) and close(K2, 4.31e-12, 0.01e-12) and close(K2 / 1.6e-13, 26.9, 0.1) and close(K2 / 1.6e-13 / 0.10, 269, 2) and close(10e-6 / e_, 6.25e13, 1e10) and close(10e-6 / e_ * K2, 269, 2))
I1s, I2s, a3s, d3s = sp.symbols("I_1 I_2 a d", positive=True)
Bw = lambda X: mu0 * I1s / (2 * pi * X)
Fnear = (I2s * a3s * ey).cross(-Bw(d3s) * ez); Ffar = (I2s * a3s * (-ey)).cross(-Bw(d3s + a3s) * ez)
check("到達3(1)：近い辺 −μ0I1I2a/(2πd) e_x、遠い辺 +…/(2π(d+a)) e_x、合計 μ0I1I2a²/(2πd(d+a))（直線電流へ）", sp.simplify(Fnear + mu0 * I1s * I2s * a3s / (2 * pi * d3s) * ex) == sp.zeros(3, 1) and sp.simplify((Fnear + Ffar) + mu0 * I1s * I2s * a3s**2 / (2 * pi * d3s * (d3s + a3s)) * ex) == sp.zeros(3, 1))
xx3 = sp.Symbol("x", positive=True)
check("到達3(2)：a ≪ d で F ≈ m|dB/dx|（m = I2 a²）", zz(sp.limit((mu0 * I1s * I2s * a3s**2 / (2 * pi * d3s * (d3s + a3s))) / (I2s * a3s**2 * sp.Abs(sp.diff(Bw(xx3), xx3)).subs(xx3, d3s)), a3s, 0) - 1))
check("到達3(3)：x = d で上、x = d + a で下へ流れる正方形は時計回り（m ∝ −e_z）、磁場も −e_z", (ey.cross(ex))[2] < 0 and sp.Matrix([0, 1, 0]).cross(sp.Matrix([1, 0, 0])) == -ez)
R4 = sp.Symbol("R", positive=True)
check("到達4：半直線の向き (dx',0,0)×(−x',−R,0) と (−dx',0,0)×(−x',R,0) はどちらも −z", sp.Matrix([1, 0, 0]).cross(sp.Matrix([-zq, -R4, 0])) == sp.Matrix([0, 0, -R4]) and sp.Matrix([-1, 0, 0]).cross(sp.Matrix([-zq, R4, 0])) == sp.Matrix([0, 0, -R4]))
B4 = mu0 * I / (4 * R4) + 2 * mu0 * I / (4 * pi * R4)
check("到達4：合計 (μ0I/(4R))(1 + 2/π)、円電流の中心の 0.82 倍", zz(B4 - mu0 * I / (4 * R4) * (1 + 2 / pi)) and close(float(B4 / (mu0 * I / (2 * R4))), 0.818, 0.001))
# 到達4を数値で（半直線は長さ 2000、半円は細かく）
def hairpin(n=200000):
    tot = bs_segment(np.zeros(3), np.array([-2000.0, 1.0, 0]), np.array([0.0, 1.0, 0]), n=n) + bs_segment(np.zeros(3), np.array([0.0, -1.0, 0]), np.array([-2000.0, -1.0, 0]), n=n)
    ph = np.pi / 2 - (np.arange(20000) + 0.5) * np.pi / 20000  # (0,1) から時計回りに (0,−1) へ
    pts = np.stack([np.cos(ph), np.sin(ph), np.zeros_like(ph)], axis=1)
    dl = np.stack([np.sin(ph), -np.cos(ph), np.zeros_like(ph)], axis=1) * np.pi / 20000
    tot += 1e-7 * np.sum(np.cross(dl, -pts) / np.linalg.norm(pts, axis=1)[:, None] ** 3, axis=0)
    return tot
Bh4 = hairpin()
check("到達4：数値でも −z で 1e-7·π(1 + 2/π)/1 ≈ 5.14e-7 T（I = 1、R = 1）", close(-Bh4[2], 1e-7 * math.pi * (1 + 2 / math.pi), 2e-9) and abs(Bh4[0]) < 1e-12)
uu5 = sp.Symbol("u", real=True)
check("到達5(1)：∫_{−∞}^{∞} du/(R²+u²)^(3/2) = 2/R²、B = μ0 n I", zz(sp.integrate(1 / (R4**2 + uu5**2) ** sp.Rational(3, 2), (uu5, -sp.oo, sp.oo)) - 2 / R4**2))
Nn, rb = sp.symbols("N rbar", positive=True)
check("到達5(3)：μ0NI/(2π r̄) = μ0 n I（n = N/(2π r̄)）", zz(mu0 * Nn * I / (2 * pi * rb) - mu0 * (Nn / (2 * pi * rb)) * I))
B06, L6, s6, z6, M6, v6 = sp.symbols("B_0 L s z M v", positive=True)
Bz6 = B06 * (1 + z6**2 / L6**2)
Bs6 = -s6 / 2 * sp.diff(Bz6, z6)
check("到達6(1)：B_s = −B0 s z/L²", zz(sp.simplify(Bs6 + B06 * s6 * z6 / L6**2)))
ephi, es_ = sp.Matrix([0, 1, 0]), sp.Matrix([1, 0, 0])  # φ = 0：e_s = e_x、e_φ = e_y
Fz6 = (q * (-v6) * ephi).cross(Bs6 * es_)[2]
check("到達6(2)：F_z = q v⊥ B_s = −M v⊥² z/L²（s = M v⊥/(qB0)）", zz(sp.simplify(Fz6.subs(s6, M6 * v6 / (q * B06)) + M6 * v6**2 * z6 / L6**2)))
m6 = q * v6 / (2 * pi * s6) * pi * s6**2
check("到達6(3)：m = q v⊥ s/2 = M v⊥²/(2B0)、−d(m B_z)/dz = −M v⊥² z/L²", zz(sp.simplify(m6.subs(s6, M6 * v6 / (q * B06)) - M6 * v6**2 / (2 * B06))) and zz(sp.simplify(-sp.diff(M6 * v6**2 / (2 * B06) * Bz6, z6) + M6 * v6**2 * z6 / L6**2)))
# 到達6を数値で：粒子の運動を解いて、z が往復する（押し戻される）ことを確かめる
def mirror_run(T=220.0, dt=1e-2):
    # 軸の近くの場（B_s = −B0 s z/L²、B_z = B0(1 + z²/L²)）。往復の角振動数は v⊥/L = 0.033 なので、1往復は約 190
    qv, Mv, B0v, Lv = 1.0, 1.0, 1.0, 3.0
    def Bf(P):
        X, Y, Z = P
        return np.array([-B0v * X * Z / Lv**2, -B0v * Y * Z / Lv**2, B0v * (1 + Z**2 / Lv**2)])
    P = np.array([0.1, 0.0, 0.0]); V = np.array([0.0, -0.1, 0.05])  # 軸のまわりを回りながら +z へ
    zmax = 0.0; zmin = 0.0
    for _ in range(int(T / dt)):
        acc = lambda P, V: qv / Mv * np.cross(V, Bf(P))
        k1v = acc(P, V); k1p = V
        k2v = acc(P + dt / 2 * k1p, V + dt / 2 * k1v); k2p = V + dt / 2 * k1v
        k3v = acc(P + dt / 2 * k2p, V + dt / 2 * k2v); k3p = V + dt / 2 * k2v
        k4v = acc(P + dt * k3p, V + dt * k3v); k4p = V + dt * k3v
        P = P + dt / 6 * (k1p + 2 * k2p + 2 * k3p + k4p); V = V + dt / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
        zmax = max(zmax, P[2]); zmin = min(zmin, P[2])
    return zmax, zmin
zmx, zmn = mirror_run()
check("到達6：数値で運動を解くと、z は ±1.5 ほど（v⊥²B/B0 = v² で折り返す）の範囲を往復する", 1.3 < zmx < 1.7 and -1.7 < zmn < -1.3)
a7, I7, s7 = sp.symbols("a I s", positive=True)
J7 = I7 / (pi * a7**2)
Ain7 = mu0 * I7 / (4 * pi) * (1 - s7**2 / a7**2); Aout7 = -mu0 * I7 / (2 * pi) * sp.log(s7 / a7)
check("到達7(1)：(1/s)(s A')' = −μ0 J（中）", zz(sp.simplify(sp.diff(s7 * sp.diff(Ain7, s7), s7) / s7 + mu0 * J7)))
check("到達7(2)：s = a で A と A' がつながる", zz((Ain7 - Aout7).subs(s7, a7)) and zz(sp.simplify((sp.diff(Ain7, s7) - sp.diff(Aout7, s7)).subs(s7, a7))))
check("到達7(3)：B_φ = −A'：中 μ0Is/(2πa²)、外 μ0I/(2πs)", zz(sp.simplify(-sp.diff(Ain7, s7) - mu0 * I7 * s7 / (2 * pi * a7**2))) and zz(sp.simplify(-sp.diff(Aout7, s7) - mu0 * I7 / (2 * pi * s7))))
Q8, w8, R8, M8, r8 = sp.symbols("Q omega R M r", positive=True)
m8 = sp.integrate(w8 * r8**2 / 3 * 3 * Q8 * r8**2 / R8**3, (r8, 0, R8))
check("到達8(1)：m = QωR²/5 = (Q/2M)(2/5)MR²ω", zz(m8 - Q8 * w8 * R8**2 / 5) and zz(Q8 / (2 * M8) * sp.Rational(2, 5) * M8 * R8**2 * w8 - m8))
check("到達8(2)：ω0 = √30 ≈ 5.5 rad/s、T ≈ 1.1 s", close(math.sqrt(0.20 * 3.0e-5 / 2.0e-7), 5.477, 0.001) and close(2 * math.pi / math.sqrt(30), 1.147, 0.001))

# ── 審査の案で足した問い（役7で検算を足した） ─────────────────────
s9 = sp.sqrt(x**2 + y**2)
for Aphi, name in ((mu0 * n_ * I * s9 / 2, "中"), (mu0 * n_ * I * R**2 / (2 * s9), "外")):
    Ax, Ay = -Aphi * y / s9, Aphi * x / s9
    lapx = sp.diff(Ax, x, 2) + sp.diff(Ax, y, 2)
    lapy = sp.diff(Ay, x, 2) + sp.diff(Ay, y, 2)
    check(f"確認9.2(3)：ソレノイドの{name}で A_x、A_y のラプラシアンが0（J = 0）", sp.simplify(lapx) == 0 and sp.simplify(lapy) == 0)
Az_out = -mu0 * I / (2 * sp.pi) * sp.log(s)
flux_A = ell * (Az_out.subs(s, a) - Az_out.subs(s, 2 * a))
flux_B = sp.integrate(mu0 * I / (2 * sp.pi * s) * ell, (s, a, 2 * a))
check("到達7(4)：長方形の磁束 = ℓ(A_z(a) − A_z(2a)) = (μ0Iℓ/2π) ln 2 = ∫B dS", sp.simplify(flux_A - flux_B) == 0 and sp.simplify(flux_B - mu0 * I * ell / (2 * sp.pi) * sp.log(2)) == 0)
check("到達2(3)：27 MeV / (2 × 0.050 MeV) ≈ 270 周", close(27 / (2 * 0.050), 270, 1e-9))

print("すべて OK" if ok_all else "NG があります")
