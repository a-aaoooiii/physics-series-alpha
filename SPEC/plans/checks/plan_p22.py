# -*- coding: utf-8 -*-
"""問題集 第22巻「物質中の電磁場」の目次案（/tmp/plans/p22.md）と読み物の目次案（r22.md）の
「ねらい」に書いた式と数値の検算。1行ずつ OK / NG を出し、NG が1つでもあれば終了コード1。"""
import sys
import math
import numpy as np
import sympy as sp
from scipy import integrate, optimize

bad = 0


def check(label, cond):
    global bad
    ok = bool(cond)
    if not ok:
        bad += 1
    print(("OK " if ok else "NG ") + label)


def zero(label, expr):
    check(label, sp.simplify(sp.expand(expr)) == 0)


def near(label, val, target, rel=0.02):
    check(f"{label}（計算 {float(val):.4g}、目次案 {float(target):.4g}）",
          abs(float(val) - float(target)) <= rel * abs(float(target)))


e0 = 8.85e-12
mu0 = 4e-7 * math.pi
qe = 1.6e-19
g0 = 9.8
kq = 1 / (4 * math.pi * e0)
P0 = sp.symbols("P0", positive=True)
er = sp.symbols("epsilon_r", positive=True)
eps0 = sp.symbols("epsilon_0", positive=True)
pi = sp.pi

# ───────── 基本1 ─────────
s, q, r = sp.symbols("s q r", positive=True)
aa1, EE0, pp = sp.symbols("a E0 p", positive=True)
al1 = 4 * pi * eps0 * aa1**3
p_par = sp.solve(sp.Eq(pp, al1 * (EE0 + 2 * pp / (4 * pi * eps0 * r**3))), pp)[0]
p_per = sp.solve(sp.Eq(pp, al1 * (EE0 - pp / (4 * pi * eps0 * r**3))), pp)[0]
zero("基本1 直線にそう p = αE0/(1−2a³/r³)", p_par - al1 * EE0 / (1 - 2 * aa1**3 / r**3))
zero("基本1 直線に垂直 p = αE0/(1+a³/r³)", p_per - al1 * EE0 / (1 + aa1**3 / r**3))
u1, u2 = [sp.simplify((v / (al1 * EE0)).subs(r, 2 * aa1)) for v in (p_par, p_per)]
check("基本1 r=2a で 4/3 倍と 8/9 倍、比 3/2", u1 == sp.Rational(4, 3) and u2 == sp.Rational(8, 9) and u1 / u2 == sp.Rational(3, 2))
rgas = (2.7e25)**(-1 / 3)
near("基本1 気体のとなりまで [m]", rgas, 3.3e-9)
near("基本1 気体の 2a³/r³", 2 * 1.64e-30 / rgas**3, 9e-5, 0.03)
xs = 1.64e-30 / (0.38e-9)**3
near("基本1 固体、直線の向き [%]", (1 / (1 - 2 * xs) - 1) * 100, 6.4)
near("基本1 固体、垂直 [%]", (1 / (1 + xs) - 1) * 100, -2.9)


# ───────── 基本2 ─────────
def ball_field(center, R, sgn, x, n=200):
    """一様な分極 +z・sgn（大きさ1、ε0=1）の球の表面電荷がつくる x での電場（数値積分）"""
    t, wt = np.polynomial.legendre.leggauss(n)
    ph = (np.arange(n) + 0.5) * 2 * np.pi / n
    T, PH = np.meshgrid(t, ph, indexing="ij")
    W = np.outer(wt, np.full(n, 2 * np.pi / n)) * R**2
    st = np.sqrt(1 - T**2)
    pts = np.stack([R * st * np.cos(PH), R * st * np.sin(PH), R * T], -1) + center
    sig = sgn * T
    dv = x - pts
    dd = np.linalg.norm(dv, axis=-1)
    return ((sig * W / dd**3)[..., None] * dv).sum((0, 1)) / (4 * np.pi)


c = np.array([0.3, 0.0, 0.2])
x = c + np.array([0.1, 0.05, -0.12])
Ecav = ball_field(np.zeros(3), 1.0, +1, x) + ball_field(c, 0.4, -1, x)
check("基本2 球形の空洞（中心をずらした）の中の電場は 0", np.abs(Ecav).max() < 1e-6)
x2 = np.array([0.0, 0.0, 200.0])
Efar = ball_field(np.zeros(3), 1.0, +1, x2) + ball_field(np.zeros(3), 0.4, -1, x2)
near("基本2 遠くの双極子 p = (4π/3)(b³−a³)P", Efar[2], 2 * (4 * np.pi / 3) * (1 - 0.4**3) / (4 * np.pi * 200.0**3), 1e-3)
zero("基本2 円板形の空洞の中 −P/(3ε0) + P/ε0 = 2P/(3ε0)", -P0 / (3 * eps0) + P0 / eps0 - 2 * P0 / (3 * eps0))
zero("基本2 円板形の空洞の D = 2P/3 が、まわりの D = ε0(−P/3ε0)+P と等しい",
     eps0 * 2 * P0 / (3 * eps0) - (eps0 * (-P0 / (3 * eps0)) + P0))

# ───────── 基本3 ─────────
rf, w, h, xx = sp.symbols("rho_f w h x", positive=True)
D_in, D_out = rf * xx, rf * w
Pin = (1 - 1 / er) * D_in
zero("基本3 ρ_b = −(1−1/εr)ρ_f", -sp.diff(Pin, xx) + (1 - 1 / er) * rf)
zero("基本3 表面の分極電荷 (1−1/εr)ρ_f w ×2 と内部の合計が 0",
     2 * (1 - 1 / er) * rf * w - (1 - 1 / er) * rf * 2 * w)
zero("基本3 全電荷密度 ρ_f + ρ_b = ρ_f/εr", rf - (1 - 1 / er) * rf - rf / er)
check("基本3 εr=4：板の外の E は、板の中の外側の層の 4 倍", sp.simplify((D_out / eps0) / (D_out / (4 * eps0))) == 4)

