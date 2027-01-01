#!/usr/bin/env python3
"""問題集 第21巻「マクスウェル方程式の完成」の目次案（/tmp/plans/p21.md）と、
読み物 第21巻の目次案（/tmp/plans/r21.md）の「ねらい」に書いた式と数値の検算。
使い方: python3 -I /tmp/plans/checks/plan_p21.py   （各行が OK なら合格。1つでも NG なら終了コード1）"""
import math
import random
import sys

import numpy as np
import sympy as sp
from scipy import integrate, special

random.seed(21)
np.random.seed(21)
ok_all = True

MU0 = 1.25663706e-6
EPS0 = 8.8541878e-12
C = 1 / math.sqrt(MU0 * EPS0)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, ab=0.0):
    return abs(float(a) - float(b)) <= max(ab, rel * abs(float(b)))


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def vzero(v):
    return all(sp.simplify(e) == 0 for e in v)


x, y, z = sp.symbols("x y z", real=True)
t = sp.symbols("t", real=True)
s, r, a, b, d, w, n, R = sp.symbols("s r a b d w n R", positive=True)
mu0, eps0, c = sp.symbols("mu0 epsilon0 c", positive=True)
q, I, Q, V, v, sig, lam, om = sp.symbols("q I Q V v sigma lambda omega", positive=True)
X = (x, y, z)


def grad(f):
    return sp.Matrix([sp.diff(f, u) for u in X])


def div(F):
    return sum(sp.diff(F[i], X[i]) for i in range(3))


def rot(F):
    return sp.Matrix([
        sp.diff(F[2], y) - sp.diff(F[1], z),
        sp.diff(F[0], z) - sp.diff(F[2], x),
        sp.diff(F[1], x) - sp.diff(F[0], y)])


def lap(f):
    return sum(sp.diff(f, u, 2) for u in X)


ex, ey, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])

# ───────────────────────── 基本 ─────────────────────────
# 基本1
check("基本1 S1・S3 の右辺 μ0×5.0 mA = 6.3e-9 T·m、S2 は μ0×2.0 mA = 2.5e-9 T·m",
      close(MU0 * 5e-3, 6.3e-9, 0.01) and close(MU0 * 2e-3, 2.5e-9, 0.01))
check("基本1 折り返した面 S3 は +5−5+5 = 5.0 mA、球の電荷は 5.0−2.0 = 3.0 mA ずつ増える",
      5 - 5 + 5 == 5 and close(5.0 - 2.0, 3.0))
xd = 0.7  # S1 を通る変位電流（未知。どんな値でもよい）
check("基本1 変位電流は S2 のほうが 3.0 mA だけ大きく、合計は S1 と S2 で等しい", close(5.0 + xd, 2.0 + (xd + 3.0)))

# 基本2
Rt = sp.Function("R", positive=True)(t)
rho = 3 * Q / (4 * sp.pi * Rt**3)
rv = sp.Matrix([x, y, z])
Jv = rho * sp.diff(Rt, t) / Rt * rv
Ein = Q / (4 * sp.pi * eps0 * Rt**3) * rv
check("基本2 ρ = 3Q/(4πa³)、J = ρ(ȧ/a)r が連続の式を満たす", zero(sp.diff(rho, t) + div(Jv)))
check("基本2 中で J + ε0∂E/∂t = 0（J の大きさ 3Qȧr/(4πa⁴)）",
      vzero(Jv + eps0 * sp.diff(Ein, t)) and vzero(Jv - 3 * Q * sp.diff(Rt, t) / (4 * sp.pi * Rt**4) * rv))
check("基本2 rot E = 0 なので B = 0 のままで4つの式が成り立つ、div E = ρ/ε0",
      vzero(rot(Ein)) and zero(div(Ein) - rho / eps0))

# 基本3
N, A_, E00 = 100, 1.0e-4, 1.0e5
aa, ss = 0.10, 0.050


def emf3(f):
    o = 2 * math.pi * f
    return N * A_ * MU0 * EPS0 * o**2 * E00 * ss / 2


o6 = 2 * math.pi * 1.0e6
Id = EPS0 * o6 * E00 * math.pi * aa**2
B3 = MU0 * EPS0 * o6 * E00 * ss / 2
check("基本3 1.0 MHz で変位電流の振幅 0.17 A、磁場の振幅 1.7e-7 T", close(Id, 0.17, 0.03) and close(B3, 1.75e-7, 0.01))
check("基本3 磁場は μ0 I s/(2πa²) とも一致", close(B3, MU0 * Id * ss / (2 * math.pi * aa**2)))
check("基本3 起電力の振幅 N A μ0ε0 ω² E0 s/2 = 11 mV（1.0 MHz）、2.7e-11 V（50 Hz）、比 4.0e8",
      close(emf3(1e6), 1.1e-2, 0.01) and close(emf3(50), 2.7e-11, 0.02) and close(emf3(1e6) / emf3(50), 4.0e8))
check("基本3 ωa/c = 2.1e-3（電場を一様とみなしてよい）", close(o6 * aa / C, 2.1e-3, 0.01))

check("基本3 電流を同じにすると、50 Hz の電場は 2.0e9 V/m", close(E00 * 1e6 / 50, 2.0e9))

# 基本4
Bx, By, Bz = [sp.Function(k)(x, y, z, t) for k in ("Bx", "By", "Bz")]
Jx, Jy, Jz = [sp.Function(k)(x, y, z, t) for k in ("Jx", "Jy", "Jz")]
rhof = sp.Function("rho")(x, y, z, t)
Et = (rot(sp.Matrix([Bx, By, Bz])) - mu0 * sp.Matrix([Jx, Jy, Jz])) / (mu0 * eps0)
dg = div(Et) - sp.diff(rhof, t) / eps0
check("基本4 g = div E − ρ/ε0 は ∂g/∂t = −(1/ε0)(∂ρ/∂t + div J) に従う",
      sp.simplify(sp.expand(dg.doit() + (sp.diff(rhof, t) + div(sp.Matrix([Jx, Jy, Jz]))) / eps0)) == 0)
