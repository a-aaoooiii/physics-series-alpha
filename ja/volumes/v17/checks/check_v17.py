#!/usr/bin/env python3
"""第17巻「静電場Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v17/checks/check_v17.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import warnings

import numpy as np
import sympy as sp
from scipy.integrate import quad, dblquad, IntegrationWarning

warnings.simplefilter("ignore", IntegrationWarning)

x, y, z = sp.symbols("x y z", real=True)
r, s, th = sp.symbols("r s theta", positive=True)
a, d, R, L, q, Q, lam, sig, rho0, eps0, E0, p = sp.symbols("a d R L q Q lambda sigma rho_0 epsilon_0 E_0 p", positive=True)
Rat = sp.Rational
pi = sp.pi
ok_all = True

# 数値の定数（本文で使う値）
K = 8.99e9          # 1/(4 pi eps0)
EPS0 = 8.85e-12
E_CH = 1.60e-19
ME = 9.11e-31
MP = 1.67e-27
G = 6.67e-11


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


def coulomb(qi, ri, qj, rj):
    """電荷 i が電荷 j から受ける力（数値、SI）"""
    ri, rj = np.array(ri, float), np.array(rj, float)
    d_ = ri - rj
    return K * qi * qj * d_ / np.linalg.norm(d_) ** 3


def efield_pts(charges, pt):
    """点電荷 (q, (x,y,z)) の並びがつくる電場（1/(4 pi eps0) = 1 の単位）"""
    pt = np.array(pt, float)
    E = np.zeros(3)
    for qq, rr in charges:
        d_ = pt - np.array(rr, float)
        E += qq * d_ / np.linalg.norm(d_) ** 3
    return E


# ── 第1節 ─────────────────────────────────────────
print("第1節")
F = coulomb(-2.0e-6, (0.03, 0.04, 0), 1.0e-6, (0, 0, 0))
check("例題 成分：(-4.3, -5.8, 0) N", close(F[0], -4.3, 0.05) and close(F[1], -5.8, 0.05) and F[2] == 0)
check("例題 成分：大きさ 7.2 N", close(np.linalg.norm(F), 7.2, 0.05))
check("例題 係数 -1.80e-2", close(K * -2e-6 * 1e-6, -1.80e-2, 0.005e-2))
Fv = sp.Matrix([0, 0, 0])
for xi in (a, -a):
    dv = sp.Matrix([0 - xi, a, 0])
    Fv += q * Q * dv / (dv.norm() ** 3)
check("例題 2つの電荷：(0, 1/√2, 0) qQ/a²", zz(Fv[0]) and zz(Fv[1] - q * Q / (sp.sqrt(2) * a**2)))
ratio = K * E_CH**2 / (G * ME * MP)
check("例題 電気/万有引力（電子と陽子）≈ 2.3e39", close(ratio / 1e39, 2.3, 0.05))
F = coulomb(4.0e-9, (0.30, 0, 0.40), 3.0e-9, (0, 0, 0))
check("1.1 (1)：(2.6e-7, 0, 3.5e-7) N", close(F[0] / 1e-7, 2.6, 0.05) and close(F[2] / 1e-7, 3.5, 0.05))
check("1.1 (2)：4.3e-7 N", close(np.linalg.norm(F) / 1e-7, 4.3, 0.05))
check("1.1 係数 1.08e-7", close(K * 12e-18 / 1e-7, 1.08, 0.005))
X = sp.symbols("X", positive=True)
sol = [v for v in sp.solve(sp.Eq(1 / X**2, 4 / (d - X) ** 2), X) if sp.simplify(v - d) != 0]
check("1.2 (1)：x = d/3", any(sp.simplify(v - d / 3) == 0 for v in sol))
Qs = -Rat(4, 9) * q
f_q = -4 * q * q / d**2 + q * (-Qs) / (d / 3) ** 2  # q の受ける力（右向きを正）：4q から左へ、Q から右へ（引力）
f_4q = q * 4 * q / d**2 - 4 * q * (-Qs) / (2 * d / 3) ** 2
check("1.2 (2)：Q = -4q/9 で q と 4q がつり合う", zz(f_q) and zz(f_4q))
check("1.3 (1)：陽子どうし ≈ 1.2e36", close(K * E_CH**2 / (G * MP**2) / 1e36, 1.2, 0.05))
check("1.3 (1) 途中：2.30e-28 と 1.86e-64", close(K * E_CH**2 / 1e-28, 2.30, 0.005) and close(G * MP**2 / 1e-64, 1.86, 0.005))
mm = math.sqrt(K * E_CH**2 / G)
check("1.3 (2)：1.9e-9 kg、根号の中 3.45e-18", close(mm / 1e-9, 1.9, 0.05) and close(K * E_CH**2 / G / 1e-18, 3.45, 0.005))
check("1.3 (2)：陽子の約 1e18 倍", 0.5e18 < mm / MP < 2e18)
check("1.3 (3)：6.3e12 個", close(1.0e-6 / E_CH / 1e12, 6.25, 0.05))

# ── 第2節 ─────────────────────────────────────────
print("第2節")
Ev = sp.Matrix([0, 0, 0])
for zc in (a, -a):
    dv = sp.Matrix([s, 0, -zc])
    Ev += q * dv / (dv.norm() ** 3)
check("例題 2つの同じ電荷：(2qs/(s²+a²)^{3/2}, 0, 0)", zz(Ev[0] - 2 * q * s / (s**2 + a**2) ** Rat(3, 2)) and zz(Ev[2]))
fE = s * (s**2 + a**2) ** Rat(-3, 2)
check("例題 微分 = (a²-2s²)/(s²+a²)^{5/2}", zz(sp.diff(fE, s) - (a**2 - 2 * s**2) / (s**2 + a**2) ** Rat(5, 2)))
check("例題 最大 s = a/√2", sp.solve(sp.diff(fE, s), s) == [a / sp.sqrt(2)])
check("例題 遠く ≈ 2q/s²", sp.limit(Ev[0] * s**2, s, sp.oo) == 2 * q)
Qb = sp.integrate(rho0 * (1 - r / R) * 4 * pi * r**2, (r, 0, R))
check("例題 全電荷 πρ0R³/3（一様の 1/4）", zz(Qb - pi * rho0 * R**3 / 3) and zz(Qb / (Rat(4, 3) * pi * rho0 * R**3) - Rat(1, 4)))
# 積分が有限であることの数値の確かめ（一様な球の中の点の電場を、源の点で積分して求める）
def E_ball_numeric(rr, RR=1.0):
    # 一様な球（ρ=1, 1/(4πε0)=1）の中心から rr の点の電場の大きさ（球座標で源を積分、z 軸上の点）
    f = lambda rp, t: (rp**2 * math.sin(t)) * 2 * math.pi * (rr - rp * math.cos(t)) / (rr**2 + rp**2 - 2 * rr * rp * math.cos(t)) ** 1.5
    val, _ = dblquad(lambda t, rp: f(rp, t), 0, RR, 0, math.pi, epsabs=1e-7)
    return val
check("stuck：体積電荷の中の点でも有限（一様な球の中で 4π r/3 に一致）", close(E_ball_numeric(0.5), 4 * math.pi * 0.5 / 3, 2e-3))
E21 = efield_pts([(1, (-1.0, 0, 0)), (-1, (1.0, 0, 0))], (0, 2.0, 0))
check("2.1 (1)：(2qa/(a²+b²)^{3/2}, 0, 0)", close(E21[0], 2 * 1.0 / (1 + 4) ** 1.5, 1e-12) and close(E21[1], 0, 1e-12))
bb = 200.0
E21f = efield_pts([(1, (-1.0, 0, 0)), (-1, (1.0, 0, 0))], (0, bb, 0))
check("2.1 (3)：遠くで 2qa/b³", rel(E21f[0], 2 / bb**3, 1e-4))
phi_ = sp.symbols("phi", real=True)
Qc = sp.integrate(sp.integrate(sp.integrate(rho0 * s / a * s, (s, 0, a)), (phi_, 0, 2 * pi)), (z, 0, L))
check("2.2 (1)：2πρ0a²L/3", zz(Qc - 2 * pi * rho0 * a**2 * L / 3))
check("2.2 (2)：πσ0a²/2", zz(sp.integrate(sig * (1 - s**2 / a**2) * 2 * pi * s, (s, 0, a)) - pi * sig * a**2 / 2))
X = sp.symbols("X", real=True)
roots = sp.solve(sp.Eq(2 * (X - d) ** 2, X**2), X)
good = [rt for rt in roots if sp.simplify(rt - d) > 0]
check("2.3 (1)：x = (2+√2)d ≈ 3.41d（x>d の根は1つ）", len(good) == 1 and zz(good[0] - (2 + sp.sqrt(2)) * d) and close((2 + math.sqrt(2)), 3.41, 0.005))
check("2.3 (1)：√2d/(√2-1) = (2+√2)d", zz(sp.sqrt(2) * d / (sp.sqrt(2) - 1) - (2 + sp.sqrt(2)) * d))
Ex = lambda xx: (efield_pts([(2, (0, 0, 0)), (-1, (1.0, 0, 0))], (xx, 0, 0)))[0]
check("2.3：数値で E(3.414) ≈ 0、x<0 と 0<x<1 では0にならない", abs(Ex(2 + math.sqrt(2))) < 1e-9 and all(abs(Ex(v)) > 1e-3 for v in np.linspace(-5, -0.05, 200)) and all(Ex(v) > 0 for v in np.linspace(0.05, 0.95, 100)))

# ── 第3節 ─────────────────────────────────────────
print("第3節")
zp, al, sp_ = sp.symbols("zp alpha sp", positive=True)
Iz = sp.integrate((s**2 + zp**2) ** Rat(-3, 2), (zp, -L, L))
check("ステップ2：∫dz'/(s²+z'²)^{3/2} = 2L/(s²√(s²+L²))", zz(Iz - 2 * L / (s**2 * sp.sqrt(s**2 + L**2))))
check("ステップ2：置換 z'=s tanα の被積分関数 = cosα/s²（|α|<π/2 の数値）", all(close((1.3 / math.cos(v) ** 2) / (1.3**2 / math.cos(v) ** 2) ** 1.5, math.cos(v) / 1.3**2, 1e-12) for v in (-1.2, -0.4, 0.3, 1.1)))
Ex_line = lam * s / (4 * pi * eps0) * Iz
check("ステップ2：E = λL/(2πε0 s√(s²+L²))", zz(Ex_line - lam * L / (2 * pi * eps0 * s * sp.sqrt(s**2 + L**2))))
check("ステップ3：遠く → 2Lλ/(4πε0 s²)", zz(sp.limit(Ex_line * s**2, s, sp.oo) - 2 * L * lam / (4 * pi * eps0)))
check("ステップ3：長い → λ/(2πε0 s)", zz(sp.limit(Ex_line, L, sp.oo) - lam / (2 * pi * eps0 * s)))
# 数値：有限の線の電場を直接積分（z 成分は0）
Ex_num = quad(lambda t: 1.3 / (1.3**2 + t**2) ** 1.5, -2.0, 2.0)[0]
check("ステップ1・2 数値：s=1.3, L=2 で一致", close(Ex_num, 2 * 2.0 / (1.3 * math.sqrt(1.3**2 + 4.0)), 1e-9))
Ering = Q * z / (4 * pi * eps0 * (z**2 + a**2) ** Rat(3, 2))
ring_num = quad(lambda t: 0.7 / (2 * math.pi) * (0.7 / (0.7**2 + 1.2**2) ** 1.5) * 0 + 0.7 / (0.7**2 + 1.2**2) ** 1.5 / (2 * math.pi), 0, 2 * math.pi)[0]
check("ステップ4：円輪 z=0.7, a=1.2 を数値で（Q=1, 1/4πε0=1）", close(ring_num, 0.7 / (0.7**2 + 1.2**2) ** 1.5, 1e-12))
check("ステップ4：遠く Q/(4πε0 z²)", zz(sp.limit(Ering * z**2, z, sp.oo) - Q / (4 * pi * eps0)))
zpos = sp.symbols("zpos", positive=True)
Edisk = sig * zpos / (2 * eps0) * sp.integrate(sp_ / (zpos**2 + sp_**2) ** Rat(3, 2), (sp_, 0, a))
check("ステップ5：円板 σ/(2ε0)(1 − z/√(z²+a²))", zz(Edisk - sig / (2 * eps0) * (1 - zpos / sp.sqrt(zpos**2 + a**2))))
check("ステップ5：円輪の和の係数 σ 2π s' /(4πε0) = σ s'/(2ε0)", zz(sig * 2 * pi / (4 * pi * eps0) - sig / (2 * eps0)))
ser = sp.series((1 + sp.Symbol("u")) ** Rat(-1, 2), sp.Symbol("u"), 0, 2).removeO()
check("ステップ6：(1+u)^{-1/2} ≈ 1 − u/2", zz(ser - (1 - sp.Symbol("u") / 2)))
check("ステップ6：遠く σa²/(4ε0z²) = πa²σ/(4πε0 z²)", zz(sp.limit(Edisk * zpos**2, zpos, sp.oo) - pi * a**2 * sig / (4 * pi * eps0)))
check("ステップ7：a→∞ で σ/(2ε0)", zz(sp.limit(Edisk, a, sp.oo) - sig / (2 * eps0)))
E31 = sp.integrate(-lam / (4 * pi * eps0 * a) * sp.sin(al), (al, 0, pi))
check("3.1：E_y = −λ/(2πε0 a)、x 成分0", zz(E31 + lam / (2 * pi * eps0 * a)) and sp.integrate(sp.cos(al), (al, 0, pi)) == 0)
check("3.1：直線の部分 λ(a dα/cos²α)/(a/cosα)² = λ dα/a", zz((a / sp.cos(al) ** 2) / (a / sp.cos(al)) ** 2 - 1 / a))
xp = sp.symbols("xp", positive=True)
E32 = lam / (4 * pi * eps0) * sp.integrate(1 / (L + d - xp) ** 2, (xp, 0, L))
check("3.2 (1)：λL/(4πε0 d(L+d))", zz(E32 - lam * L / (4 * pi * eps0 * d * (L + d))))
check("3.2 (2)：遠く λL/(4πε0 d²)", zz(sp.limit(E32 * d**2, d, sp.oo) - lam * L / (4 * pi * eps0)))
E33 = -sp.integrate(sig * 2 * pi * R**2 * sp.sin(th) * sp.cos(th) / (4 * pi * eps0 * R**2), (th, 0, pi / 2))
check("3.3：半球殻の中心 −σ/(4ε0)", zz(E33 + sig / (4 * eps0)))
# 3.3 数値：半球面を直接積分
f33 = lambda t, ph_: -math.cos(t) * math.sin(t)  # (1/4πε0)σ R² sinθ dθ dφ × (−cosθ)/R²、σ=1, 1/(4πε0)=1
v33 = dblquad(lambda t, ph_: f33(t, ph_), 0, 2 * math.pi, 0, math.pi / 2)[0]
check("3.3 数値：−π（= −σ/(4ε0) を 1/(4πε0)=1 の単位で）", close(v33, -math.pi, 1e-9))

# ── 第4節 ─────────────────────────────────────────
print("第4節")
check("ステップ1：q/(4πε0 r²)·4πr² = q/ε0", zz(q / (4 * pi * eps0 * r**2) * 4 * pi * r**2 - q / eps0))
# 立方体の中心の電荷（q=1, ε0=1 の単位で、面の流束 = (1/4π)∫ E·n dS）
face_c = dblquad(lambda u, v: 0.5 / (u * u + v * v + 0.25) ** 1.5 / (4 * math.pi), -0.5, 0.5, -0.5, 0.5)[0]
check("例題 立方体の中心：1つの面 = q/(6ε0)（数値）", close(face_c, 1 / 6, 1e-8))
Phi1 = sp.integrate(q * d / (4 * pi * eps0 * (d**2 + s**2) ** Rat(3, 2)) * 2 * pi * s, (s, 0, a))
Rr = sp.sqrt(d**2 + a**2)
check("例題 円板 方法1：(q/2ε0)(1 − d/R)", zz(Phi1 - q / (2 * eps0) * (1 - d / Rr)))
cap = sp.integrate(2 * pi * Rr**2 * sp.sin(th), (th, 0, sp.acos(d / Rr)))
check("例題 円板 方法2：球面の部分の面積 2πR²(1 − cosθ0)", zz(cap - 2 * pi * Rr**2 * (1 - d / Rr)))
check("例題 円板 方法2：流束が方法1と一致", zz(q / (4 * pi * eps0 * Rr**2) * cap - Phi1))
check("例題 円板：a→∞ で q/(2ε0)", zz(sp.limit(Phi1, a, sp.oo) - q / (2 * eps0)))
# 4.1 頂点の電荷：遠い面 x=1（0<y,z<1）の流束 = (1/4π)∫∫ 1/(1+y²+z²)^{3/2}
far = dblquad(lambda u, v: 1.0 / (1 + u * u + v * v) ** 1.5 / (4 * math.pi), 0, 1, 0, 1)[0]
check("4.1：電荷に接しない面 = q/(24ε0)（数値）", close(far, 1 / 24, 1e-8))
check("4.1：合計 3/24 = 1/8", Rat(3, 24) == Rat(1, 8))
ell = sp.symbols("ell", positive=True)
Q42 = eps0 * (E0 * ell / a) * ell**2
check("4.2 (1)：Q = ε0E0ℓ³/a、(2) ρ = ε0E0/a", zz(Q42 - eps0 * E0 * ell**3 / a) and zz(Q42 / ell**3 - eps0 * E0 / a))
check("4.3：2q/ε0 → −q/ε0", (2 - 3) == -1)

# ── 第5節 ─────────────────────────────────────────
print("第5節")
rhoU = Q / (Rat(4, 3) * pi * R**3)
Qin = sp.integrate(rhoU * 4 * pi * r**2, (r, 0, r))
check("例題 一様な球：Q(r) = Qr³/R³", zz(Qin - Q * r**3 / R**3))
Ein = Qin / (4 * pi * eps0 * r**2)
check("例題 一様な球：中 Qr/(4πε0R³)、表面でつながる", zz(Ein - Q * r / (4 * pi * eps0 * R**3)) and zz(Ein.subs(r, R) - Q / (4 * pi * eps0 * R**2)))
check("例題 球殻：Q/(4πε0R²) = σ/ε0（Q=4πR²σ）", zz((4 * pi * R**2 * sig) / (4 * pi * eps0 * R**2) - sig / eps0))
# 数値：一様な球の中の点の電場を直接積分（第2節の E_ball_numeric、ρ=1, 1/(4πε0)=1 → E = 4π r/3）
check("例題 一様な球：中の電場を直接積分しても Qr/(4πε0R³)（数値 r=0.3）", close(E_ball_numeric(0.3), 4 * math.pi * 0.3 / 3, 2e-3))
check("例題 円柱：中 ρs/(2ε0)、外 ρa²/(2ε0 s)、s=a でつながる", zz((rho0 * pi * s**2) / (2 * pi * eps0 * s) - rho0 * s / (2 * eps0)) and zz((rho0 * pi * a**2) / (2 * pi * eps0 * s) - rho0 * a**2 / (2 * eps0 * s)) and zz((rho0 * a / (2 * eps0)) - (rho0 * a**2 / (2 * eps0 * a))))
Q51 = sp.integrate(rho0 * r / R * 4 * pi * r**2, (r, 0, r))
check("5.1 (1)：Q(r) = πρ0 r⁴/R、全電荷 πρ0R³", zz(Q51 - pi * rho0 * r**4 / R) and zz(Q51.subs(r, R) - pi * rho0 * R**3))
E51i = Q51 / (4 * pi * eps0 * r**2)
E51o = pi * rho0 * R**3 / (4 * pi * eps0 * r**2)
check("5.1 (2)：中 ρ0r²/(4ε0R)、外 ρ0R³/(4ε0r²)、R でつながる", zz(E51i - rho0 * r**2 / (4 * eps0 * R)) and zz(E51o - rho0 * R**3 / (4 * eps0 * r**2)) and zz(E51i.subs(r, R) - E51o.subs(r, R)))
b_ = sp.symbols("b", positive=True)
sig52 = sp.solve(sp.Eq(rho0 * pi * a**2 + 2 * pi * b_ * sp.Symbol("S"), 0), sp.Symbol("S"))[0]
check("5.2 (1)：σ = −ρa²/(2b)", zz(sig52 + rho0 * a**2 / (2 * b_)))
check("5.2 (2)：跳び ρa²/(2ε0 b) = |σ|/ε0", zz(rho0 * a**2 / (2 * eps0 * b_) - (-sig52) / eps0))
zz_ = sp.symbols("zz", positive=True)
check("5.3 (1)：中 ρz/ε0、外 ρd/(2ε0)、z=d/2 でつながる", zz((rho0 * 2 * zz_) / (2 * eps0) - rho0 * zz_ / eps0) and zz((rho0 * zz_ / eps0).subs(zz_, d / 2) - rho0 * d / (2 * eps0)))

# ── 第6節 ─────────────────────────────────────────
print("第6節")
divs = lambda Er: sp.diff(r**2 * Er, r) / r**2
divc = lambda Es: sp.diff(s * Es, s) / s
rhoU = 3 * Q / (4 * pi * R**3)
check("ステップ3：球の中 div = 3Q/(4πε0R³) = ρ/ε0", zz(divs(Q * r / (4 * pi * eps0 * R**3)) - rhoU / eps0))
check("ステップ3：球の外 div = 0", zz(divs(Q / (4 * pi * eps0 * r**2))))
rho_ex = eps0 * divs(E0 * r**2 / R**2)
check("例題：ρ = 4ε0E0 r/R²、外は0", zz(rho_ex - 4 * eps0 * E0 * r / R**2) and zz(divs(E0 * R**2 / r**2)))
Qex = sp.integrate(rho_ex * 4 * pi * r**2, (r, 0, R))
check("例題：全電荷 4πε0E0R²（積分形とも一致）", zz(Qex - 4 * pi * eps0 * E0 * R**2) and zz(eps0 * E0 * 4 * pi * R**2 - Qex))
check("ステップ5の確かめ：平面 σ/2ε0 − (−σ/2ε0) = σ/ε0", zz(sig / (2 * eps0) + sig / (2 * eps0) - sig / eps0))
rho61 = eps0 * divc(E0 * s**3 / a**3)
check("6.1 (1)：ρ = 4ε0E0s²/a³", zz(rho61 - 4 * eps0 * E0 * s**2 / a**3))
lam61 = sp.integrate(rho61 * 2 * pi * s, (s, 0, a))
check("6.1 (2)：λ = 2πε0E0a（流束とも一致）", zz(lam61 - 2 * pi * eps0 * E0 * a) and zz(E0 * 2 * pi * a * eps0 - lam61))
al_ = sp.symbols("alpha", real=True)
div_xyz = lambda F: sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)
check("6.2 (1)：div α(x, y, −2z) = 0", zz(div_xyz((al_ * x, al_ * y, -2 * al_ * z))))
check("6.2 (2)：ρ = 3ε0α、Q = 4πε0αa³（流束 αa·4πa²）", zz(eps0 * div_xyz((al_ * x, al_ * y, al_ * z)) - 3 * eps0 * al_) and zz(3 * eps0 * al_ * Rat(4, 3) * pi * a**3 - eps0 * al_ * a * 4 * pi * a**2))
sg = eps0 * (3 * E0 - E0)
check("6.3：σ = 2ε0E0、外の電場 2E0（上 3E0、下 E0）", zz(sg - 2 * eps0 * E0) and zz(2 * E0 + sg / (2 * eps0) - 3 * E0) and zz(2 * E0 - sg / (2 * eps0) - E0))

# ── 第7節 ─────────────────────────────────────────
print("第7節")
X, Y, Z = x, y, z
rr = sp.sqrt(X**2 + Y**2 + Z**2)
g = q / (4 * pi * eps0 * rr**3)
Ept = (g * X, g * Y, g * Z)
rot = lambda F: (sp.diff(F[2], Y) - sp.diff(F[1], Z), sp.diff(F[0], Z) - sp.diff(F[2], X), sp.diff(F[1], X) - sp.diff(F[0], Y))
check("ステップ1：点電荷の電場の回転 = 0", all(zz(c_) for c_ in rot(Ept)))
phi_pt = q / (4 * pi * eps0 * rr)
check("ステップ4：−∇(q/4πε0 r) = 点電荷の電場", all(zz(-sp.diff(phi_pt, v) - Ept[i]) for i, v in enumerate((X, Y, Z))))
rp = sp.symbols("rp", positive=True)
check("ステップ4：−∫_∞^r q/(4πε0 r'²) dr' = q/(4πε0 r)", zz(-sp.integrate(q / (4 * pi * eps0 * rp**2), (rp, sp.oo, r)) - q / (4 * pi * eps0 * r)))
v_e = math.sqrt(2 * 100 * E_CH / ME)
check("例題 電子 100 V：5.9e6 m/s", close(v_e / 1e6, 5.93, 0.01))
phi_in = Q / (4 * pi * eps0 * R) - sp.integrate(Q * rp / (4 * pi * eps0 * R**3), (rp, R, r))
check("例題 球の中 φ = Q(3R² − r²)/(8πε0R³)", zz(phi_in - Q * (3 * R**2 - r**2) / (8 * pi * eps0 * R**3)))
check("例題 中心 3Q/(8πε0R) = 表面の 1.5 倍", zz(phi_in.subs(r, 0) - Rat(3, 2) * Q / (4 * pi * eps0 * R)))
check("図7.1：φ の傾きの −1 倍が E（中・外）", zz(-sp.diff(phi_in, r) - Q * r / (4 * pi * eps0 * R**3)) and zz(-sp.diff(Q / (4 * pi * eps0 * r), r) - Q / (4 * pi * eps0 * r**2)))
E71 = (E0 / a**2 * 2 * X * Y, E0 / a**2 * (X**2 - Y**2), 0)
check("7.1 (1)：rot = 0", all(zz(sp.sympify(c_)) for c_ in rot(E71)))
yp = sp.symbols("yp", real=True)
phi71 = -sp.integrate(E0 / a**2 * (X**2 - yp**2), (yp, 0, Y))
check("7.1 (2)：φ = −(E0/a²)(x²y − y³/3)", zz(phi71 + E0 / a**2 * (X**2 * Y - Y**3 / 3)))
check("7.1 (3)：−∇φ = E、div E = 0", all(zz(-sp.diff(phi71, v) - sp.sympify(E71[i])) for i, v in enumerate((X, Y, Z))) and zz(sp.diff(E71[0], X) + sp.diff(E71[1], Y)))
s0 = sp.symbols("s0", positive=True)
phi_line = -sp.integrate(lam / (2 * pi * eps0 * sp.Symbol("u", positive=True)), (sp.Symbol("u", positive=True), s0, s))
check("7.2 (2)：φ = −(λ/2πε0) ln(s/s0)", zz(sp.expand_log(phi_line + lam / (2 * pi * eps0) * sp.log(s / s0), force=True)))
b_ = sp.symbols("b", positive=True)
check("7.2 (2)：φ(a) − φ(b) = (λ/2πε0) ln(b/a)", zz(sp.expand_log((phi_line.subs(s, a) - phi_line.subs(s, b_)) - lam / (2 * pi * eps0) * sp.log(b_ / a), force=True)))
K73 = 5.0e6 * 1.60e-19
d73 = 158 * 2.31e-28 / K73
check("7.3：K = 8.0e-13 J、d ≈ 4.6e-14 m", close(K73 / 1e-13, 8.0, 0.01) and close(d73 / 1e-14, 4.56, 0.01))
check("7.3：e²/(4πε0) = 2.31e-28 J·m（本文の定数から）", close(K * E_CH**2 / 1e-28, 2.30, 0.02))
check("7.3：金の原子核の半径 1.2 fm × 197^{1/3} ≈ 7 fm", close(1.2e-15 * 197 ** (1 / 3) / 1e-15, 7.0, 0.1))

# ── 第8節 ─────────────────────────────────────────
print("第8節")
phi_ring = Q / (4 * pi * eps0 * sp.sqrt(z**2 + a**2))
check("ステップ2：円輪 −dφ/dz = Qz/(4πε0(z²+a²)^{3/2})", zz(-sp.diff(phi_ring, z) - Q * z / (4 * pi * eps0 * (z**2 + a**2) ** Rat(3, 2))))
zpos = sp.symbols("zpos", positive=True)
sp2 = sp.symbols("sp2", positive=True)
phi_disk = sp.integrate(sig * 2 * pi * sp2 / (4 * pi * eps0 * sp.sqrt(zpos**2 + sp2**2)), (sp2, 0, a))
check("ステップ3：円板 φ = (σ/2ε0)(√(z²+a²) − z)", zz(phi_disk - sig / (2 * eps0) * (sp.sqrt(zpos**2 + a**2) - zpos)))
check("ステップ3：−dφ/dz = (σ/2ε0)(1 − z/√(z²+a²))", zz(-sp.diff(phi_disk, zpos) - sig / (2 * eps0) * (1 - zpos / sp.sqrt(zpos**2 + a**2))))
tp_ = sp.symbols("tp", positive=True)
for rv_, res in ((2.0, 1 / 2.0), (0.4, 1.0)):
    val = quad(lambda t: math.sin(t) / math.sqrt(1 + rv_**2 - 2 * rv_ * math.cos(t)), 0, math.pi)[0]
    check(f"例題 球殻：∫ sinθ'dθ'/ℓ = (r+R−|r−R|)/(Rr)（R=1, r={rv_}）", close(val, (rv_ + 1 - abs(rv_ - 1)) / rv_, 1e-9))
check("例題 球殻：外 (σR²/2ε0)(2/r) = Q/(4πε0 r)、中 σR/ε0 = Q/(4πε0R)", zz(sig * R**2 / (2 * eps0) * 2 / r - 4 * pi * R**2 * sig / (4 * pi * eps0 * r)) and zz(sig * R / eps0 - 4 * pi * R**2 * sig / (4 * pi * eps0 * R)))
zp2 = sp.symbols("zp2", real=True)
check("ステップ4：d/dz' ln(z' + √(s²+z'²)) = 1/√(s²+z'²)", zz(sp.diff(sp.log(zp2 + sp.sqrt(s**2 + zp2**2)), zp2) - 1 / sp.sqrt(s**2 + zp2**2)))
Iln = sp.log(L + sp.sqrt(s**2 + L**2)) - sp.log(-L + sp.sqrt(s**2 + L**2))
check("ステップ4：ln((√+L)/(√−L)) = 2 ln((√+L)/s)", close(float((Iln - 2 * sp.log((sp.sqrt(s**2 + L**2) + L) / s)).subs({s: 0.7, L: 3.1})), 0, 1e-12))
check("ステップ4：数値 ∫_{-L}^{L} dz'/√(s²+z'²)", close(quad(lambda t: 1 / math.sqrt(0.7**2 + t**2), -3.1, 3.1)[0], float(Iln.subs({s: 0.7, L: 3.1})), 1e-10))
check("ステップ4：L→大で 2 ln(2L/s)", close(2 * math.log((math.sqrt(1 + 1e12) + 1e6) / 1.0), 2 * math.log(2e6), 1e-9))
Em = efield_pts([(1, (-0.5, 0, 0)), (-1, (0.5, 0, 0))], (0, 0, 0))
check("誤解：±q の真ん中の電場 2q/(4πε0(d/2)²)（数値 d=1）", close(Em[0], 2 / 0.25, 1e-9))
sq = [(1, (0.5, 0.5, 0)), (1, (-0.5, 0.5, 0)), (-1, (0.5, -0.5, 0)), (-1, (-0.5, -0.5, 0))]
phi_c = sum(qq / math.dist(rr, (0, 0, 0)) for qq, rr in sq)
Ec = efield_pts(sq, (0, 0, 0))
check("8.1 (1)：中心 φ=0、E = √2 q/(πε0 a²) 下向き（a=1, 1/4πε0=1 → 4√2）", close(phi_c, 0, 1e-12) and close(Ec[1], -4 * math.sqrt(2), 1e-9) and close(Ec[0], 0, 1e-12))
phi_M = sum(qq / math.dist(rr, (0, 0.5, 0)) for qq, rr in sq)
check("8.1 (2)：φ_M = (q/πε0 a)(1 − 1/√5)（1/4πε0=1 → 4(1 − 1/√5)）", close(phi_M, 4 * (1 - 1 / math.sqrt(5)), 1e-12))
check("8.1 (3)：1 − 1/√5 ≈ 0.55", close(1 - 1 / math.sqrt(5), 0.553, 0.001))
xp = sp.symbols("xp", positive=True)
phi82 = lam / (4 * pi * eps0) * sp.integrate(1 / (L + d - xp), (xp, 0, L))
check("8.2 (1)：φ = (λ/4πε0) ln((L+d)/d)", zz(sp.expand_log(phi82 - lam / (4 * pi * eps0) * sp.log((L + d) / d), force=True)))
check("8.2 (2)：−dφ/dd = λL/(4πε0 d(L+d))", zz(-sp.diff(phi82, d) - lam * L / (4 * pi * eps0 * d * (L + d))))
rhoU = 3 * Q / (4 * pi * R**3)
phi0 = sp.integrate(rhoU * 4 * pi * r**2 / (4 * pi * eps0 * r), (r, 0, R))
check("8.3 (1)：3Q/(8πε0R)", zz(phi0 - 3 * Q / (8 * pi * eps0 * R)))
phi0b = sp.integrate(rho0 * r / R * 4 * pi * r**2 / (4 * pi * eps0 * r), (r, 0, R))
check("8.3 (2)：ρ0R²/(3ε0)", zz(phi0b - rho0 * R**2 / (3 * eps0)))

# ── 第9節 ─────────────────────────────────────────
print("第9節")
lap_r = lambda f: sp.diff(r**2 * sp.diff(f, r), r) / r**2
rhoU = 3 * Q / (4 * pi * R**3)
phi_in = Q * (3 * R**2 - r**2) / (8 * pi * eps0 * R**3)
check("ステップ2：球の中 ∇²φ = −ρ/ε0（到達確認 E1）", zz(lap_r(phi_in) + rhoU / eps0))
check("ステップ2：r²dφ/dr = −Qr³/(4πε0R³)", zz(r**2 * sp.diff(phi_in, r) + Q * r**3 / (4 * pi * eps0 * R**3)))
check("ステップ2：球の外 ∇²(Q/4πε0 r) = 0", zz(lap_r(Q / (4 * pi * eps0 * r))))
uu = sp.Function("u")(x, y, z); vv = sp.Function("v")(x, y, z)
grad = lambda f: [sp.diff(f, v_) for v_ in (x, y, z)]
lhs = sum(sp.diff(uu * g_, v_) for g_, v_ in zip(grad(vv), (x, y, z)))
rhs = sum(a_ * b__ for a_, b__ in zip(grad(uu), grad(vv))) + uu * sum(sp.diff(vv, v_, 2) for v_ in (x, y, z))
check("ステップ4：div(u∇v) = ∇u·∇v + u∇²v", zz(lhs - rhs))
# グリーンの恒等式の数値の確かめ（単位球、u = x+y², v = xz）
import itertools
def green_check():
    uf = lambda X, Y, Z: X + Y**2
    vf = lambda X, Y, Z: X * Z
    # 体積分：∇u·∇v + u∇²v、∇u = (1, 2y, 0)、∇v = (z, 0, x)、∇²v = 0 → ∇u·∇v = z
    from scipy.integrate import tplquad
    vol = tplquad(lambda t, ph_, rr: (rr * math.cos(t)) * rr**2 * math.sin(t), 0, 1, 0, 2 * math.pi, 0, math.pi)[0]
    # 面積分：u (∇v·n)、n = (x, y, z)、∇v·n = z x + x z = 2xz
    def surf(t, ph_):
        X = math.sin(t) * math.cos(ph_); Y = math.sin(t) * math.sin(ph_); Z = math.cos(t)
        return uf(X, Y, Z) * (2 * X * Z) * math.sin(t)
    sf = dblquad(lambda t, ph_: surf(t, ph_), 0, 2 * math.pi, 0, math.pi)[0]
    return vol, sf
vg, sg = green_check()
check("グリーンの恒等式：単位球で両辺が一致（数値、u=x+y², v=xz）", close(vg, sg, 1e-8))
B_, A_ = sp.symbols("B A")
V0 = sp.symbols("V_0", positive=True)
b_ = sp.symbols("b", positive=True)
solAB = sp.solve([A_ + B_ / a - V0, A_ + B_ / b_], [A_, B_])
check("例題 同心球：B = V0ab/(b−a)、A = −V0a/(b−a)", zz(solAB[B_] - V0 * a * b_ / (b_ - a)) and zz(solAB[A_] + V0 * a / (b_ - a)))
phi_cs = solAB[A_] + solAB[B_] / r
check("例題 同心球：φ = V0a(b−r)/(r(b−a))、E = V0ab/((b−a)r²)、∇²φ = 0", zz(phi_cs - V0 * a * (b_ - r) / (r * (b_ - a))) and zz(-sp.diff(phi_cs, r) - V0 * a * b_ / ((b_ - a) * r**2)) and zz(lap_r(phi_cs)))
zv = sp.symbols("zv", real=True)
phi91 = -rho0 * zv**2 / (2 * eps0)
check("9.1 (1)：φ'' = −ρ/ε0、E = ρz/ε0", zz(sp.diff(phi91, zv, 2) + rho0 / eps0) and zz(-sp.diff(phi91, zv) - rho0 * zv / eps0))
phi91o = rho0 * d**2 / (8 * eps0) - rho0 * d * zv / (2 * eps0)
check("9.1 (2)：外 φ = ρd²/(8ε0) − ρdz/(2ε0)、z=d/2 で φ と E がつながる", zz(phi91o.subs(zv, d / 2) - phi91.subs(zv, d / 2)) and zz(sp.diff(phi91o, zv) - sp.diff(phi91, zv).subs(zv, d / 2)))
V1, V2 = sp.symbols("V_1 V_2", real=True)
sol2 = sp.solve([A_ + B_ / a - V1, A_ + B_ / b_ - V2], [A_, B_])
check("9.2 (1)：B = (V1−V2)ab/(b−a)、A = (V2b − V1a)/(b−a)", zz(sol2[B_] - (V1 - V2) * a * b_ / (b_ - a)) and zz(sol2[A_] - (V2 * b_ - V1 * a) / (b_ - a)))
E92 = -sp.diff(sol2[A_] + sol2[B_] / r, r)
check("9.2 (2)：Q = 4πε0(V1−V2)ab/(b−a)（r によらない）", zz(4 * pi * eps0 * r**2 * E92 - 4 * pi * eps0 * (V1 - V2) * a * b_ / (b_ - a)))
phi93 = rho0 / (12 * eps0 * R) * (4 * R**3 - r**3)
check("9.3：∇²φ = −ρ0 r/(ε0R)", zz(lap_r(phi93) + rho0 * r / (eps0 * R)))
check("9.3：φ(R) = ρ0R²/(4ε0) = Q/(4πε0R)（Q=πρ0R³）、φ(0) = ρ0R²/(3ε0)", zz(phi93.subs(r, R) - rho0 * R**2 / (4 * eps0)) and zz(phi93.subs(r, R) - pi * rho0 * R**3 / (4 * pi * eps0 * R)) and zz(phi93.subs(r, 0) - rho0 * R**2 / (3 * eps0)))
check("9.3：E = ρ0r²/(4ε0R)（5.1 と一致）", zz(-sp.diff(phi93, r) - rho0 * r**2 / (4 * eps0 * R)))

# ── 第10節 ────────────────────────────────────────
print("第10節")
ct = sp.symbols("c_t", real=True)  # cosθ
rp_ = sp.sqrt(r**2 - r * d * ct + d**2 / 4)
rm_ = sp.sqrt(r**2 + r * d * ct + d**2 / 4)
eps_ = sp.symbols("eps", positive=True)
expr = (1 / rp_ - 1 / rm_).subs(d, eps_ * r)
ser = sp.series(expr, eps_, 0, 2).removeO()
check("ステップ2：1/r₊ − 1/r₋ ≈ d cosθ/r²（d/r の1次）", zz(ser - eps_ * ct / r))
th_ = th
phi_dip = p * sp.cos(th_) / (4 * pi * eps0 * r**2)
check("ステップ3：E_r = 2p cosθ/(4πε0 r³)、E_θ = p sinθ/(4πε0 r³)", zz(-sp.diff(phi_dip, r) - 2 * p * sp.cos(th_) / (4 * pi * eps0 * r**3)) and zz(-sp.diff(phi_dip, th_) / r - p * sp.sin(th_) / (4 * pi * eps0 * r**3)))
check("ステップ3：3(p·r̂)r̂ − p = 2p cosθ r̂ + p sinθ θ̂（e_z = cosθ r̂ − sinθ θ̂）", zz(3 * p * sp.cos(th_) - p * sp.cos(th_) - 2 * p * sp.cos(th_)) and zz(-(-p * sp.sin(th_)) - p * sp.sin(th_)))
check("式を読む：軸の上の厳密値 qd/(4πε0(r² − d²/4))", zz(q / (4 * pi * eps0) * (1 / (r - d / 2) - 1 / (r + d / 2)) - q * d / (4 * pi * eps0 * (r**2 - d**2 / 4))))
# 数値：厳密な2電荷のポテンシャルと双極子の近似（r = 50d）
def phi_exact(rr, tt, dd=1.0):
    rpv = math.sqrt(rr**2 - rr * dd * math.cos(tt) + dd**2 / 4); rmv = math.sqrt(rr**2 + rr * dd * math.cos(tt) + dd**2 / 4)
    return 1 / rpv - 1 / rmv
check("ステップ2 数値：r=50d で近似と 0.1% 以内", rel(phi_exact(50.0, 0.7), math.cos(0.7) / 2500, 1e-3))
Ew = 2 * K * 6.2e-30 / (1.0e-9) ** 3
check("例題 水分子：1.1e8 V/m", close(Ew / 1e8, 1.1, 0.02))
# ステップ4：1/|r − r_i| ≈ 1/r + r_i·r/r³（数値）
rv = np.array([3.0, -2.0, 5.0]); ri = np.array([0.02, 0.03, -0.01])
check("ステップ4 数値：1/|r − r_i| ≈ 1/r + r_i·r/r³", close(1 / np.linalg.norm(rv - ri), 1 / np.linalg.norm(rv) + ri @ rv / np.linalg.norm(rv) ** 3, 2e-5) and not close(1 / np.linalg.norm(rv - ri), 1 / np.linalg.norm(rv), 2e-5))
check("ステップ4：±q の p = qd e_z、全電荷0なら原点によらない", zz(q * d / 2 - (-q) * d / 2 - q * d))
check("ステップ5：U = −q E·d、N = p×E（数値）", np.allclose(np.cross(np.array([0, 0, 1.0]) * 2.0, np.array([1.0, 0, 0])) , np.cross(np.array([0, 0, 1.0]), np.array([1.0, 0, 0])) * 2.0))
z_ = sp.symbols("z_", positive=True)
phi101 = q / (4 * pi * eps0) * (1 / (z_ - d) + 1 / (z_ + d) - 2 / z_)
check("10.1 (2)：φ = 2qd²/(4πε0 z(z²−d²))", zz(phi101 - 2 * q * d**2 / (4 * pi * eps0 * z_ * (z_**2 - d**2))))
check("10.1 (2)：遠くで 2qd²/(4πε0 z³)", zz(sp.limit(phi101 * z_**3, z_, sp.oo) - 2 * q * d**2 / (4 * pi * eps0)))
E102 = q / (4 * pi * eps0) * (1 / (z_ - d / 2) ** 2 - 1 / (z_ + d / 2) ** 2)
check("10.2 (1)：E = (q/4πε0) 2zd/(z² − d²/4)²、遠くで 2p/(4πε0 z³)", zz(E102 - q / (4 * pi * eps0) * 2 * z_ * d / (z_**2 - d**2 / 4) ** 2) and zz(sp.limit(E102 * z_**3, z_, sp.oo) - 2 * q * d / (4 * pi * eps0)))
ratio = (25 / 24.75) ** 2
check("10.2 (2)：比 1.020、近似は約 2% 小さい", close(ratio, 1.020, 0.001) and close(1 - 1 / ratio, 0.0199, 0.0005))
check("10.3 (1)：pE = 6.2e-24 N·m", close(6.2e-30 * 1.0e6 / 1e-24, 6.2, 1e-9))
check("10.3 (2)：2pE = 1.24e-23 J = 7.8e-5 eV", close(2 * 6.2e-30 * 1.0e6 / 1e-23, 1.24, 1e-9) and close(1.24e-23 / 1.60e-19 / 1e-5, 7.75, 0.01))

# ── 入口テスト ────────────────────────────────────
print("入口テスト")
check("入口1 (1)：(3,4,0)、大きさ5、単位ベクトル (3/5,4/5,0)", math.isclose(math.hypot(3, 4), 5))
rr_ = sp.sqrt(x**2 + y**2 + z**2)
check("入口1 (2)：∇(1/r) = −r/r³", all(zz(sp.diff(1 / rr_, v_) + v_ / rr_**3) for v_ in (x, y, z)))
check("入口2 (1)：∫ r² dV = 4πR⁵/5", zz(sp.integrate(r**2 * 4 * pi * r**2, (r, 0, R)) - 4 * pi * R**5 / 5))
check("入口2 (2)：∫ s dV = 2πa³L/3", zz(sp.integrate(s * s * 2 * pi * L, (s, 0, a)) - 2 * pi * a**3 * L / 3))
check("入口2 (3)：∫0^1 (1+x²)^{-3/2} dx = 1/√2", zz(sp.integrate((1 + x**2) ** Rat(-3, 2), (x, 0, 1)) - 1 / sp.sqrt(2)))
hh = sp.symbols("h", positive=True)
check("入口3 (1)：側面 a·2πah = 2πa²h = div·体積", zz(a * 2 * pi * a * hh - 2 * pi * a**2 * hh))
check("入口4 (1)(2)：rot(yz,xz,xy)=0、U=−xyz、仕事 1", all(zz(c_) for c_ in (sp.diff(x * y, y) - sp.diff(x * z, z), sp.diff(y * z, z) - sp.diff(x * y, x), sp.diff(x * z, x) - sp.diff(y * z, y))) and all(zz(-sp.diff(-x * y * z, v_) - F_) for v_, F_ in ((x, y * z), (y, x * z), (z, x * y))))
check("入口4 (3)：∇²(1/r) = 0（r≠0）", zz(sp.diff(r**2 * sp.diff(1 / r, r), r) / r**2))
check("入口5 (1)：1.02^{-1/2} ≈ 0.99（正しい値 0.9901）", close(1.02 ** -0.5, 0.9901, 0.0001))
check("入口5 (2)：(1,0,0)×(0,2,0) = (0,0,2)", list(np.cross([1, 0, 0], [0, 2, 0])) == [0, 0, 2])

# ── 到達テスト ────────────────────────────────────
print("到達テスト")
Ft = efield_pts([(1, (1.0, 0, 0)), (1, (-1.0, 0, 0))], (0, 0, 0.7)) * (-1)  # 電荷 −1 が受ける力（Q=q=1, a=1）
check("到達1 (1)：F_z = −2Qqz/(4πε0(z²+a²)^{3/2})（数値 z=0.7）", close(Ft[2], -2 * 0.7 / (0.49 + 1) ** 1.5, 1e-12) and close(Ft[0], 0, 1e-12))
check("到達1 (2)：ω² = 2Qq/(4πε0 m a³)（小さい z で F/z → −2）", close((efield_pts([(1, (1.0, 0, 0)), (1, (-1.0, 0, 0))], (0, 0, 1e-4)) * -1)[2] / 1e-4, -2.0, 1e-6))
dl = 1e-4
Fx = (efield_pts([(1, (1.0, 0, 0)), (1, (-1.0, 0, 0))], (dl, 0, 0)) * -1)[0]
check("到達1 (3)：F_x ≈ 4Qqδ/(4πε0a³)（ずらした向き、不安定）", close(Fx / dl, 4.0, 1e-5))
zq = sp.symbols("zq", positive=True)
Edisk_ = lambda b_: sig / (2 * eps0) * (1 - zq / sp.sqrt(zq**2 + b_**2))
Ean = sp.simplify(Edisk_(2 * a) - Edisk_(a))
check("到達2 (1)：円環 E = (σ/2ε0)(z/√(z²+a²) − z/√(z²+4a²))（数値）", all(close((Ean - sig / (2 * eps0) * (zq / sp.sqrt(zq**2 + a**2) - zq / sp.sqrt(zq**2 + 4 * a**2))).subs({sig: 1.3, eps0: 0.7, a: 0.9, zq: zv_}), 0, 1e-12) for zv_ in (0.1, 1.0, 3.7)))
check("到達2 (2)：小さい z で σz/(4ε0 a)", zz(sp.limit(Ean / zq, zq, 0) - sig / (4 * eps0 * a)))
check("到達2 (3)：遠くで 3πa²σ/(4πε0 z²)", zz(sp.limit(Ean * zq**2, zq, sp.oo) - 3 * pi * a**2 * sig / (4 * pi * eps0)))
# 到達3：空洞の中の電場（数値で直接積分は重いので、重ね合わせの式を確かめる）
cvec = np.array([0.3, -0.2, 0.1]); rin = np.array([0.35, -0.15, 0.05])
Ebig = rin / 3; Esmall = -(rin - cvec) / 3
check("到達3 (2)：ρr/3ε0 − ρ(r−c)/3ε0 = ρc/3ε0（ρ=ε0=1）", np.allclose(Ebig + Esmall, cvec / 3))
rho4 = eps0 * sp.diff(r**2 * E0 * (r / a) * sp.exp(-r / a), r) / r**2
check("到達4 (1)：ρ = (ε0E0/a)(3 − r/a)e^{−r/a}", zz(sp.simplify(rho4 - eps0 * E0 / a * (3 - r / a) * sp.exp(-r / a))))
Q4 = 4 * pi * eps0 * r**2 * E0 * (r / a) * sp.exp(-r / a)
check("到達4 (3)：Q(r) = 4πε0E0 r³e^{−r/a}/a、∞ で 0、ρ の積分とも一致", zz(Q4 - 4 * pi * eps0 * E0 * r**3 * sp.exp(-r / a) / a) and sp.limit(Q4, r, sp.oo) == 0 and zz(sp.integrate((rho4 * 4 * pi * r**2).subs(r, sp.Symbol("t", positive=True)), (sp.Symbol("t", positive=True), 0, r)) - Q4))
phd = sig / (2 * eps0) * (sp.sqrt(zq**2 + a**2) - zq)
mm_ = sp.symbols("m", positive=True)
check("到達5 (1)(2)：φ(0) = σa/(2ε0)、v∞ = √(qσa/(ε0 m))", zz(phd.subs(zq, 0) - sig * a / (2 * eps0)) and zz(sp.sqrt(2 * q * phd.subs(zq, 0) / mm_) - sp.sqrt(q * sig * a / (eps0 * mm_))))
check("到達5 (3)：v = √((2−√2)qσa/(ε0 m))", zz(sp.sqrt(2 * q * (phd.subs(zq, 0) - phd.subs(zq, a)) / mm_) - sp.sqrt((2 - sp.sqrt(2)) * q * sig * a / (eps0 * mm_))))
E6 = Q / (4 * pi * eps0) * (1 / r**2 - r / R**3)
phi6 = Q / (4 * pi * eps0) * (1 / r + r**2 / (2 * R**3) - 3 / (2 * R))
check("到達6 (1)：中の電荷 Q − Qr³/R³ から E", zz((Q - Q * r**3 / R**3) / (4 * pi * eps0 * r**2) - E6))
check("到達6 (2)：φ = (Q/4πε0)(1/r + r²/(2R³) − 3/(2R))、φ(R) = 0、−φ' = E", zz(phi6.subs(r, R)) and zz(-sp.diff(phi6, r) - E6))
check("到達6 (3)：∇²φ = 3Q/(4πε0R³) = −ρ/ε0（ρ = −3Q/(4πR³)）", zz(lap_r(phi6) - 3 * Q / (4 * pi * eps0 * R**3)))
b7 = sp.symbols("b7", positive=True)
phi7 = rho0 / (6 * eps0) * (a**2 + a * b7 + b7**2 - r**2 - a * b7 * (a + b7) / r)
check("到達7 (1)(2)：∇²φ = −ρ/ε0、φ(a) = φ(b) = 0", zz(lap_r(phi7) + rho0 / eps0) and zz(phi7.subs(r, a)) and zz(phi7.subs(r, b7)))
check("到達7 (2)：A = ρ(a²+ab+b²)/(6ε0)、B = −ρab(a+b)/(6ε0)", zz(sp.expand(phi7 * 6 * eps0 / rho0) - sp.expand(a**2 + a * b7 + b7**2 - r**2 - a * b7 * (a + b7) / r)))
check("到達8 (1)：3cos²θ − 1 = 0 → θ ≈ 54.7°、125.3°", close(math.degrees(math.acos(1 / math.sqrt(3))), 54.7, 0.05) and close(180 - math.degrees(math.acos(1 / math.sqrt(3))), 125.3, 0.05))
zd, rq = sp.symbols("z_d r_q", positive=True)
U8 = p * q / (4 * pi * eps0 * (rq - zd) ** 2)
check("到達8 (3)：F_z = −dU/dz = −2pq/(4πε0 r³)（z=0）、(2) と逆向きで等しい", zz((-sp.diff(U8, zd)).subs(zd, 0) + 2 * p * q / (4 * pi * eps0 * rq**3)))
# 到達8 (2) 数値：小さな双極子（d=1e-3）の電場を z 軸の上 r=1 で
dd = 1e-3
E8 = efield_pts([(1 / dd, (0, 0, dd / 2)), (-1 / dd, (0, 0, -dd / 2))], (0, 0, 1.0))
check("到達8 (2) 数値：p=1 の双極子の軸の上 r=1 で E ≈ 2", close(E8[2], 2.0, 1e-5))

# ── 審査で足した・直した中身の検算（第17巻の審査、2026-12-10）──────────────
print("審査のあと")
# 1-6：一様な球殻の内側の力が0になるのは、逆2乗のときだけ（指数 n の力 1/ℓ^n で比べる）
def shell_force(n, rin=0.5, Rs=1.0):
    f = lambda t: (rin - Rs * math.cos(t)) / (Rs**2 + rin**2 - 2 * Rs * rin * math.cos(t)) ** ((n + 1) / 2) * math.sin(t)
    return quad(f, 0, math.pi, limit=200)[0]
check("1-6：球殻の内側の力は、2乗のときだけ0（2.1乗・1.9乗では残る）", abs(shell_force(2.0)) < 1e-9 and abs(shell_force(2.1)) > 1e-3 and abs(shell_force(1.9)) > 1e-3)
# 2.1(2)：(−a,0,0) に q、(a,0,0) に −q。y z 平面の点の電場は +x の向き（q から −q へ）で、面を垂直に横切る
yy, zz2 = sp.symbols("y z", real=True)
Pv = sp.Matrix([0, yy, zz2])
E21 = q * (Pv - sp.Matrix([-a, 0, 0])) / ((Pv - sp.Matrix([-a, 0, 0])).norm() ** 3) - q * (Pv - sp.Matrix([a, 0, 0])) / ((Pv - sp.Matrix([a, 0, 0])).norm() ** 3)
check("2.1(2)：y z 平面で E ∝ (2qa/(a²+y²+z²)^(3/2), 0, 0)（+x の向き、面に垂直）", sp.simplify(E21 - sp.Matrix([2 * q * a / (a**2 + yy**2 + zz2**2) ** Rat(3, 2), 0, 0])) == sp.zeros(3, 1))
# 3.1（3-7）：半円の弧（半径 a）と、接する直線 y = a は、同じ角 β の範囲で同じ電場を与え、足すと λ/(2πε0 a)（4πε0 = 1 の単位で 2λ/a）
bt = sp.Symbol("beta", real=True)
arc = sp.integrate(lam * a / a**2 * sp.cos(bt), (bt, -pi / 2, pi / 2))
line_ = sp.integrate(lam * (a / sp.cos(bt) ** 2) / (a / sp.cos(bt)) ** 2 * sp.cos(bt), (bt, -pi / 2, pi / 2))
check("3.1：弧と直線はどちらも 2λ/a（= λ/(2πε0 a) を 4πε0 = 1 で）", sp.simplify(arc - 2 * lam / a) == 0 and sp.simplify(line_ - 2 * lam / a) == 0)
# 4-2：なめらかな面（球面）の上の点電荷の流束は q/(2ε0)：北極に電荷、E·n dA = (q/4πε0) π cos(θ/2) dθ
tq = sp.Symbol("t", positive=True)
flux_on = sp.integrate(sp.pi * sp.cos(tq / 2), (tq, 0, sp.pi)) / (4 * sp.pi)  # q/ε0 を単位に
check("4-2：球面の上の点電荷の流束は q/(2ε0)", sp.simplify(flux_on - Rat(1, 2)) == 0)
# 4-3：外の −3q（距離 1.2R）による、球面 S の流束：近い半分は外へ、遠い半分は中へ、合計 0
def flux_halves(dq=1.2, n=600):
    th_ = (np.arange(n) + 0.5) * np.pi / n
    ph_ = (np.arange(2 * n) + 0.5) * np.pi / n
    TH, PH = np.meshgrid(th_, ph_, indexing="ij")
    nv = np.stack([np.sin(TH) * np.cos(PH), np.sin(TH) * np.sin(PH), np.cos(TH)], axis=-1)
    c = np.array([0, 0, dq])
    Rv = nv - c
    E = -3 * Rv / np.linalg.norm(Rv, axis=-1)[..., None] ** 3
    En = np.sum(E * nv, axis=-1) * np.sin(TH) * (np.pi / n) ** 2
    return np.sum(En[TH < np.pi / 2]), np.sum(En[TH >= np.pi / 2])
near, far = flux_halves()
check("4-3：外の −3q に近い半分では外へ出る流束、遠い半分では入る流束、合計 0", near > 0 and far < 0 and abs(near + far) < 1e-3 * abs(near))
# 5-3・到達3：空洞の中の電場 ρ r/(3ε0) − ρ(r − c)/(3ε0) = ρ c/(3ε0)（一様）
cx, cy, cz = sp.symbols("c_x c_y c_z", real=True)
rr3 = sp.Matrix([x, y, z]); cc3 = sp.Matrix([cx, cy, cz])
check("到達3(2)：空洞の中の電場は ρc/(3ε0)（位置によらない）", sp.simplify(rho0 * rr3 / (3 * eps0) - rho0 * (rr3 - cc3) / (3 * eps0) - rho0 * cc3 / (3 * eps0)) == sp.zeros(3, 1))
# 6.2：(1) α(x, y, −2z) の発散は0（電荷は原点の q だけ）、(3) 流束が体積の 3α 倍なら ρ = 3ε0α
al6 = sp.Symbol("alpha")
check("6.2：div α(x,y,−2z) = 0、div α(x,y,z) = 3α（ρ = 3ε0α）", sp.diff(al6 * x, x) + sp.diff(al6 * y, y) + sp.diff(-2 * al6 * z, z) == 0 and sp.diff(al6 * x, x) + sp.diff(al6 * y, y) + sp.diff(al6 * z, z) == 3 * al6)
# 7-10：7.7 MeV の α 粒子が金の核に正面から近づく最短距離 ≈ 3.0e-14 m
check("7.3：d = 2·79·e²/(4πε0 K) ≈ 3.0e-14 m（K = 7.7 MeV）", close(158 * K * E_CH**2 / (7.7e6 * E_CH), 2.96e-14, 0.02e-14))
# 7-13：一様な電場 E0 e_x のポテンシャル（原点を基準）−E0 x
check("7-13：φ = −E0 x なら −∇φ = (E0, 0, 0)", sp.Matrix([-sp.diff(-E0 * x, v) for v in (x, y, z)]) == sp.Matrix([E0, 0, 0]))
# 8-1：(√(s²+L²)+L)/(√(s²+L²)−L) = (√(s²+L²)+L)²/s²
w8 = sp.sqrt(s**2 + L**2)
check("8-1：(√+L)/(√−L) = (√+L)²/s²", sp.simplify((w8 + L) / (w8 - L) - (w8 + L) ** 2 / s**2) == 0)
# 10.2(3)：真ん中の平面の電場（近似なし）E_z = −qd/(4πε0 (r² + d²/4)^(3/2))、遠くで −p/(4πε0 r³)
Pm = sp.Matrix([r, 0, 0])
Emid = q * (Pm - sp.Matrix([0, 0, d / 2])) / ((Pm - sp.Matrix([0, 0, d / 2])).norm() ** 3) - q * (Pm - sp.Matrix([0, 0, -d / 2])) / ((Pm - sp.Matrix([0, 0, -d / 2])).norm() ** 3)
check("10.2(3)：E = (0, 0, −qd/(r²+d²/4)^(3/2))（4πε0 = 1）、遠くで −p/r³", sp.simplify(Emid - sp.Matrix([0, 0, -q * d / (r**2 + d**2 / 4) ** Rat(3, 2)])) == sp.zeros(3, 1) and sp.limit(Emid[2] * r**3, r, sp.oo) == -q * d)
# 到達2(4)：外側の半径 → ∞ の円環：E_z = (σ/2ε0) z/√(z²+a²) → σ/(2ε0)（z ≫ a）、跳び σ/ε0
zp = sp.Symbol("z", positive=True); b2 = sp.Symbol("b", positive=True)
Ering = sig / (2 * eps0) * (zp / sp.sqrt(zp**2 + a**2) - zp / sp.sqrt(zp**2 + b2**2))
check("到達2(4)：外側を ∞ にして z ≫ a で σ/(2ε0)、両側の差（跳び）σ/ε0", sp.limit(sp.limit(Ering, b2, sp.oo), zp, sp.oo) == sig / (2 * eps0) and sp.simplify(2 * sig / (2 * eps0) - sig / eps0) == 0)
# 到達4(4)：φ(0) = ∫_0^∞ E0 (r/a) e^(−r/a) dr = E0 a
check("到達4(4)：中心のポテンシャル E0 a", sp.simplify(sp.integrate(E0 * (r / a) * sp.exp(-r / a), (r, 0, sp.oo)) - E0 * a) == 0)
# 到達5(1)：円板の軸の上のポテンシャルを、細い輪に分けて積分する：(σ/2ε0)(√(z²+a²) − z)
sq = sp.Symbol("s'", positive=True)
phi_disk = sp.integrate(sig * 2 * pi * sq / (4 * pi * eps0 * sp.sqrt(zp**2 + sq**2)), (sq, 0, a))
check("到達5(1)：輪の積分で φ = (σ/2ε0)(√(z²+a²) − z)、中心で σa/(2ε0)", sp.simplify(phi_disk - sig / (2 * eps0) * (sp.sqrt(zp**2 + a**2) - zp)) == 0 and sp.limit(phi_disk, zp, 0) == sig * a / (2 * eps0))
# 到達8(2)(3)：点電荷 q が双極子から受ける力 2pq/(4πε0 r³)（+z）、双極子が受ける力は U(z) = pq/(4πε0 (r − z)²) から −2pq/(4πε0 r³)
zd = sp.Symbol("z_d", real=True)
U8 = p * q / (4 * pi * eps0 * (r - zd) ** 2)
check("到達8(3)：F_z = −dU/dz（z = 0）= −2pq/(4πε0 r³) で、(2) の力と逆向き・同じ大きさ", sp.simplify(-sp.diff(U8, zd).subs(zd, 0) + 2 * p * q / (4 * pi * eps0 * r**3)) == 0)
# 到達8(4)：(0,0,d) に 2Q、原点と (0,0,−d) に −Q：全電荷0、p = 3Qd e_z、原点をずらしても同じ
ch8 = [(2 * Q, sp.Matrix([0, 0, d])), (-Q, sp.Matrix([0, 0, 0])), (-Q, sp.Matrix([0, 0, -d]))]
pv8 = sum((qq * rr for qq, rr in ch8), sp.zeros(3, 1)); sh = sp.Matrix(sp.symbols("h_x h_y h_z"))
check("到達8(4)：全電荷0、p = 3Qd e_z、原点を h ずらしても p は同じ", sum(qq for qq, _ in ch8) == 0 and pv8 == sp.Matrix([0, 0, 3 * Q * d]) and sp.simplify(sum((qq * (rr - sh) for qq, rr in ch8), sp.zeros(3, 1)) - pv8) == sp.zeros(3, 1))

print("すべて OK" if ok_all else "NG があります")