# ───────── 基本4 ─────────
En, Et, k4 = 4, 3, 4
check("基本4 中の電場 (接線3, 法線1)、大きさ √10", sp.Rational(En, k4) == 1 and sp.sqrt(Et**2 + 1) == sp.sqrt(10))
check("基本4 tanθ1=3/4 → tanθ2=3（εr=4）", sp.Rational(Et, En) * k4 == 3)
check("基本4 分極電荷 ±3（ε0 E0/5 を単位）、D は (12, 4)", En - 1 == 3 and (k4 * Et, k4 * 1) == (12, 4))

# ───────── 基本5 ─────────
Ui, Uf = sp.Rational(1, 2) * 4, sp.Rational(1, 2) * 16
check("基本5 電池を外す：手の仕事 6 C0V0²、V は 4V0", Uf - Ui == 6)
dU, Wb = sp.Rational(1, 2) * (1 - 4), (1 - 4)
check("基本5 つないだまま：電池の仕事 −3、場のエネルギーの変化 −3/2、手の仕事 +3/2", dU - Wb == sp.Rational(3, 2) and Wb == -3)
check("基本5 Q–V 図の三角形の面積 6 と 3/2", sp.Rational(1, 2) * (4 - 1) * 4 == 6 and sp.Rational(1, 2) * 1 * 3 == sp.Rational(3, 2))
zero("基本5 一般の εr：εr(εr−1)/2 と (εr−1)/2 で、比は εr", (er * er / 2 - er / 2) / ((er - 1) / 2) - er)

# ───────── 基本6 ─────────
sg6 = e0 * 3.0e6
near("基本6 表面の電場 3.0e6 V/m の面電荷密度 [C/m²]", sg6, 2.7e-5)
om = 2 * math.pi * 50
near("基本6 σωR [A/m]", sg6 * om * 0.10, 8.3e-4)
near("基本6 中の磁場 (2/3)μ0σωR [T]", 2 / 3 * mu0 * sg6 * om * 0.10, 7.0e-10)
near("基本6 M=1.0e6 A/m との比", 1.0e6 / (sg6 * om * 0.10), 1.2e9)
Rr, Om, Sg = sp.symbols("R omega sigma", positive=True)
zero("基本6 磁気モーメント (4π/3)R³·σωR = QωR²/3", 4 * pi / 3 * Rr**3 * Sg * Om * Rr - (4 * pi * Rr**2 * Sg) * Om * Rr**2 / 3)
M0 = sp.symbols("M0", positive=True)
zero("基本6 磁石の H = B/μ0 − M = −M/3（B/μ0 = 2M/3）", sp.Rational(2, 3) * M0 - M0 + M0 / 3)

# ───────── 基本7 ─────────
a, b, t = sp.symbols("a b t", positive=True)
zero("基本7 J_b = M0/s（rot の z 成分）", sp.diff(s * M0, s) / s - M0 / s)
up_bulk = sp.integrate(M0 / s * 2 * pi * s, (s, a, b))
zero("基本7 上向き 2πaM0 + 2π(b−a)M0 = 下向き 2πbM0", 2 * pi * a * M0 + up_bulk - 2 * pi * b * M0)
zero("基本7 半径 s までの電流 2πsM0 → B = μ0M0", 2 * pi * a * M0 + sp.integrate(M0 / t * 2 * pi * t, (t, a, s)) - 2 * pi * s * M0)

# ───────── 基本8 ─────────
near("基本8 ポリエチレン τ [s]", 2.3 * e0 / 1.0e-16, 2.0e5)
near("基本8 ポリエチレン τ [日]", 2.3 * e0 / 1.0e-16 / 86400, 2.4)
near("基本8 窓ガラス τ [s]", 7.0 * e0 / 1.0e-12, 62)
near("基本8 純水 τ [s]", 80 * e0 / 5.5e-6, 1.3e-4)
near("基本8 海水 τ [s]", 80 * e0 / 4.0, 1.8e-10)
near("基本8 海水で2つの電流が等しい振動数 [Hz]", 4.0 / (2 * math.pi * 80 * e0), 9.0e8)

# ───────── 基本9 ─────────
near("基本9 H [A/m]", 1000 * 0.50, 500, 1e-9)
near("基本9 空気の部分の B [T]", mu0 * 500, 6.3e-4)
near("基本9 鉄の中の B [T]", 1000 * mu0 * 500, 0.63)
near("基本9 側面の磁化電流 (μr−1)nI [A/m]", 999 * 500, 5.0e5)
near("基本9 B の跳び = μ0 K_b [T]", mu0 * 999 * 500, 1000 * mu0 * 500 - mu0 * 500, 1e-9)

# ───────── 標準1 ─────────
rc, dd, e_, Efield = sp.symbols("rho_c d e E", positive=True)
Qtot = sp.integrate(rc * (1 - r / b) * 4 * pi * r**2, (r, 0, b))
rcs = sp.solve(sp.Eq(Qtot, e_), rc)[0]
zero("標準1 ρ_c = 3e/(πb³)", rcs - 3 * e_ / (pi * b**3))
Eint = sp.integrate(rc * (1 - r / b) * r**2, (r, 0, dd)) / (eps0 * dd**2)
zero("標準1 雲の中の電場 (ρ_c/ε0)(d/3 − d²/(4b))", Eint - rc / eps0 * (dd / 3 - dd**2 / (4 * b)))
zero("標準1 α = 3ε0e/ρ_c = πε0b³", 3 * eps0 * e_ / rcs - pi * eps0 * b**3)
zero("標準1 α/(4πε0) = b³/4", pi * eps0 * b**3 / (4 * pi * eps0) - b**3 / 4)
ee, y = sp.symbols("epsilon y", positive=True)
ysol = [z for z in sp.solve(sp.Eq(y - sp.Rational(3, 4) * y**2, ee), y) if z.subs(ee, 0) == 0][0]
ser = sp.series(ysol, ee, 0, 3).removeO()
zero("標準1 d ≈ d0(1 + 3d0/(4b))（d0/b の次の次数まで）", ser - (ee + sp.Rational(3, 4) * ee**2))
check("標準1 1% ずれるのは d0/b = 1/75", sp.solve(sp.Eq(sp.Rational(3, 4) * ee, sp.Rational(1, 100)), ee)[0] == sp.Rational(1, 75))
near("標準1 近似なしでも約1%", float(ysol.subs(ee, sp.Rational(1, 75))) * 75, 1.01, 1e-3)
dm = sp.solve(sp.diff(Eint, dd), dd)[0]
zero("標準1 引き戻す電場の最大は d = 2b/3", dm - 2 * b / 3)
zero("標準1 最大の電場 e/(3πε0b²)", Eint.subs(dd, dm).subs(rc, rcs) - e_ / (3 * pi * eps0 * b**2))
bb = 2.0e-10
near("標準1 E_max [V/m]", qe / (3 * math.pi * e0 * bb**2), 4.8e10)
near("標準1 1% ずれる電場 e/(75πε0b²) [V/m]", qe / (75 * math.pi * e0 * bb**2), 1.9e9)
near("標準1 E=1.0e6 V/m のとき d0/b", math.pi * e0 * bb**2 * 1.0e6 / qe, 7.0e-6)
near("標準1 α/(4πε0) [m³]", bb**3 / 4, 2.0e-30)