check("基本4 J = 0 なら閉じた面の電場の流束は変わらない（P のまわり q/ε0 のまま、Q のまわり 0 のまま）。∫I dt = q なら q → 0、0 → q",
      zero(div(rot(sp.Matrix([Bx, By, Bz])).doit()).doit()))

# 基本5
check("基本5 −ε0×(−2.26e8) = 2.0 mA が箱から出ていく", close(EPS0 * 2.26e8, 2.0e-3, 0.002))
Itot = 1.0e-9 / MU0
Idis = EPS0 * (-6.0e7)
check("基本5 前の面：∮B·dr/μ0 = 0.80 mA、変位電流 −0.53 mA、電流 1.3 mA",
      close(Itot, 0.80e-3, 0.01) and close(Idis, -0.53e-3, 0.01) and close(Itot - Idis, 1.33e-3, 0.01))
# 立方体の6面の縁の循環の和（辺ごとに乱数をあてる）
edges = {}
verts = [(i, j, k) for i in (0, 1) for j in (0, 1) for k in (0, 1)]


def ed(p, q_):
    key = (min(p, q_), max(p, q_))
    if key not in edges:
        edges[key] = random.uniform(-1, 1)
    return edges[key] if p < q_ else -edges[key]


tot, used = 0.0, {}
for ax in range(3):
    o1, o2 = (ax + 1) % 3, (ax + 2) % 3
    for side in (0, 1):
        sq = [(0, 0), (1, 0), (1, 1), (0, 1)]
        if side == 0:
            sq = sq[::-1]
        pts = []
        for (u, w_) in sq:
            p = [0, 0, 0]
            p[ax], p[o1], p[o2] = side, u, w_
            pts.append(tuple(p))
        for i in range(4):
            p1, p2 = pts[i], pts[(i + 1) % 4]
            tot += ed(p1, p2)
            used[(min(p1, p2), max(p1, p2))] = used.get((min(p1, p2), max(p1, p2)), 0) + 1
check("基本5 6面の縁の循環をすべて足すと0（12本の辺を逆向きに2回ずつ通る）",
      abs(tot) < 1e-12 and len(used) == 12 and all(k == 2 for k in used.values()))

# 基本6
Ef, Bf = V / d, mu0 * I / w
check("基本6 S = VI/(wd)、断面 wd をかけると VI", zero(Ef * Bf / mu0 - V * I / (w * d)) and zero(Ef * Bf / mu0 * w * d - V * I))
check("基本6 E（+x）× B（+y）= +z（抵抗へ向かう）。E と B を両方逆にしても S は同じ",
      ex.cross(ey) == ez and (-ex).cross(-ey) == ez)
dl = sp.symbols("delta", positive=True)
check("基本6 抵抗の板の中：J·E × 体積 = (I/(wδ))(V/d)(wdδ) = VI", zero(I / (w * dl) * V / d * w * d * dl - V * I))

# 基本7
okk = True
for _ in range(50):
    v1, v2 = np.random.normal(size=3), np.random.normal(size=3)
    rh = np.random.normal(size=3)
    rh /= np.linalg.norm(rh)
    f2 = np.cross(v2, np.cross(v1, rh))
    f1 = np.cross(v1, np.cross(v2, -rh))
    okk &= np.allclose(f1 + f2, np.cross(rh, np.cross(v1, v2)))
check("基本7 F1 + F2 = (μ0 q1q2/(4πr²)) r̂×(v1×v2)（r̂ は1から2へ）", okk)
check("基本7 本編の配置（v1 = x、v2 = y、r̂ = y）では +x の向き、平行な速度と、r̂ ∥ v1×v2 では0",
      ey.cross(ex.cross(ey)) == ex and ey.cross(ex.cross(ex)) == sp.zeros(3, 1) and ez.cross(ex.cross(ey)) == sp.zeros(3, 1))

# 基本8
rr = sp.sqrt(x**2 + y**2 + z**2)
A8 = -q * t / (4 * sp.pi * eps0 * rr**3) * rv
E8 = -sp.diff(A8, t)
check("基本8 φ = 0、A = −(qt/(4πε0r²)) r̂ が点電荷の電場と B = 0 を表す",
      vzero(E8 - q / (4 * sp.pi * eps0 * rr**3) * rv) and vzero(rot(A8)))
chi8 = q * t / (4 * sp.pi * eps0 * rr)
check("基本8 χ = qt/(4πε0r) で φ = q/(4πε0r)、A = 0 から移る",
      vzero(grad(chi8) - A8) and zero(q / (4 * sp.pi * eps0 * rr) - sp.diff(chi8, t)))
check("基本8 r > 0 で div A = 0、∇²A = 0。原点を囲む面を通る A の流束は −qt/ε0（時間で微分すると −q/ε0）",
      zero(div(A8)) and vzero(sp.Matrix([lap(A8[i]) for i in range(3)]))
      and zero(4 * sp.pi * r**2 * (-q * t / (4 * sp.pi * eps0 * r**2)) + q * t / eps0))

# 基本9
E0, kap, bet = sp.symbols("E0 kappa beta", real=True, nonzero=True)
sets9 = {
    "a": (-E0 * z / 2, -E0 * t / 2),
    "b": (-E0 * z, bet * z),
    "c": (-E0 * z + kap * t, -kap * z / c**2),
    "d": (-E0 * z + kap * t, sp.Integer(0)),
    "e": (-E0 * z, -E0 * t),
}
res = {}
for k, (ph, az) in sets9.items():
    Ez = -sp.diff(ph, z) - sp.diff(az, t)
    coul = sp.simplify(sp.diff(az, z)) == 0
    lor = sp.simplify(sp.diff(az, z) + sp.diff(ph, t) / c**2) == 0
    res[k] = (sp.simplify(Ez / E0), coul, lor)
check("基本9 場：a〜d は E0、e だけ 2E0", all(res[k][0] == 1 for k in "abcd") and res["e"][0] == 2)
check("基本9 クーロン：a・d・（e）だけ、ローレンツ：a・c・（e）だけ",
      [res[k][1] for k in "abcd"] == [True, False, False, True] and [res[k][2] for k in "abcd"] == [True, False, True, False])
chi9 = {"b": E0 * z * t / 2 + bet * z**2 / 2,
        "c": E0 * z * t / 2 - kap * t**2 / 2 - kap * z**2 / (2 * c**2),
        "d": E0 * z * t / 2 - kap * t**2 / 2}
g9 = True
for k, ch in chi9.items():
    g9 &= zero(sets9["a"][0] - sp.diff(ch, t) - sets9[k][0]) and zero(sets9["a"][1] + sp.diff(ch, z) - sets9[k][1])
check("基本9 a から b・c・d へ移る χ（E0zt/2 に βz²/2、−κt²/2−κz²/(2c²)、−κt²/2 を足したもの）", g9)
check("基本9 ∇²χ と ∇²χ−(1/c²)∂²χ/∂t²：c は（−κ/c², 0）、d は（0, κ/c²）",
      zero(lap(chi9["c"]) + kap / c**2) and zero(lap(chi9["c"]) - sp.diff(chi9["c"], t, 2) / c**2)
      and zero(lap(chi9["d"])) and zero(lap(chi9["d"]) - sp.diff(chi9["d"], t, 2) / c**2 - kap / c**2))

# ───────────────────────── 標準 ─────────────────────────
# 標準1（形によらないことを、調和関数の例で確かめる）
phi1 = 1 / sp.sqrt(x**2 + y**2 + (z - 1)**2) - 2 / sp.sqrt((x - 1)**2 + y**2 + z**2)
E1 = -grad(phi1) * sp.exp(-sig * t / eps0)
check("標準1 E = E0(r)e^{−σt/ε0}、B = 0 で J + ε0∂E/∂t = 0、rot E = 0",
      vzero(sig * E1 + eps0 * sp.diff(E1, t)) and vzero(rot(E1)))
e2 = (E1.T * E1)[0]
check("標準1 ∂u/∂t = −σE²（S = 0 なので、エネルギーはその場で熱になる）", zero(sp.diff(eps0 * e2 / 2, t) + sig * e2))
Q0 = sp.symbols("Q0", positive=True)
Qt = Q0 * sp.exp(-sig * t / eps0)
check("標準1 dQ/dt = −σQ/ε0、RC = ε0/σ（平行板 R = d/(σA)、C = ε0A/d で確認）",
      zero(sp.diff(Qt, t) + sig * Qt / eps0) and zero((d / (sig * a)) * (eps0 * a / d) - eps0 / sig))
check("標準1 深く埋めた半径 0.10 m の球：R = 1/(4πσa) = 80 Ω（σ = 1.0e-2 S/m）", close(1 / (4 * math.pi * 1e-2 * 0.10), 80, 0.01))

# 標準2
h = sp.symbols("h", positive=True)
BS = mu0 * I / (4 * sp.pi) * sp.integrate(s / (s**2 + z**2)**sp.Rational(3, 2), (z, -h, h))
Btgt = mu0 * I * h / (2 * sp.pi * s * sp.sqrt(s**2 + h**2))
check("標準2 ビオ-サバール：B = μ0 I h/(2πs√(s²+h²))", zero(BS - Btgt))
Om = 2 * sp.pi * (1 - h / sp.sqrt(h**2 + s**2))
Idisp = -2 * I * Om / (4 * sp.pi)
check("標準2 円板を通る変位電流 = −I(1 − h/√(h²+s²))、アンペール-マクスウェルで同じ B",
      zero(Idisp + I * (1 - h / sp.sqrt(h**2 + s**2))) and zero(mu0 * (I + Idisp) / (2 * sp.pi * s) - Btgt))
check("標準2 s = h で変位電流は −0.29 I", close((Idisp / I).subs(s, h), -0.29, 0.02))
check("標準2 h → ∞ で μ0I/(2πs)、h ≪ s で μ0 I(2h)/(4πs²)",
      zero(sp.limit(Btgt, h, sp.oo) - mu0 * I / (2 * sp.pi * s))
      and zero(sp.series(Btgt, h, 0, 2).removeO() - mu0 * I * 2 * h / (4 * sp.pi * s**2)))

# 標準3
Ns, nn, Ap, ell, D = 200, 2.0e3, 0.040, 0.50, 0.020
Vv, dd = 2.0e3, 2.0e-3
Fe = EPS0 * Ap * Vv**2 / (2 * dd**2)
Iav = nn * EPS0 * Ap / dd * Vv
Fm = MU0 * (Ns * Iav)**2 * ell / (2 * math.pi * D)
rat = MU0 * EPS0 * Ns**2 * nn**2 * Ap * ell / (math.pi * D)
check("標準3 F_m/F_e = μ0ε0 N²n²Aℓ/(πD) = 5.7e-7（V と d によらない）", close(Fm / Fe, rat) and close(rat, 5.7e-7, 0.01))
check("標準3 V = 2.0 kV、d = 2.0 mm で F_e = 0.18 N、F_m = 1.0e-7 N",
      close(Fe, 0.18, 0.02) and close(Fm, 1.0e-7, 0.01))