# ───────── 標準2 ─────────
Em, ea = sp.symbols("E_m epsilon_a", positive=True)
epss = ea * a / s
Pp = epss * Em - eps0 * Em
rhob = -sp.diff(s * Pp, s) / s
zero("標準2 E が一様になる ε(s) = ε(a)a/s で D s が一定", sp.diff(epss * Em * s, s))
zero("標準2 内部の分極電荷 ρ_b = ε0E/s", rhob - eps0 * Em / s)
tot = -Pp.subs(s, a) * 2 * pi * a + Pp.subs(s, b) * 2 * pi * b + sp.integrate(rhob * 2 * pi * s, (s, a, b))
zero("標準2 分極電荷の合計は 0", tot)
near("標準2 一様な絶縁の耐える V [V]", 1.0e7 * 2.0e-3 * math.log(4), 2.8e4)
near("標準2 変えた絶縁の耐える V [V]", 1.0e7 * 6.0e-3, 6.0e4)
near("標準2 比 3/ln4", 3 / math.log(4), 2.16, 0.005)
check("標準2 εr(a)=8 なら εr(b)=2", 8 * 2 / 8 == 2)

# ───────── 標準3 ─────────
eps = sp.symbols("epsilon", positive=True)
Ub = sp.integrate(sp.Rational(1, 2) * eps * (e_ / (4 * pi * eps * r**2))**2 * 4 * pi * r**2, (r, a, sp.oo))
zero("標準3 半径 a の外の場のエネルギー e²/(8πεa)", Ub - e_**2 / (8 * pi * eps * a))
ke2 = kq * qe * 1e9  # eV nm
near("標準3 e²/(4πε0) [eV·nm]", ke2, 1.44, 0.005)
near("標準3 真空 [eV]", ke2 / 0.36, 4.0)
near("標準3 水での減り [eV]", ke2 / 0.36 * (1 - 1 / 80), 3.9, 0.02)
near("標準3 油での減り [eV]", ke2 / 0.36 * (1 - 1 / 2), 2.0)
near("標準3 2個を引き離す：真空 [eV]", ke2 / 0.28, 5.1)
near("標準3 2個を引き離す：油 [eV]", ke2 / 0.28 / 2, 2.6)
near("標準3 2個を引き離す：水 [eV]", ke2 / 0.28 / 80, 0.064)
near("標準3 熱運動 (3/2)kT（300 K）[eV]", 1.5 * 1.38e-23 * 300 / qe, 0.04, 0.04)
zero("標準3 誘電体の中のエネルギー密度のうち PE/2 の割合 1−1/εr", (er - 1) / er - (1 - 1 / er))

# ───────── 標準4 ─────────
F0 = e0 * 4 * 0.20 * (2.0e3)**2 / (2 * 2.0e-3)
near("標準4 引く力 F0 [N]", F0, 7.1e-3)
near("標準4 周期 T = 4√(2m y0/F0) [s]", 4 * math.sqrt(2 * 0.14 * 0.050 / F0), 5.6)
near("標準4 最大の速さ √(2F0y0/m) [m/s]", math.sqrt(2 * F0 * 0.050 / 0.14), 0.071)


def period(m, F, y0):
    # |y| 型の一定の力の運動を小さな時間の刻みで追い、4分の1周期を測る
    y_, v_, t_, dt = y0, 0.0, 0.0, 1e-4
    while y_ > 0:
        v_ -= F / m * dt
        y_ += v_ * dt
        t_ += dt
    return 4 * t_


near("標準4 数値で追った周期 [s]", period(0.14, F0, 0.05), 4 * math.sqrt(2 * 0.14 * 0.05 / F0), 2e-3)
Cy = lambda yv: 0.20 + 4 * (0.20 - yv)
check("標準4 C(y0)/C(0) = 0.80", abs(Cy(0.05) / Cy(0.0) - 0.80) < 1e-12)
Cc, C1, C2, V0 = sp.symbols("C C1 C2 V0", positive=True)
KQ = (C1 * V0)**2 / 2 * (1 / C1 - 1 / C2)
KV = (C2 - C1) * V0**2 / 2
zero("標準4 電荷一定の運動エネルギーは V 一定の C(y0)/C(0) 倍", KQ / KV - C1 / C2)
near("標準4 速さの比 √0.80", math.sqrt(0.8), 0.89, 0.01)