check("標準3 比 5.7e-7 から c = 3.0e8 m/s", close(math.sqrt(Ns**2 * nn**2 * Ap * ell / (math.pi * D) / 5.7e-7), 3.0e8, 0.01))

# 標準4
qm, Ls, hh = sp.symbols("q_m L h_h", positive=True)
check("標準4 rot E = −∂B/∂t − μ0 J_m の発散が磁荷の保存と両立（符号）",
      zero(-(mu0 * sp.Symbol("rho_t")) - mu0 * (-sp.Symbol("rho_t"))))
zz = sp.symbols("zeta", real=True)
Phi_low = mu0 * qm / 2 * (1 + zz / sp.sqrt(zz**2 + b**2))   # 磁荷が輪の手前（ζ<0）にあるときの磁束
Phi_up = -mu0 * qm / 2 * (1 - zz / sp.sqrt(zz**2 + b**2))    # 通り抜けたあと（ζ>0）
smooth = (Phi_low.subs(zz, 0) - sp.limit(Phi_low, zz, -sp.oo)) + (sp.limit(Phi_up, zz, sp.oo) - Phi_up.subs(zz, 0))
check("標準4 磁束の連続な変化の合計は μ0 q_m なので、L I = −μ0 q_m（大きさ μ0 q_m/L）", zero(smooth - mu0 * qm))
gap = sp.symbols("gap", positive=True)
Phi_d = (mu0 * qm / 2 * ((zz + gap) / sp.sqrt((zz + gap)**2 + b**2) - zz / sp.sqrt(zz**2 + b**2)))  # +q_m と −q_m の組の外側の磁束（連続な部分）
dip = integrate.quad(lambda u: float(sp.diff(Phi_d, zz).subs({mu0: 1, qm: 1, b: 1, gap: 0.3, zz: u})), -60, 60, limit=200)[0]
check("標準4 +q_m と −q_m の組（棒磁石）が通り抜けると、磁束の変化の合計は0で、電流は残らない", abs(dip) < 1e-3)

# 標準5
okk = True
for _ in range(200):
    e = np.random.normal(size=3) * 1e3
    bb = np.random.normal(size=3) * 1e3 / C
    S = np.linalg.norm(np.cross(e, bb)) / MU0
    u = EPS0 * e @ e / 2 + bb @ bb / (2 * MU0)
    okk &= S <= C * u * (1 + 1e-12)
check("標準5 |S| ≤ c u（乱数の場で）", okk)
e = np.array([1e3, 0, 0]); bb = np.array([0, 1e3 / C, 0])
check("標準5 E⊥B、E = cB で等号", close(np.linalg.norm(np.cross(e, bb)) / MU0, C * (EPS0 * e @ e / 2 + bb @ bb / (2 * MU0)), 1e-6))
lnba = sp.symbols("Lambda", positive=True)
Cl, Ll = 2 * sp.pi * eps0 / lnba, mu0 * lnba / (2 * sp.pi)
R0 = sp.sqrt(Ll / Cl)
vE = (V * V / R) / (Cl * V**2 / 2 + Ll * (V / R)**2 / 2)
xx = R / R0
check("標準5 C'L' = μ0ε0、エネルギーの速さ = 2c(R/R0)/(1+(R/R0)²)、R0 = (1/2π)√(μ0/ε0) ln(b/a)",
      zero(Cl * Ll - mu0 * eps0) and zero(vE - 2 / sp.sqrt(mu0 * eps0) * xx / (1 + xx**2))
      and zero(R0 - sp.sqrt(mu0 / eps0) * lnba / (2 * sp.pi)))
check("標準5 ln(b/a) = 1 で R0 = 60 Ω。R = 600 Ω でも 6.0 Ω でも 0.20c",
      close(math.sqrt(MU0 / EPS0) / (2 * math.pi), 60, 0.01) and close(2 * 10 / 101, 0.20, 0.02) and close(2 * 0.1 / 1.01, 0.20, 0.02))

# 標準6
Bs = sp.symbols("B", positive=True)
check("標準6 面 z = 0 の流束から F_z = −πa²B²/(2μ0)（上の半分が下へ引かれる）",
      zero(-(1 / mu0) * (Bs * Bs - Bs**2 / 2) * sp.pi * a**2 + sp.pi * a**2 * Bs**2 / (2 * mu0)))
check("標準6 力の直接の計算：(B/μ0) × (下の半分の磁束 πa²B/2) = πa²B²/(2μ0)",
      zero((Bs / mu0) * (sp.pi * a**2 * Bs / 2) - sp.pi * a**2 * Bs**2 / (2 * mu0)))


def Aphi(rh_, zr, a_=1.0):  # 円電流（I = 1、μ0 = 1）のベクトルポテンシャル
    k2 = 4 * a_ * rh_ / ((a_ + rh_)**2 + zr**2)
    k = math.sqrt(k2)
    return 1 / (math.pi * k) * math.sqrt(a_ / rh_) * ((1 - k2 / 2) * special.ellipk(k2) - special.ellipe(k2))


half = integrate.quad(lambda zp: Aphi(0.98, zp), 0, 400, limit=400, points=[0.02, 0.1, 1, 10])[0]
full = 0.98 / 2
check("標準6 数値：下の半分だけが端の面につくる磁束は、長いソレノイドの半分", close(half, full / 2, 2e-3))
F6 = 3.0**2 / (2 * MU0) * math.pi * 0.50**2
check("標準6 B = 3.0 T、a = 0.50 m で 2.8e6 N、単位面積あたり 3.6e6 Pa",
      close(F6, 2.8e6, 0.01) and close(9 / (2 * MU0), 3.6e6, 0.01))

check("標準6 大気圧 1.0e5 Pa の約36倍", close(9 / (2 * MU0) / 1.0e5, 36, 0.01))

# 標準7
okk = True
for _ in range(50):
    nh = np.random.normal(size=3); nh /= np.linalg.norm(nh)
    ev = random.gauss(0, 1) * nh  # n×e = 0
    bv = np.random.normal(size=3)
    okk &= abs(nh @ np.cross(ev, bv)) < 1e-12
    bv2 = random.gauss(0, 1) * nh
    ev2 = np.random.normal(size=3)
    okk &= abs(nh @ np.cross(ev2, bv2)) < 1e-12
check("標準7 縁で e の接線成分が0（または b の接線成分が0）なら (e×b)·n = 0", okk)

# 標準8
k8 = mu0 * q * v / (8 * sp.pi)
zt = z - v * t
rt = sp.sqrt(x**2 + y**2 + zt**2)
AL = sp.Matrix([0, 0, 2 * k8 / rt])
phL = q / (4 * sp.pi * eps0 * rt)
AC = k8 / rt * (ez + zt / rt * sp.Matrix([x, y, zt]) / rt)
check("標準8 div A_L + μ0ε0∂φ/∂t = 0（ちょうど）", zero(div(AL) + mu0 * eps0 * sp.diff(phL, t)))
check("標準8 rot A_L = (μ0/4π) q v×r̂/r²",
      vzero(rot(AL) - mu0 * q * v / (4 * sp.pi * rt**3) * ez.cross(sp.Matrix([x, y, zt]))))
check("標準8 A_C = (μ0 q/8πr)[v + (v·r̂)r̂] は div A_C = 0、A_C = A_L + ∇χ、χ = −(μ0 q/8π) v·r̂",
      zero(div(AC)) and vzero(AC - AL - grad(-k8 * zt / rt)))
chi_t = sp.diff(-k8 * zt / rt, t)
check("標準8 φ の変化 −∂χ/∂t は φ の −(v²/2c²) sin²θ 倍",
      zero(-chi_t / phL + mu0 * eps0 * v**2 / 2 * (x**2 + y**2) / rt**2))

# ───────────────────────── 発展 ─────────────────────────
# 発展1
al, g, I0 = sp.symbols("alpha g I0", positive=True)
It = I0 + al * t
emf = -mu0 * n * al * sp.pi * a**2
Kb = g * emf / (2 * sp.pi * b)
check("発展1 管の面電流 K = −g μ0 n α a²/(2b)", zero(Kb + g * mu0 * n * al * a**2 / (2 * b)))
Emid = -mu0 * n * al * a**2 / (2 * s)
Smid = Emid * (mu0 * Kb) / mu0
check("発展1 すき間で 2πs S_s は s によらず、管の発熱（長さあたり）に等しい",
      zero(sp.diff(2 * sp.pi * s * Smid, s)) and zero(2 * sp.pi * s * Smid - 2 * sp.pi * b * Kb * (emf / (2 * sp.pi * b))))
Pcoil = -(emf) * n * It
Umag = (mu0 * (n * It + Kb))**2 / (2 * mu0) * sp.pi * a**2 + (mu0 * Kb)**2 / (2 * mu0) * sp.pi * (b**2 - a**2)
check("発展1 電源の仕事率 πa²μ0n²αI = 磁場のエネルギーの増える割合 + 管の発熱",
      zero(Pcoil - sp.diff(Umag, t) - 2 * sp.pi * s * Smid) and zero(Pcoil - sp.pi * a**2 * mu0 * n**2 * al * It))
n1, al1, a1, b1, g1 = 1.0e3, 1.0e3, 0.020, 0.040, 6.0e4
emf1 = MU0 * n1 * al1 * math.pi * a1**2
K1 = g1 * emf1 / (2 * math.pi * b1)
check("発展1 数値：起電力 1.6e-3 V、K = 3.8e2 A/m、すき間の磁場 4.7e-4 T、長さ 1 m あたり 0.60 W",
      close(emf1, 1.6e-3, 0.02) and close(K1, 3.8e2, 0.01) and close(MU0 * K1, 4.7e-4, 0.01) and close(K1 * emf1, 0.60, 0.01))
check("発展1 K が一定になるまでの時間の目安 μ0 g b/2 = 1.5e-3 s", close(MU0 * g1 * b1 / 2, 1.5e-3, 0.01))

# 発展2
f = sp.Function("f")(x, y, z)
Bv = sp.Matrix([sp.Function(k)(x, y, z) for k in ("Bx", "By", "Bz")])
check("発展2 rot(φB) = φ rot B + ∇φ×B", vzero((rot(f * Bv) - f * rot(Bv) - grad(f).cross(Bv)).applyfunc(sp.expand)))
s0, a0 = 0.050, 0.020
Ex_int = integrate.dblquad(lambda th, rh_: rh_ * (s0 - rh_ * math.cos(th)) / (s0**2 + rh_**2 - 2 * s0 * rh_ * math.cos(th)),
                           0, a0, 0, 2 * math.pi)[0]
check("発展2 線電荷の電場をソレノイドの断面で足すと、中心の値 × πa²（1/s0 × πa²）", close(Ex_int, math.pi * a0**2 / s0, 1e-6))
Phi2 = 1.0 * math.pi * a0**2
P2_field = EPS0 * (1.0e-6 / (2 * math.pi * EPS0)) * Ex_int * 1.0
P2_A = 1.0e-6 * Phi2 / (2 * math.pi * s0)
check("発展2 場の運動量 = qΦ/(2πs0) = qA、q = 1.0 μC、B = 1.0 T、a = 2.0 cm、s0 = 5.0 cm で 4.0e-9 N·s",
      close(P2_field, P2_A, 1e-6) and close(P2_A, 4.0e-9, 0.01))