# ───────── 標準5 ─────────
e1, e2, g1, g2, d1, d2, V, tt = sp.symbols("e1 e2 g1 g2 d1 d2 V t", positive=True)
Ea0, Eb0 = e2 * V / (e1 * d2 + e2 * d1), e1 * V / (e1 * d2 + e2 * d1)
zero("標準5 直後：E1d1+E2d2=V、ε1E1=ε2E2", (Ea0 * d1 + Eb0 * d2 - V)**2 + (e1 * Ea0 - e2 * Eb0)**2)
Ea9, Eb9 = g2 * V / (g1 * d2 + g2 * d1), g1 * V / (g1 * d2 + g2 * d1)
zero("標準5 長い時間のあと：g1E1=g2E2、和が V", (Ea9 * d1 + Eb9 * d2 - V)**2 + (g1 * Ea9 - g2 * Eb9)**2)
zero("標準5 境目の自由な電荷 (ε2g1−ε1g2)V/(g1d2+g2d1)", e2 * Eb9 - e1 * Ea9 - (e2 * g1 - e1 * g2) * V / (g1 * d2 + g2 * d1))
tau = (e1 * d2 + e2 * d1) / (g1 * d2 + g2 * d1)
Ea = Ea9 + (Ea0 - Ea9) * sp.exp(-tt / tau)
Eb = (V - Ea * d1) / d2
zero("標準5 途中：g1E1+ε1dE1/dt = g2E2+ε2dE2/dt を満たす（τ=(ε1d2+ε2d1)/(g1d2+g2d1)）",
     sp.simplify(g1 * Ea + e1 * sp.diff(Ea, tt) - g2 * Eb - e2 * sp.diff(Eb, tt)))
sub = {e1: 1, e2: 1, d1: 1, d2: 1, g1: 3, g2: 1, V: 1}
check("標準5 ε1=ε2、g1=3g2：E1 は V/(2d)→V/(4d)、E2 は V/(2d)→3V/(4d)",
      Ea0.subs(sub) == sp.Rational(1, 2) and Ea9.subs(sub) == sp.Rational(1, 4) and Eb9.subs(sub) == sp.Rational(3, 4))
check("標準5 そのとき電荷 εV/(2d)、τ = ε/(2g2)", (e2 * Eb9 - e1 * Ea9).subs(sub) == sp.Rational(1, 2) and tau.subs(sub) == sp.Rational(1, 2))

# ───────── 標準6 ─────────
N, mr, H0 = sp.symbols("N mu_r H0", positive=True)
Hin = H0 / (1 + N * (mr - 1))
zero("標準6 H = H0 − η(μr−1)H の解", Hin - (H0 - N * (mr - 1) * Hin))
zero("標準6 球 η=1/3 で H = 3H0/(μr+2)", Hin.subs(N, sp.Rational(1, 3)) - 3 * H0 / (mr + 2))
fac = lambda n, m: m / (1 + n * (m - 1))
near("標準6 球 μr=2000 の倍率", fac(1 / 3, 2000), 3.0, 0.002)
near("標準6 板 μr=2000 の倍率", fac(1, 2000), 1.0, 1e-9)
near("標準6 細長い形 η=0.020 μr=2000", fac(0.020, 2000), 49, 0.01)
near("標準6 細長い形 η=0.020 μr=20000", fac(0.020, 20000), 50, 0.01)
_e = math.sqrt(1 - 0.1**2)
near("標準6 長さが太さの10倍の楕円体の η", (1 - _e**2) / _e**2 * (math.atanh(_e) / _e - 1), 0.020, 0.03)
near("標準6 限りなく長い針の倍率", fac(0, 2000), 2000, 1e-9)

# ───────── 標準7 ─────────
l_, aa = 0.75, 1.0
Bz = lambda z: 0.5 * ((z + l_) / math.hypot(z + l_, aa) - (z - l_) / math.hypot(z - l_, aa))
near("標準7 中心の B/(μ0M)", Bz(0), 0.60, 1e-9)
near("標準7 端の面の B/(μ0M)", Bz(l_), 0.42, 0.02)
near("標準7 端の値 3/(2√13)", 3 / (2 * math.sqrt(13)), Bz(l_), 1e-9)
near("標準7 中心の H/M", Bz(0) - 1, -0.40, 1e-9)
near("標準7 端のすぐ内側の H/M", Bz(l_) - 1, -0.58, 0.01)
I1 = integrate.quad(Bz, -np.inf, np.inf)[0]
near("標準7 軸にそった B/(μ0M) の積分 = 長さ 2ℓ（H の積分は 0）", I1, 2 * l_, 1e-5)

# ───────── 標準8 ─────────
Br = sp.symbols("B_r", positive=True)
Bm = sp.symbols("B_m", positive=True)
prod = -Bm * (Bm - Br) / sp.Symbol("mu_0", positive=True)
bst = sp.solve(sp.diff(prod, Bm), Bm)[0]
zero("標準8 −B_mH_m の最大は B_m = B_r/2、値 B_r²/(4μ0)", (bst - Br / 2)**2 + (prod.subs(Bm, bst) - Br**2 / (4 * sp.Symbol("mu_0", positive=True)))**2)
Vr = lambda Bg: 4 * Bg**2 / 1.2**2
near("標準8 B_g=0.60 T：V_m/V_g", Vr(0.60), 1.0, 1e-9)
near("標準8 B_g=1.2 T：V_m/V_g", Vr(1.2), 4.0, 1e-9)
# 個々の条件から：Bm=0.6、Hm=-0.6/μ0。Bg=1.2 なら Am=2Ag、lm=2g
check("標準8 B_g=1.2 T：A_m=2A_g、ℓ_m=2g", abs(1.2 / 0.6 - 2) < 1e-12 and abs((1.2 / mu0) / (0.6 / mu0) - 2) < 1e-12)

# ───────── 標準9 ─────────
II, cc = sp.symbols("I c", positive=True)
den = er * cc**2 + a**2 - cc**2
Hin9 = II * er * s**2 / den / (2 * pi * s)
Hou9 = II * (er * cc**2 + s**2 - cc**2) / den / (2 * pi * s)
sb = {er: 5, cc: a / 2}
zero("標準9 芯の中 H = 5Is/(4πa²)", Hin9.subs(sb) - 5 * II * s / (4 * pi * a**2))
zero("標準9 芯の外 H = I(a²+s²)/(4πa²s)", Hou9.subs(sb) - II * (a**2 + s**2) / (4 * pi * a**2 * s))
zero("標準9 s=a/2 で 5I/(8πa)、s=a で I/(2πa)",
     (Hin9.subs(sb).subs(s, a / 2) - 5 * II / (8 * pi * a))**2 + (Hou9.subs(sb).subs(s, a / 2) - 5 * II / (8 * pi * a))**2
     + (Hou9.subs(sb).subs(s, a) - II / (2 * pi * a))**2)