es, ep = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0])
check("発展2 向き：(−e_s)×e_z = +e_φ。磁場を切ったときの力積 qΦ/(2πs0) も +e_φ", (-es).cross(ez) == ep)
# ∫φJ dV/c² = ∫ρA dV を、点電荷と小さな円電流の組で数値で確かめる（円電流の中心が原点、半径 c1、z 軸まわり）
c1, dist = 0.3, 1.0
th = np.linspace(0, 2 * math.pi, 2001)[:-1]
loop = np.stack([c1 * np.cos(th), c1 * np.sin(th), 0 * th], 1)
tang = np.stack([-np.sin(th), np.cos(th), 0 * th], 1) * c1 * (2 * math.pi / len(th))
pos = np.array([dist, 0, 0.0])
rr_ = np.linalg.norm(loop - pos, axis=1)
P_phiJ = (tang / rr_[:, None]).sum(0) * MU0 / (4 * math.pi)   # (1/c²)∮φ I dl、q = I = 1（1/(c²ε0) = μ0）
A_at = np.array([0, Aphi(dist, 0, c1) * MU0, 0])
check("発展2 (1/c²)∫φJ dV = ∫ρA dV（点電荷と円電流で数値）", np.allclose(P_phiJ, A_at, rtol=1e-5, atol=1e-15))

# 発展3
R1, R2 = sp.symbols("R1 R2", positive=True)
Lf = sp.integrate(s * (-(eps0 * lam / (2 * sp.pi * eps0 * s) * Bs)) * 2 * sp.pi * s, (s, R, b))
check("発展3 場の角運動量（長さあたり）−λB(b²−a1²)/2", zero(Lf + lam * Bs * (b**2 - R**2) / 2))
Rt3 = sp.Function("R", positive=True)(t)
tau = -lam * sp.diff(Rt3, t) * Bs * Rt3
check("発展3 縮むとき内筒が得る角運動量 λB(a1²−a2²)/2、場の変化は −λB(a1²−a2²)/2",
      zero(tau + sp.diff(lam * Bs * Rt3**2 / 2, t))
      and zero((Lf.subs(R, R2) - Lf.subs(R, R1)) + lam * Bs * (R1**2 - R2**2) / 2))
Lin2 = lam * Bs * R2**2 / 2
Lout = -lam * Bs * b**2 / 2
check("発展3 磁場を切ると内筒に +λBa2²/2、外筒に −λBb²/2。内筒の合計は λBa1²/2 で a2 によらず、全体ははじめの場の値",
      zero(lam * Bs * (R1**2 - R2**2) / 2 + Lin2 - lam * Bs * R1**2 / 2)
      and zero(lam * Bs * R1**2 / 2 + Lout - Lf.subs(R, R1)))

# 発展4
k4 = sp.symbols("k", positive=True)
ser = sum((-1)**m * (k4 * s / 2)**(2 * m) / sp.factorial(m)**2 for m in range(8))
resid = sp.expand(sp.diff(s * sp.diff(ser, s), s) / s + k4**2 * ser)
check("発展4 f = Σ(−1)^m (ωs/2c)^{2m}/(m!)² が (1/s)(s f')' = −(ω/c)² f を満たす（8項まで、残りは最後の項だけ）",
      zero(resid - k4**2 * (-1)**7 * (k4 * s / 2)**14 / sp.factorial(7)**2))


def fy(yv, m=12):
    return sum((-1)**i * yv**i / math.factorial(i)**2 for i in range(m))


check("発展4 y = (ωa/2c)²：f(1.4) = +0.020 > 0、f(1.5) = −0.023 < 0", close(fy(1.4), 0.020, 0.02) and close(fy(1.5), -0.023, 0.02))
check("発展4 m = 6 の項は 3e-5 より小さい（6項で小数第3位まで足りる）",
      1.5**6 / math.factorial(6)**2 < 3e-5 and abs(fy(1.4, 6) - fy(1.4)) < 5e-5 and abs(fy(1.5, 6) - fy(1.5)) < 5e-5)
xl, xh = 2 * math.sqrt(1.4), 2 * math.sqrt(1.5)
j01 = special.jn_zeros(0, 1)[0]
check("発展4 ωa/c は 2.37 と 2.45 のあいだ（本当の値 2.405）", close(xl, 2.37, 0.003) and close(xh, 2.45, 0.003) and xl < j01 < xh)
yi = 1.4 + 0.1 * fy(1.4) / (fy(1.4) - fy(1.5))
check("発展4 比例配分で y = 1.447、ωa/c = 2.41", close(yi, 1.447, 0.001) and close(2 * math.sqrt(yi), 2.41, 0.002))
fr = lambda xv: xv * C / (2 * math.pi * 0.12)
check("発展4 a = 12 cm で 0.94〜0.97 GHz（2.405 なら 0.96 GHz）",
      close(fr(xl), 0.94e9, 0.005) and close(fr(xh), 0.97e9, 0.006) and close(fr(j01), 0.96e9, 0.005))
ue = integrate.quad(lambda u: special.j0(j01 * u)**2 * u, 0, 1)[0]
um = integrate.quad(lambda u: special.j1(j01 * u)**2 * u, 0, 1)[0]
check("発展4 電場だけのときと磁場だけのとき（1/4 周期あと）のエネルギーが等しい", close(ue, um, 1e-9))
check("発展4 0 < ωt < π/2 では S は外向き（E_z > 0、B_φ < 0、e_z×e_φ = −e_s）", special.j1(1.0) > 0 and ez.cross(ep) == -es)

# 発展5
cc = 1 / sp.sqrt(mu0 * eps0)
E5 = -I * t / (4 * sp.pi * eps0 * r**2)
check("発展5 E = −It/(4πε0r²)、J + ε0∂E/∂t = 0 で B = 0", zero(I / (4 * sp.pi * r**2) + eps0 * sp.diff(E5, t)))
ph_in = -I * (t - r / cc) / (4 * sp.pi * eps0 * r)
A_in = mu0 * I / (8 * sp.pi)
A_out = I * t**2 / (8 * sp.pi * eps0 * r**2)
check("発展5 r < ct：φ = −I(t−r/c)/(4πε0r)、A = μ0I/(8π) r̂ が E を表す", zero(-sp.diff(ph_in, r) - E5))
check("発展5 r > ct：φ = 0、A = It²/(8πε0r²) r̂ が E を表す", zero(-sp.diff(A_out, t) - E5))
check("発展5 r = ct で φ も A もつながる", zero(ph_in.subs(t, r / cc)) and zero(A_out.subs(t, r / cc) - A_in))
divr = lambda F: sp.diff(r**2 * F, r) / r**2
check("発展5 両側でローレンツゲージの条件",
      zero(divr(A_in) + mu0 * eps0 * sp.diff(ph_in, t)) and zero(divr(A_out)))
waveA = lambda F: sp.diff(divr(F), r) - mu0 * eps0 * sp.diff(F, t, 2)   # rot A = 0 なので ∇²A = ∇(div A)
check("発展5 両側で ∇²A − (1/c²)∂²A/∂t² = −μ0J、φ は r>0 で波動方程式",
      zero(waveA(A_in) + mu0 * I / (4 * sp.pi * r**2)) and zero(waveA(A_out) + mu0 * I / (4 * sp.pi * r**2))
      and zero(sp.diff(r * ph_in, r, 2) / r - mu0 * eps0 * sp.diff(ph_in, t, 2)))
phC = -I * t / (4 * sp.pi * eps0 * r)
chi_out = -I * t**2 / (8 * sp.pi * eps0 * r)
chi_in = I * r * mu0 / (8 * sp.pi) - I * t / (4 * sp.pi * eps0 * cc)
check("発展5 クーロンゲージ（φ = −It/(4πε0r)、A = 0）から移る χ：r > ct で −It²/(8πε0r)、r < ct で μ0Ir/(8π) − It/(4πε0c)",
      zero(phC - sp.diff(chi_out, t)) and zero(sp.diff(chi_out, r) - A_out)
      and zero(phC - sp.diff(chi_in, t) - ph_in) and zero(sp.diff(chi_in, r) - A_in)
      and zero(chi_out.subs(t, r / cc) - chi_in.subs(t, r / cc)))

# ───────────────────────── 総合 ─────────────────────────
# 総合1
Ee = V / d
I1 = eps0 * V * w / d * v
check("総合1 I = λv = ε0Vwv/d。先頭を通る変位電流 ε0 d(E w vt)/dt も同じ", zero(eps0 * sp.diff(Ee * w * v * t, t) - I1))
check("総合1 ファラデー：E = vB、アンペール-マクスウェル：B = μ0ε0vE → v = 1/√(μ0ε0)",
      sp.solve(sp.Eq(1, mu0 * eps0 * v**2), v) == [1 / sp.sqrt(mu0 * eps0)] and zero(mu0 * I1 / w - mu0 * eps0 * v * Ee))
R0s = math.sqrt(MU0 / EPS0) * 2.0e-3 / 2.0e-2
I12 = 12 / R0s
check("総合1 V/I = (d/w)√(μ0/ε0)。d = 2.0 mm、w = 2.0 cm で 38 Ω、12 V で 0.32 A、3.8 W",
      close(R0s, 38, 0.01) and close(I12, 0.32, 0.01) and close(12 * I12, 3.8, 0.01))
Es = 12 / 2.0e-3
ul = EPS0 * Es**2 * 2.0e-3 * 2.0e-2
check("総合1 電場と磁場のエネルギー密度は等しく、長さあたり ε0E²wd = 1.3e-8 J/m、c をかけると VI",
      close(EPS0 * Es**2 / 2, (Es / C)**2 / (2 * MU0)) and close(ul, 1.3e-8, 0.02) and close(ul * C, 12 * I12))
check("総合1 場の運動量は1秒に VI/c = 1.3e-8 N·s ずつ増える（ε0EB × wd × c）",
      close(EPS0 * Es * (Es / C) * 2.0e-3 * 2.0e-2 * C, 12 * I12 / C) and close(12 * I12 / C, 1.3e-8, 0.02))
E1s, c1s = sp.symbols("E c_1", positive=True)
Ax = -E1s * (t - z / c1s)
check("総合1 φ = 0、A_x = −E(t − z/c)：E_x = E、B_y = ∂A_x/∂z = E/c。div A = 0 で両方のゲージの条件を満たす",
      zero(-sp.diff(Ax, t) - E1s) and zero(sp.diff(Ax, z) - E1s / c1s) and zero(sp.diff(Ax, x)))
ch1 = E1s * x * (t - z / c1s)
check("総合1 χ = Ex(t − z/c) で φ' = −Ex、A' = (0, 0, −Ex/c) = (0, 0, φ'/c)",
      zero(-sp.diff(ch1, t) + E1s * x) and zero(Ax + sp.diff(ch1, x)) and zero(sp.diff(ch1, z) + E1s * x / c1s)
      and zero(-sp.diff(-E1s * x / c1s, x) - E1s / c1s))
check("総合1 長さ 3.0 m の先頭が着くまで 10 ns", close(3.0 / C, 10e-9, 0.01))