check("標準9 s=a/2 の H は、芯がないときの 2.5 倍",
      sp.simplify(Hin9.subs(sb).subs(s, a / 2) / (II * s / (2 * pi * a**2)).subs(s, a / 2)) == sp.Rational(5, 2))
Ip = ((er - 1) * cc**2 / den * II).subs(sb)
zero("標準9 分極電流の合計は I/2", Ip - II / 2)

# ───────── 標準10 ─────────
near("標準10 1周・1 m³ の仕事 4H_cB_s [J/m³]", 4 * 40 * 1.5, 240, 1e-9)
near("標準10 50 Hz での熱 [W/m³]", 240 * 50, 1.2e4, 1e-9)
near("標準10 1 kg あたり [W/kg]", 1.2e4 / 7.7e3, 1.6, 0.03)
near("標準10 磁石の材料 H_c=8.0e5 A/m で同じ B_s のとき 1周 [J/m³]", 4 * 8.0e5 * 1.5, 4.8e6, 1e-9)
near("標準10 2つの比", 8.0e5 / 40, 2.0e4, 1e-9)
Bv, mu = sp.symbols("B mu", positive=True)
zero("標準10 線形：∫H dB = B²/(2μ)", sp.integrate(t / mu, (t, 0, Bv)) - Bv**2 / (2 * mu))
loop = [(-40, -1.5), (40, -1.5), (40, 1.5), (-40, 1.5), (-40, -1.5)]
area = sum((loop[i][0] + loop[i + 1][0]) / 2 * (loop[i + 1][1] - loop[i][1]) for i in range(4))
near("標準10 長方形のループの ∮H dB [J/m³]", area, 240, 1e-9)

# ───────── 発展1 ─────────
X, Y, Z = sp.symbols("X Y Z", real=True)


def rect_omega(u1, u2, v1, v2, hh):
    """高さ hh の点から、長方形 [u1,u2]×[v1,v2]（点の真下を原点）を見る立体角"""
    f = lambda u, v: math.atan(u * v / (hh * math.sqrt(u * u + v * v + hh * hh)))
    return f(u2, v2) - f(u1, v2) - f(u2, v1) + f(u1, v1)


def Ns(p, box):
    x0, y0, z0 = p
    A, B, C = box
    ux, uy, uz = (-A - x0, A - x0), (-B - y0, B - y0), (-C - z0, C - z0)
    nx = (rect_omega(*uy, *uz, ux[1]) + rect_omega(*uy, *uz, -ux[0])) / (4 * math.pi)
    ny = (rect_omega(*ux, *uz, uy[1]) + rect_omega(*ux, *uz, -uy[0])) / (4 * math.pi)
    nz = (rect_omega(*ux, *uy, uz[1]) + rect_omega(*ux, *uy, -uz[0])) / (4 * math.pi)
    return nx, ny, nz


near("発展1 立方体の中心の η（立体角）", Ns((0, 0, 0), (1, 1, 1))[0], 1 / 3, 1e-9)
near("発展1 直方体（1:2:0.7）の中心で η の和", sum(Ns((0, 0, 0), (1, 2, 0.7))), 1, 1e-9)
near("発展1 中心でない点でも η の和", sum(Ns((0.4, -0.9, 0.2), (1, 2, 0.7))), 1, 1e-9)
# 立方体の中心の電場を、面電荷 ±P から直接積分（ε0=P=1）
f = lambda yv, xv: 1.0 / (4 * math.pi) * 1 / (xv**2 + yv**2 + 1)**1.5
val = 2 * integrate.dblquad(f, -1, 1, -1, 1)[0]
near("発展1 立方体の中心の電場の大きさ ε0E/P（面電荷の直接の積分）", val, 1 / 3, 1e-6)
near("発展1 細長い角柱（c/a=100）の中心の η_x", Ns((0, 0, 0), (1, 1, 100))[0], 0.5, 1e-3)
near("発展1 うすい角板（c/a=0.001）の中心の η_z", Ns((0, 0, 0), (1, 1, 0.001))[2], 1, 2e-3)
# ずらしの式：一様な球の電場 E1=ρ0 r/(3ε0) から −(P/ρ0)∂E1x/∂x = −P/(3ε0)、発散の和 = −P/ε0
r0 = sp.symbols("rho_0", positive=True)
E1 = [r0 * v / (3 * eps0) for v in (X, Y, Z)]
zero("発展1 球：−(P/ρ0)∂E1x/∂x = −P/(3ε0)", -(P0 / r0) * sp.diff(E1[0], X) + P0 / (3 * eps0))
zero("発展1 3つの向きの和 −(P/ρ0)div E1 = −P/ε0", -(P0 / r0) * sum(sp.diff(E1[i], v) for i, v in enumerate((X, Y, Z))) + P0 / eps0)
check("発展1 立方体の磁石の中心：H=−M/3、B=(2/3)μ0M", sp.Rational(1) - sp.Rational(1, 3) == sp.Rational(2, 3))

# ───────── 発展2 ─────────
q1, q2, qq, hh_, k1, k2 = sp.symbols("q1 q2 q h k1 k2", real=True)
sol = sp.solve([(qq + q1) / k1 - q2 / k2, (qq - q1) - q2], [q1, q2], dict=True)[0]
zero("発展2 像 q′ = (ε1−ε2)q/(ε1+ε2)", sol[q1] - (k1 - k2) / (k1 + k2) * qq)
zero("発展2 境目の向こうから見た電荷 q″ = 2ε2q/(ε1+ε2)", sol[q2] - 2 * k2 / (k1 + k2) * qq)
# 境界条件そのものを点で確かめる
rho, zz = sp.symbols("rho z", positive=True)
phi1 = qq / (4 * pi * k1 * sp.sqrt(rho**2 + (zz - hh_)**2)) + sol[q1] / (4 * pi * k1 * sp.sqrt(rho**2 + (zz + hh_)**2))
phi2 = sol[q2] / (4 * pi * k2 * sp.sqrt(rho**2 + (zz - hh_)**2))
num = {rho: 0.7, hh_: 1.3, k1: 80, k2: 1, qq: 1}
c1 = float((phi1 - phi2).subs(zz, 0).subs(num))
c2 = float((k1 * sp.diff(phi1, zz) - k2 * sp.diff(phi2, zz)).subs(zz, 0).subs(num))
check("発展2 z=0 で φ と εE の法線成分がつながる", abs(c1) < 1e-12 and abs(c2) < 1e-12)
sigb = float((-(sp.diff(phi1, zz) - sp.diff(phi2, zz))).subs(zz, 0).subs(num))
Fun = sp.lambdify(rho, (-(sp.diff(phi1, zz) - sp.diff(phi2, zz))).subs(zz, 0).subs({hh_: 1.3, k1: 80, k2: 1, qq: 1}) * 2 * pi * rho)
tot2 = integrate.quad(Fun, 0, np.inf)[0]
near("発展2 境目の分極電荷の合計 = q′/ε1r（ε1r=80、ε2r=1、q=1）", tot2, (79 / 81) / 80, 1e-6)
UU = qq * sol[q1] / (16 * pi * k1 * hh_)
zero("発展2 力 qq′/(4πε1(2h)²) = −dU/dh、U = qq′/(16πε1h)", -sp.diff(UU, hh_) - qq * sol[q1] / (4 * pi * k1 * (2 * hh_)**2))
near("発展2 水の中 h=0.30 nm の U [eV]", 79 / 81 * ke2 / (4 * 80 * 0.30), 0.015, 0.03)
near("発展2 空気の側 h=0.30 nm の U [eV]", -79 / 81 * ke2 / (4 * 0.30), -1.2, 0.03)
check("発展2 ε2→∞ で q′→−q（導体の平面）", sp.limit(sol[q1].subs(k1, 1), k2, sp.oo) == -qq)

# ───────── 発展3 ─────────
E_, E0_, D_, D0_, ep1, ep2 = sp.symbols("E E0 D D0 epsilon_1 epsilon_2", positive=True)
zero("発展3 D·E − D0·E0 = (E·D0 − D·E0) + (E+E0)·(D−D0)", D_ * E_ - D0_ * E0_ - (E_ * D0_ - D_ * E0_) - (E_ + E0_) * (D_ - D0_))
zero("発展3 物体の中で E·D0 − D·E0 = −(ε2−ε1)E·E0", E_ * ep1 * E0_ - ep2 * E_ * E0_ + (ep2 - ep1) * E_ * E0_)
Ein = 3 * ep1 / (ep2 + 2 * ep1) * E0_
A_, K_ = sp.symbols("A_ K_")
so = sp.solve([-A_ * Rr + E0_ * Rr - K_ / Rr**2, ep2 * A_ - ep1 * (E0_ + 2 * K_ / Rr**3)], [A_, K_], dict=True)[0]
zero("発展3 液体の中の球の中の電場 3ε1E0/(ε2+2ε1)", so[A_] - Ein)
dUs = -sp.Rational(1, 2) * (ep2 - ep1) * Ein * E0_ * 4 * pi * Rr**3 / 3
zero("発展3 ΔU = −2πε1R³(ε2−ε1)/(ε2+2ε1)E0²", dUs + 2 * pi * ep1 * Rr**3 * (ep2 - ep1) / (ep2 + 2 * ep1) * E0_**2)
# 真空の中の一様電場の球で、エネルギーの差を電荷側から：一定の自由な電荷（遠くの2枚の極板）でも −pE0/2
zero("発展3 真空の中では ΔU = −pE0/2", dUs.subs(ep1, eps0) + sp.Rational(1, 2) * 4 * pi * eps0 * Rr**3 * (ep2 - eps0) / (ep2 + 2 * eps0) * E0_**2)
VL = sp.symbols("V_L", positive=True)
E0s = VL / s
Fs = -sp.diff(dUs.subs(E0_, E0s), s) / (4 * pi * Rr**3 / 3)
zero("発展3 同軸の電極の中、体積あたりの力 −3ε1βE0²/s", Fs + 3 * ep1 * (ep2 - ep1) / (ep2 + 2 * ep1) * E0s**2 / s)
Kb, Kw = (1 - 2) / (1 + 4), (80 - 2) / (80 + 4)
check("発展3 係数 β：泡 −0.20", abs(Kb + 0.20) < 1e-12)
near("発展3 係数 β：水滴", Kw, 0.93, 0.005)
fb = 3 * 2 * e0 * abs(Kb) * (5.0e6)**2 / 5.0e-3
near("発展3 泡の体積あたりの力 [N/m³]", fb, 5.3e4)
near("発展3 泡の浮力 [N/m³]", 900 * g0, 8.8e3)
near("発展3 比", fb / (900 * g0), 6.0)
near("発展3 水滴の体積あたりの力 [N/m³]", 3 * 2 * e0 * Kw * (5.0e6)**2 / 5.0e-3, 2.5e5)

# 発展3 の定理を、球対称で近似なしに解ける配置で確かめる：点電荷 q、液体 ε1、同心の球殻（a<r<b）だけ ε2
Uexact = qq**2 / (8 * pi) * (1 / ep2 - 1 / ep1) * (1 / a - 1 / b)
Uthm = -sp.Rational(1, 2) * sp.integrate((ep2 - ep1) * qq / (4 * pi * ep2 * r**2) * qq / (4 * pi * ep1 * r**2) * 4 * pi * r**2, (r, a, b))
zero("発展3 確かめ：点電荷のまわりの同心の球殻で、定理とエネルギーの直接の差が一致", Uexact - Uthm)
near("発展3 水滴の重さと浮力の差 [N/m³]", (1.0e3 - 900) * g0, 9.8e2)