# 総合2
rk = sp.sqrt(x**2 + y**2 + (z - v * t)**2)
rvec = sp.Matrix([x, y, z - v * t])
Eo = q / (4 * sp.pi * eps0) * rvec / rk**3
vv = v * ez
Bo = mu0 * eps0 * vv.cross(Eo)
check("総合2 B = v×E/c²：外で rot B = μ0ε0∂E/∂t、div B = 0（ちょうど）",
      vzero(rot(Bo) - mu0 * eps0 * sp.diff(Eo, t)) and zero(div(Bo)))
So = Eo.cross(Bo) / mu0
check("総合2 S = ε0[E²v − (E·v)E]、v の1次まで ∂u/∂t + div S = 0（u = ε0E²/2）",
      vzero(So - eps0 * ((Eo.T * Eo)[0] * vv - (Eo.T * vv)[0] * Eo)) and zero(sp.diff(eps0 * (Eo.T * Eo)[0] / 2, t) + div(So)))
thv = sp.symbols("theta", positive=True)
Er = q / (4 * sp.pi * eps0 * r**2)
U0 = q**2 / (8 * sp.pi * eps0 * a)
dV = 2 * sp.pi * r**2 * sp.sin(thv)
Pz = sp.integrate(sp.integrate(eps0 * mu0 * eps0 * Er**2 * v * (1 - sp.cos(thv)**2) * dV, (thv, 0, sp.pi)), (r, a, sp.oo))
check("総合2 場の運動量 P = μ0q²v/(6πa) = (4/3)(U/c²)v、U = q²/(8πε0a)",
      zero(Pz - mu0 * q**2 * v / (6 * sp.pi * a)) and zero(Pz - sp.Rational(4, 3) * U0 * mu0 * eps0 * v))
Um = sp.integrate(sp.integrate((mu0 * eps0 * v * Er * sp.sin(thv))**2 / (2 * mu0) * dV, (thv, 0, sp.pi)), (r, a, sp.oo))
check("総合2 磁場のエネルギー = (1/2)m'v²、m' = μ0q²/(6πa) で、P = m'v と同じ m'", zero(Um - mu0 * q**2 / (12 * sp.pi * a) * v**2))
mp = MU0 * 1e-12 / (6 * math.pi * 0.10)
check("総合2 q = 1.0 μC、a = 10 cm で m' = 6.7e-19 kg、表面の電場 9.0e5 V/m",
      close(mp, 6.7e-19, 0.01) and close(1e-6 / (4 * math.pi * EPS0 * 0.01), 9.0e5, 0.01))
ae = MU0 * (1.602e-19)**2 / (6 * math.pi * 9.11e-31)
check("総合2 m' が電子の質量になる半径 1.9e-15 m", close(ae, 1.9e-15, 0.02))
phiS = q / (4 * sp.pi * eps0 * rk)
check("総合2 A = φv/c²、φ はローレンツゲージの条件を満たし（外でちょうど）、rot A = B",
      zero(mu0 * eps0 * v * sp.diff(phiS, z) + mu0 * eps0 * sp.diff(phiS, t)) and vzero(rot(mu0 * eps0 * phiS * vv) - Bo))
# クーロンゲージの A（球の中と表面）
kk = mu0 * q * v / (8 * sp.pi)
ct = z / rr
chi_o = (-kk + kk * a**2 / (3 * rr**2)) * ct
chi_i = -2 * kk / (3 * a) * z
AL_o = sp.Matrix([0, 0, 2 * kk / rr])
check("総合2 クーロンゲージへ移る χ：外で ∇²χ = −div A、中で ∇²χ = 0、表面で χ と ∂χ/∂r がつながる",
      zero(lap(chi_o) + div(AL_o)) and zero(lap(chi_i))
      and zero((-kk + kk / 3) + 2 * kk / 3) and zero(-2 * kk / (3 * a) + 2 * kk / (3 * a)))
check("総合2 球の中と表面で A_C = μ0qv/(6πa) e_z、q A_C = P", zero(2 * kk / a - 2 * kk / (3 * a) - mu0 * q * v / (6 * sp.pi * a))
      and zero(q * mu0 * q * v / (6 * sp.pi * a) - Pz))

# ───────────────────────── 読み物 ─────────────────────────
check("読み物 1/√(μ0ε0) = 3.00e8 m/s", close(C, 3.00e8, 0.002))
check("読み物 1 T と 1.0e6 V/m の場の運動量は 1 m³ あたり 8.9e-6 N·s（1 mg の物体が 8.9 m/s で動くときと同じ）",
      close(EPS0 * 1e6, 8.9e-6, 0.01) and close(1e-6 * 8.9, 8.9e-6))
check("読み物 銅の導線の中の変位電流と電流の比（50 Hz）4.6e-17", close(EPS0 * 2 * math.pi * 50 / 6.0e7, 4.6e-17, 0.01))
check("読み物 3.0 V・0.50 A の電球へ流れ込むエネルギーは 1.5 W", close(3.0 * 0.50, 1.5))
check("読み物 ため池：3 m³/s が流れ込み、面積 6000 m² の水面は1秒に 0.5 mm 上がる", close(3.0 / 6000 * 1e3, 0.5))
Exa = sp.symbols("E_a", positive=True)
check("読み物 一様な電場の2つの書き方：φ = −Ex・A = 0 と φ = 0・A = −Et（χ = −Ext）",
      zero(-sp.diff(-Exa * x, x) - Exa) and zero(-sp.diff(-Exa * t, t) - Exa)
      and zero(sp.diff(-Exa * x * t, x) + Exa * t) and zero(-Exa * x - sp.diff(-Exa * x * t, t)))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