# ───────── 発展4 ─────────
Cx, Ax, Bx, Kx = sp.symbols("Cx Ax Bx Kx")
S4 = sp.solve([
    -Cx * a - (-Ax * a + Bx / a**2),
    -Ax * b + Bx / b**2 - (-H0 * b + Kx / b**2),
    Cx - mr * (Ax + 2 * Bx / a**3),
    mr * (Ax + 2 * Bx / b**3) - (H0 + 2 * Kx / b**3)], [Cx, Ax, Bx, Kx], dict=True)[0]
target = 9 * mr / ((2 * mr + 1) * (mr + 2) - 2 * (mr - 1)**2 * (a / b)**3) * H0
zero("発展4 空洞の中 H = 9μrH0/((2μr+1)(μr+2) − 2(μr−1)²(a/b)³)", S4[Cx] - target)
ratio = lambda m, x3: 9 * m / ((2 * m + 1) * (m + 2) - 2 * (m - 1)**2 * x3)
near("発展4 μr=5000、a/b=0.90 の比", ratio(5000, 0.729), 3.3e-3, 0.02)
near("発展4 近似 9/(2μr(1−a³/b³))", 9 / (2 * 5000 * (1 - 0.729)), 3.3e-3, 0.02)
near("発展4 εr=10 の誘電体の殻の比", ratio(10, 0.729), 0.67, 0.01)
zero("発展4 a→0：9μr/((2μr+1)(μr+2)) = 3/(μr+2)×3μr/(2μr+1)",
     9 * mr / ((2 * mr + 1) * (mr + 2)) - 3 / (mr + 2) * 3 * mr / (2 * mr + 1))
check("発展4 μr=1 で比は 1", sp.simplify(target.subs(mr, 1) / H0) == 1)
check("発展4 うすい殻（厚さ t）では 1−a³/b³ ≈ 3t/b", sp.series(1 - (1 - ee)**3, ee, 0, 2).removeO() == 3 * ee)

# ───────── 発展5 ─────────
near("発展5 要る |B dB/dz| = μ0ρg/|χ| [T²/m]", mu0 * 1.0e3 * g0 / 9.0e-6, 1.4e3, 0.03)
zf = sp.symbols("z", real=True)
bf = sp.Function("b")(zf)
ss = sp.symbols("s", positive=True)
Bzz = bf - ss**2 / 4 * sp.diff(bf, zf, 2)
Bss = -ss / 2 * sp.diff(bf, zf)
B2 = sp.expand(Bzz**2 + Bss**2)
coef = B2.coeff(ss, 2)
zero("発展5 B² の s² の係数 (b′² − 2bb″)/4", coef - (sp.diff(bf, zf)**2 - 2 * bf * sp.diff(bf, zf, 2)) / 4)
zero("発展5 B_z の式は div B=0、rot B=0 を s の最低次で満たす", sp.diff(Bss, zf) - sp.diff(Bzz, ss))
u = sp.symbols("u", positive=True)
a5 = sp.symbols("a5", positive=True)
bz = (1 + zf**2 / a5**2)**sp.Rational(-3, 2)
rr5 = sp.simplify(bz * sp.diff(bz, zf, 2) / sp.diff(bz, zf)**2)
zero("発展5 円電流：bb″/b′² = (4u−1)/(3u)（u=z²/a²）", sp.simplify(rr5 - (4 * zf**2 / a5**2 - 1) / (3 * zf**2 / a5**2)))
check("発展5 安定な範囲 1/7 < u < 2/5",
      sp.solve(sp.Eq((4 * u - 1) / (3 * u), -1), u)[0] == sp.Rational(1, 7) and sp.solve(sp.Eq((4 * u - 1) / (3 * u), sp.Rational(1, 2)), u)[0] == sp.Rational(2, 5))
near("発展5 z/a の下限", math.sqrt(1 / 7), 0.38, 0.01)
near("発展5 z/a の上限", math.sqrt(2 / 5), 0.63, 0.01)
B02 = (mu0 * 1.0e3 * g0 / 9.0e-6) * 2 * 0.050 / 3 * 1.25**4
near("発展5 a=5.0 cm、z=a/2 で浮かべるときの B0 [T]", math.sqrt(B02), 11, 0.05)


# 円電流の磁場をビオ-サバールの積分で直接求め、エネルギー W の極小になるかを数値で見る
def loopB(sv, zv, n=720):
    ph = (np.arange(n) + 0.5) * 2 * np.pi / n
    rx, ry, rz = sv - np.cos(ph), -np.sin(ph), zv
    r3 = (rx**2 + ry**2 + rz**2)**1.5
    dlx, dly = -np.sin(ph), np.cos(ph)
    bx = (dly * rz / r3).sum() * 2 * np.pi / n
    bzv = (dlx * ry - dly * rx) / r3
    return bx / (2 * np.pi), bzv.sum() * 2 * np.pi / n / (2 * np.pi)


def B2n(sv, zv):
    p_, q_ = loopB(sv, zv)
    return p_**2 + q_**2


def curv(zv):
    hs = 1e-2
    czz = (B2n(0, zv + hs) - 2 * B2n(0, zv) + B2n(0, zv - hs)) / hs**2
    css = 2 * (B2n(hs, zv) - B2n(0, zv)) / hs**2
    return czz, css


res = {zv: curv(zv) for zv in (0.30, 0.45, 0.50, 0.60, 0.70)}
check("発展5 数値の磁場でも、z/a=0.45・0.50・0.60 は極小、0.30 は上下に不安定、0.70 は横に不安定",
      all(min(res[k]) > 0 for k in (0.45, 0.50, 0.60)) and res[0.30][0] < 0 and res[0.30][1] > 0 and res[0.70][1] < 0 and res[0.70][0] > 0)
# 常磁性：B² の極大の条件は両立しない（bb″ < −b′² と bb″ > b′²/2）
check("発展5 常磁性では bb″<−b′² と bb″>b′²/2 が両立しない", not any((v < -1) and (v > 0.5) for v in np.linspace(-10, 10, 2001)))

# ───────── 総合1 ─────────
gg, tf = sp.symbols("g t_f", positive=True)
Eg = V / (gg + tf / er)
zero("総合1(1) E_g g + E_f t = V（E_f=E_g/εr）", Eg * gg + Eg / er * tf - V)
Ar = sp.symbols("A", positive=True)
Cg = eps0 * Ar / (gg + tf / er)
zero("総合1(3) V 一定の力 = −ε0AE_g²/2（すき間を縮める向き）", V**2 / 2 * sp.diff(Cg, gg) + eps0 * Ar * Eg**2 / 2)
Qs = sp.symbols("Q", positive=True)
zero("総合1(3) Q 一定でも同じ", (-sp.diff(Qs**2 / (2 * Cg), gg)).subs(Qs, Cg * V) + eps0 * Ar * Eg**2 / 2)
fe = 0.5 * e0 * (3.0e6)**2
near("総合1(4) 電場の引く力 [N/m²]", fe, 40)
near("総合1(4) 面積 20 cm² の力 [N]", fe * 2.0e-3, 0.080)
NI = 1.5 / mu0 * (2 * 0.50e-3 + 0.40 / 2000)
near("総合1(7) B=1.5 T に要る NI [A]", NI, 1.4e3, 0.03)
Lg = lambda gv: 1.0 / (2 * gv + 1e-4)
Nn, Ic, mu0s, lc = sp.symbols("N I mu_0 ell", positive=True)
Ls = mu0s * Nn**2 * Ar / (2 * gg + lc / mr)
Bs = mu0s * Nn * Ic / (2 * gg + lc / mr)
zero("総合1(6) I 一定の力 dU/dg = −B²A/μ0", Ic**2 / 2 * sp.diff(Ls, gg) + Bs**2 * Ar / mu0s)
Ph = sp.symbols("Phi", positive=True)
zero("総合1(6) 磁束一定でも同じ", (-sp.diff((Nn * Ph)**2 / (2 * Ls), gg)).subs(Ph, Bs * Ar) + Bs**2 * Ar / mu0s)
fm = 1.5**2 / (2 * mu0)
near("総合1(7) 磁場の引く力 [N/m²]", fm, 9.0e5)
near("総合1(7) 合わせて 20 cm² の力 [N]", fm * 2.0e-3, 1.8e3)
near("総合1(7) その力で支えられる質量 [kg]", fm * 2.0e-3 / g0, 180, 0.03)
Mfe = 1.5 / mu0 * (1 - 1 / 2000)
near("総合1(7) 鉄の磁化 [A/m]", Mfe, 1.2e6)
near("総合1(7) 原子1個あたりの磁気モーメント [A·m²]", Mfe / 8.5e28, 1.4e-23)
near("総合1(8) 引く力の比", fm / fe, 2.2e4, 0.03)
near("総合1(8) 同じ力に要る電場 [V/m]", math.sqrt(2 * fm / e0), 4.5e8)
near("総合1(8) 鉄の中の H [A/m]", 1.5 / (2000 * mu0), 6.0e2)

Bv5 = mu0s * Nn * Ic / (2 * gg + lc / mr)
zero("総合1(5) H の循環：(B/(μrμ0))ℓ + (B/μ0)2g = NI", Bv5 / (mr * mu0s) * lc + Bv5 / mu0s * 2 * gg - Nn * Ic)
sf = eps0 * Eg
zero("総合1(2) 下の電極の自由な電荷だけの電場 σ_f/(2ε0) が上の板を引く力 = ε0E_g²/2（面積あたり）", sf * sf / (2 * eps0) - eps0 * Eg**2 / 2)
near("総合1(5) 数値：NI=1.43e3 A で B [T]", mu0 * 1.43e3 / (1.0e-3 + 0.40 / 2000), 1.5, 0.01)

# 標準8 の体積の関係：B_mA_m = B_gA_g、H_mℓ_m + H_g g = 0
Hm, Am, Ag, lm = sp.symbols("H_m A_m A_g ell_m", positive=True)
Bg8 = Bm * Am / Ag
gsol = -(-Hm) * lm / (Bg8 / mu0s)   # H_m を −Hm（Hm>0）として g を解く
zero("標準8 B_g²V_g/μ0 = −B_mH_mV_m", Bg8**2 * (Ag * gsol) / mu0s - Bm * Hm * (Am * lm))
# 標準5：電荷がたまらない条件
zero("標準5 ε1/g1 = ε2/g2 なら境目の電荷は 0", (e2 * g1 - e1 * g2).subs(e2, e1 * g2 / g1))

# ───────── 読み物 ─────────
near("読み物 図 ずれの大きさ 1e-16 m は原子の 2e-6 倍", 1.0e-16 / 0.53e-10, 2e-6, 0.1)
near("読み物 図 εr=4 の球の中の電場 E0/2", 3 / (4 + 2), 0.5, 1e-9)
near("読み物 水の中の点電荷の電場 1/80 = 0.0125", 1 / 80, 0.0125, 1e-9)
near("読み物 すき間 1 mm の電磁石の B [T]", mu0 * 250 / (1.0e-3 + (2 * math.pi * 0.10 - 1.0e-3) / 2000), 0.24)
near("読み物 すき間なしの B [T]", 2000 * mu0 * 250 / (2 * math.pi * 0.10), 1.0)
near("読み物 同じ磁化の球 (2/3)、長い円柱 1、横に広い板 0：形の係数 1−η", 1 - 1 / 3, 2 / 3, 1e-9)

check("読み物 図5.1 εr=4 で分極電流の割合 75%", abs((1 - 1 / 4) - 0.75) < 1e-12)
# 読み物 図3.2：C0 → 2C0 のエネルギーの出入り（U0 = C0V0²/2 を 1 とする）
check("読み物 図3.2 電荷一定：1 → 1/2、板への仕事 1/2／電圧一定：1 → 2、電池 2、板への仕事 1",
      sp.Rational(1, 2) + sp.Rational(1, 2) == 1 and 1 + 2 - 2 == 1)
near("読み物 図2.3 tanθ2 = 3tan30° の角 [度]", math.degrees(math.atan(3 * math.tan(math.radians(30)))), 60, 1e-9)
near("読み物 強く磁化した鉄の中の磁場 [T]", mu0 * 8.5e28 * 2.2 * 9.3e-24, 2.2)

print("—— NG の数:", bad)
sys.exit(1 if bad else 0)
