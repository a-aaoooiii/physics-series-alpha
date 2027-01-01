#!/usr/bin/env python3
"""第20巻「電磁誘導」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v20/checks/check_v20.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import warnings

import numpy as np
import sympy as sp
from scipy.integrate import quad, IntegrationWarning

warnings.simplefilter("ignore", IntegrationWarning)

x, y, z, t = sp.symbols("x y z t", real=True)
r, s, th = sp.symbols("r s theta", positive=True)
a, b, d, R, L, C, q, Q = sp.symbols("a b d R L C q Q", positive=True)
mu0, I, n_, v, m, B, ell, w, N = sp.symbols("mu_0 I n v m B ell omega N", positive=True)
MU0 = 1.2566e-6
E_CH = 1.6e-19
pi = sp.pi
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


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


# ── 第1節 ─────────────────────────────────────────
print("第1節")
vxB = (v * ex).cross(-B * ez)
check("ステップ3：v e_x × (−B e_z) = vB e_y", vxB == v * B * ey and ex.cross(ez) == -ey)
emf = sp.integrate(vxB.dot(ey), (y, 0, ell))
check("ステップ3：導線にそった積分 vBℓ", zz(emf - v * B * ell))
Icur = emf / R
F = (Icur * ell * ey).cross(-B * ez)
check("ステップ4：F = −IℓB e_x = −(B²ℓ²v/R) e_x", sp.simplify(F + B**2 * ell**2 * v / R * ex) == sp.zeros(3, 1))
check("ステップ4：押す仕事率 = I²R = B²ℓ²v²/R", zz((B**2 * ell**2 * v / R) * v - Icur**2 * R) and zz(Icur**2 * R - B**2 * ell**2 * v**2 / R))
check("式を読む：v = 5.0、B = 1.0、ℓ = 0.10 で 0.50 V", close(5.0 * 1.0 * 0.10, 0.50, 1e-12))
# 手が止まりやすいところ：(v+u)×B の仕事の分け方
u_ = sp.Symbol("u", positive=True)
vel = v * ex + u_ * ey
f1 = (v * ex).cross(-B * ez)
f2 = (u_ * ey).cross(-B * ez)
check("手が止まりやすいところ：q v×B が速度に正の仕事 vBu、q u×B が −uBv、合計0", zz(f1.dot(vel) - v * B * u_) and zz(f2.dot(vel) + u_ * B * v) and zz((f1 + f2).dot(vel)))
xx = sp.Symbol("x", positive=True)
Phi = -B * ell * xx
check("ステップ5：Φ = −Bℓx、dΦ/dt = −Bℓv（dx/dt = v）", zz(sp.diff(Phi, xx) * v + B * ell * v))
# ステップ6：三重積
P1, P2, P3 = sp.symbols("P1:4"), sp.symbols("Q1:4"), sp.symbols("R1:4")
Bv, vv, dr = sp.Matrix(P1), sp.Matrix(P2), sp.Matrix(P3)
check("ステップ6：B·(v×dr) = dr·(B×v) = −(v×B)·dr", zz(Bv.dot(vv.cross(dr)) - dr.dot(Bv.cross(vv))) and zz(dr.dot(Bv.cross(vv)) + vv.cross(Bv).dot(dr)))


# ステップ6の定理を数値で：動いて形も変わる閉じた曲線、一様でない止まった磁場（B = rot A）
def A_num(p):
    X, Y, Z = p
    return np.array([-Y * Z**2 + 0.3 * Y, X**2 * Z, X * Y + 0.5 * X])


def B_num(p):
    X, Y, Z = p
    # rot of (−Y Z² + 0.3Y, X² Z, X Y + 0.5X)
    return np.array([X - X**2, (-2 * Y * Z) - (Y + 0.5), 2 * X * Z - (-Z**2 + 0.3)])


def curve(lam, tt):
    return np.array([(1 + 0.3 * tt) * np.cos(lam) + 0.2 * tt, (1 - 0.2 * tt) * np.sin(lam), 0.3 * tt + 0.15 * tt * np.sin(2 * lam)])


def flux(tt, n=4000):
    lam = np.linspace(0, 2 * np.pi, n, endpoint=False)
    dl = 2 * np.pi / n
    tot = 0.0
    for l in lam:
        p = curve(l, tt)
        dp = (curve(l + 1e-6, tt) - curve(l - 1e-6, tt)) / 2e-6
        tot += A_num(p) @ dp * dl
    return tot


def emf_motion(tt, n=4000):
    lam = np.linspace(0, 2 * np.pi, n, endpoint=False)
    dl = 2 * np.pi / n
    tot = 0.0
    for l in lam:
        p = curve(l, tt)
        dp = (curve(l + 1e-6, tt) - curve(l - 1e-6, tt)) / 2e-6
        vel_ = (curve(l, tt + 1e-6) - curve(l, tt - 1e-6)) / 2e-6
        tot += np.cross(vel_, B_num(p)) @ dp * dl
    return tot


# B_num が rot A_num であることを記号で確かめる
Asym = sp.Matrix([-y * z**2 + sp.Rational(3, 10) * y, x**2 * z, x * y + x / 2])
Bsym = rot(Asym)
check("ステップ6（数値の準備）：B = rot A の式", sp.simplify(Bsym - sp.Matrix([x - x**2, -2 * y * z - y - sp.Rational(1, 2), 2 * x * z + z**2 - sp.Rational(3, 10)])) == sp.zeros(3, 1))
t0 = 0.7
dPhi = (flux(t0 + 1e-4) - flux(t0 - 1e-4)) / 2e-4
check("ステップ6（数値）：形の変わる回路で dΦ/dt = −∮(v×B)·dr", close(dPhi, -emf_motion(t0), 1e-4))
# 例題：回るコイル
thv = sp.Symbol("theta", real=True)
vel1 = w * b / 2 * sp.Matrix([-sp.cos(thv), -sp.sin(thv), 0])
pos1 = b / 2 * sp.Matrix([-sp.sin(thv), sp.cos(thv), 0])
check("例題：辺1の速度は位置の時間微分（θ = ωt）", sp.simplify(sp.diff(pos1.subs(thv, w * t), t) - vel1.subs(thv, w * t)) == sp.zeros(3, 1))
check("例題：v×B = (ωbB/2)(0, 0, sin θ)", sp.simplify(vel1.cross(B * ex) - w * b * B / 2 * sp.Matrix([0, 0, sp.sin(thv)])) == sp.zeros(3, 1))
check("例題：右ねじの向き：辺1で dr = +e_z のとき r×dr ∝ n̂ = (cos θ, sin θ, 0)", sp.simplify(pos1.cross(ez) - b / 2 * sp.Matrix([sp.cos(thv), sp.sin(thv), 0])) == sp.zeros(3, 1))
check("例題：−d(Bab cos ωt)/dt = Babω sin ωt = 2·a·(ωbB/2) sin ωt", zz(-sp.diff(B * a * b * sp.cos(w * t), t) - B * a * b * w * sp.sin(w * t)) and zz(2 * a * w * b * B / 2 - B * a * b * w))
check("例題：N = 100、S = 0.010、B = 0.50、50 Hz で最大 1.6e2 V", close(100 * 0.50 * 0.010 * 2 * math.pi * 50, 157.1, 0.1))
# よくある誤解：一様な磁場の中を平行に動く回路
lams = np.linspace(0, 2 * np.pi, 2001)
check("よくある誤解：(v×B)·∮dr = 0（閉じた曲線の ∮dr = 0）", abs(sum(np.cross([1.0, 0.3, 0], [0.2, 0.1, 1.0]) @ (curve(lams[k + 1], 0.4) - curve(lams[k], 0.4)) for k in range(2000))) < 1e-9)
# 確認問題
check("1.1：ℰ = 0.20 V、I = 2.0 A、F = 0.20 N、仕事率 0.40 W = I²R", close(2.0 * 0.50 * 0.20, 0.20, 1e-12) and close(0.20 / 0.10, 2.0, 1e-12) and close(2.0 * 0.20 * 0.50, 0.20, 1e-12) and close(0.20 * 2.0, 2.0**2 * 0.10, 1e-12))
phi_ = sp.Symbol("phi", real=True)
er = sp.Matrix([sp.cos(phi_), sp.sin(phi_), 0])
ephi = sp.Matrix([-sp.sin(phi_), sp.cos(phi_), 0])
check("1.2(1)：e_φ × e_z = e_r、∫ωrB dr = Bωℓ²/2", sp.simplify(ephi.cross(ez) - er) == sp.zeros(3, 1) and zz(sp.integrate(w * r * B, (r, 0, ell)) - B * w * ell**2 / 2))
check("1.2(3)：時計回りの回路で Φ = −Bℓ²ωt/2、−dΦ/dt = Bωℓ²/2", zz(-sp.diff(-B * ell**2 * w * t / 2, t) - B * w * ell**2 / 2))
check("1.3(2)：熱 (vBa/R)²R·(a/v) = B²a³v/R = 押す仕事 (B²a²v/R)·a", zz((v * B * a / R) ** 2 * R * a / v - B**2 * a**3 * v / R) and zz(B**2 * a**2 * v / R * a - B**2 * a**3 * v / R))

# ── 第2節 ─────────────────────────────────────────
print("第2節")
check("例題（中のコイル）：振幅 Nμ0nSωI0 ≈ 4.0e-3 V", close(100 * MU0 * 1.0e3 * 1.0e-4 * 2 * math.pi * 50 * 1.0, 3.95e-3, 0.02e-3))
check("例題（中のコイル）：−N d(μ0 n I0 sin ωt S)/dt = −Nμ0nSωI0 cos ωt", zz(-N * sp.diff(mu0 * n_ * sp.Symbol("I_0") * sp.sin(w * t) * sp.Symbol("S"), t) + N * mu0 * n_ * sp.Symbol("S") * w * sp.Symbol("I_0") * sp.cos(w * t)))
check("例題（囲む輪）：振幅 μ0 n π a² ω I0 ≈ 5.0e-4 V（a = 2.0 cm）", close(MU0 * 1.0e3 * math.pi * 0.020**2 * 2 * math.pi * 50 * 1.0, 4.96e-4, 0.02e-4))
Sco = math.pi * 0.050**2
check("2.1：面積 7.85e-3、ℰ = 6.3 V、I = 0.63 A、電荷 6.3e-2 C", close(Sco, 7.85e-3, 0.01e-3) and close(200 * 0.40 * Sco / 0.10, 6.28, 0.01) and close(200 * 0.40 * Sco / 0.10 / 10, 0.628, 0.001) and close(200 * 0.40 * Sco / 10, 0.0628, 0.0001))
kk = sp.Symbol("k", positive=True)
Phi22 = sp.integrate(mu0 * kk * t * a / (2 * pi * x), (x, d, d + b))
check("2.2(1)：|Φ| = (μ0 I a/2π) ln((d+b)/d)", zz(sp.simplify(Phi22 - mu0 * kk * t * a / (2 * pi) * sp.log((d + b) / d))) if False else zz(sp.expand_log(Phi22 - mu0 * kk * t * a / (2 * pi) * (sp.log(d + b) - sp.log(d)), force=True)))
check("2.2(2)：直線電流（+y）の右側（x > 0）の磁場は −e_z（e_y × e_x = −e_z）", ey.cross(ex) == -ez)
check("2.2(2)：Φ = −|Φ|、I が増えると Φ は減る → ℰ = −dΦ/dt > 0（反時計回り）、近い辺は −y", sp.diff(-Phi22, t).subs({mu0: 1, kk: 1, a: 1, b: 1, d: 1}) < 0)
B0s, Ss = sp.symbols("B_0 S", positive=True)
check("2.3：(a) −N d(B0 S cos ωt)/dt と (b) 同じ N B0 S ω sin ωt", zz(-N * sp.diff(B0s * Ss * sp.cos(w * t), t) - N * B0s * Ss * w * sp.sin(w * t)))

# ── 第3節 ─────────────────────────────────────────
print("第3節")
Ef = sp.Function("E")
Bt = sp.Function("B")(t)
Afld = sp.Matrix([sp.Function("A1")(x, y, z, t), sp.Function("A2")(x, y, z, t), sp.Function("A3")(x, y, z, t)])
check("ステップ2：div(rot F) = 0（任意の場）", zz(div(rot(Afld))))
check("ステップ3：rot(∂A/∂t) = ∂(rot A)/∂t", sp.simplify(rot(sp.diff(Afld, t)) - sp.diff(rot(Afld), t)) == sp.zeros(3, 1))
# ステップ4・5：ソレノイドの誘導電場
In = sp.Function("I")(t)
Ein = -mu0 * n_ * s / 2 * sp.diff(In, t)
Eout = -mu0 * n_ * a**2 / (2 * s) * sp.diff(In, t)
check("ステップ5：2πs E_φ = −d(μ0 n I π s²)/dt（中）、−d(μ0 n I π a²)/dt（外）", zz(2 * pi * s * Ein + sp.diff(mu0 * n_ * In * pi * s**2, t)) and zz(2 * pi * s * Eout + sp.diff(mu0 * n_ * In * pi * a**2, t)))
check("ステップ5：s = a で中と外がつながる", zz((Ein - Eout).subs(s, a)))
check("式を読む：−∂A_φ/∂t（第19巻 第9節の A）と一致", zz(-sp.diff(mu0 * n_ * In * s / 2, t) - Ein) and zz(-sp.diff(mu0 * n_ * In * a**2 / (2 * s), t) - Eout))
check("式を読む：(1/s)d(sE_φ)/ds = −μ0 n dI/dt（中）、0（外）", zz(sp.diff(s * Ein, s) / s + mu0 * n_ * sp.diff(In, t)) and zz(sp.diff(s * Eout, s) / s))
# 直交座標で、中の電場 E = −(μ0 n/2)(dI/dt)(−y, x, 0) の rot と div
Ein_xyz = -mu0 * n_ / 2 * sp.diff(In, t) * sp.Matrix([-y, x, 0])
check("ステップ5（直交座標）：中の E の rot = −μ0 n dI/dt e_z、div = 0", sp.simplify(rot(Ein_xyz) + mu0 * n_ * sp.diff(In, t) * ez) == sp.zeros(3, 1) and zz(div(Ein_xyz)))
Eout_xyz = -mu0 * n_ * a**2 / 2 * sp.diff(In, t) * sp.Matrix([-y, x, 0]) / (x**2 + y**2)
check("ステップ5（直交座標）：外の E の rot = 0、div = 0", sp.simplify(rot(Eout_xyz)) == sp.zeros(3, 1) and zz(div(Eout_xyz)))
check("図3.1：dI/dt > 0 で E_φ < 0（時計回り）", (Ein.subs(sp.diff(In, t), 1)).subs({mu0: 1, n_: 1, s: 1}) < 0)


# ステップ6：動きながら磁場も変わる回路を数値で（A に時間の因子をかけた場、形の変わる回路）
def A_t(p, tt):
    return (1 + 0.5 * tt + 0.2 * tt**2) * A_num(p)


def flux_t(tt, n=4000):
    lam = np.linspace(0, 2 * np.pi, n, endpoint=False)
    dl = 2 * np.pi / n
    tot = 0.0
    for l in lam:
        p_ = curve(l, tt)
        dp = (curve(l + 1e-6, tt) - curve(l - 1e-6, tt)) / 2e-6
        tot += A_t(p_, tt) @ dp * dl
    return tot


def emf_general(tt, n=4000):
    # 電荷がないとき E = −∂A/∂t、B = rot A
    lam = np.linspace(0, 2 * np.pi, n, endpoint=False)
    dl = 2 * np.pi / n
    tot = 0.0
    for l in lam:
        p_ = curve(l, tt)
        dp = (curve(l + 1e-6, tt) - curve(l - 1e-6, tt)) / 2e-6
        vel_ = (curve(l, tt + 1e-6) - curve(l, tt - 1e-6)) / 2e-6
        Ev = -(0.5 + 0.4 * tt) * A_num(p_)
        Bv_ = (1 + 0.5 * tt + 0.2 * tt**2) * B_num(p_)
        tot += (Ev + np.cross(vel_, Bv_)) @ dp * dl
    return tot


dPhi_g = (flux_t(t0 + 1e-4) - flux_t(t0 - 1e-4)) / 2e-4
check("ステップ6（数値）：動いて磁場も変わる回路で ∮(E + v×B)·dr = −dΦ/dt", close(emf_general(t0), -dPhi_g, 1e-4))
kB = sp.Symbol("k", real=True)
E31 = sp.Rational(1, 2) * sp.diff(Bt, t) * sp.Matrix([y, -x, 0])
check("3.1(1)：rot E = −dB/dt e_z、div E = 0", sp.simplify(rot(E31) + sp.diff(Bt, t) * ez) == sp.zeros(3, 1) and zz(div(E31)))
al = sp.Symbol("alpha", real=True)
rv = sp.Matrix([r * sp.cos(al), r * sp.sin(al), 0])
circ31 = sp.integrate((E31.subs({x: rv[0], y: rv[1]})).dot(sp.diff(rv, al)), (al, 0, 2 * pi))
check("3.1(2)：循環 −πr² dB/dt = −d(πr²B)/dt", zz(circ31 + pi * r**2 * sp.diff(Bt, t)))
cvec = sp.Matrix(sp.symbols("c1:4"))
check("3.1(3)：定数ベクトルを足しても rot・div は同じ", sp.simplify(rot(E31 + cvec) - rot(E31)) == sp.zeros(3, 1) and zz(div(E31 + cvec) - div(E31)))
x0_, y0_ = sp.symbols("x_0 y_0", real=True)
E31s = sp.Rational(1, 2) * sp.diff(Bt, t) * sp.Matrix([y - y0_, -(x - x0_), 0])
check("3.1(3)：軸をずらしたソレノイドの中の場は (1) に定数ベクトルを足したもの", sp.simplify(sp.diff(E31s - E31, x)) == sp.zeros(3, 1) and sp.simplify(sp.diff(E31s - E31, y)) == sp.zeros(3, 1))
om32 = 2 * math.pi * 60
Ea = MU0 * 2.0e3 * 0.030 * om32 * 2.0 / 2
check("3.2(1)：ω = 377、s = a の最大値 2.8e-2 V/m", close(om32, 377, 0.5) and close(Ea, 2.84e-2, 0.01e-2))
check("3.2(2)：s = 2a で 1.4e-2 V/m、循環 5.4e-3 V = μ0 n π a² ω I0", close(Ea / 2, 1.42e-2, 0.01e-2) and close(2 * math.pi * 0.060 * Ea / 2, 5.36e-3, 0.01e-3) and close(MU0 * 2.0e3 * math.pi * 0.030**2 * om32 * 2.0, 5.36e-3, 0.01e-3))
r0 = sp.Symbol("r_0", positive=True)
e_ = sp.Symbol("e", positive=True)
Phit = sp.Function("Phi")(t)
Bz0 = sp.Function("B_r0")(t)
Ephi33 = -sp.diff(Phit, t) / (2 * pi * r0)
check("3.3(1)：電子の力 −e E_φ = (e/2πr0) dΦ/dt（dΦ/dt > 0 なら正）", zz(-e_ * Ephi33 - e_ / (2 * pi * r0) * sp.diff(Phit, t)))
# m dv/dt = e r0 dB/dt = (e/2πr0) dΦ/dt → d(B − Φ/(2π r0²))/dt = 0
check("3.3(2)：e r0 dB/dt = (e/2πr0) dΦ/dt ⇔ d(B − Φ/(2πr0²))/dt = 0", zz((e_ * r0 * sp.diff(Bz0, t) - e_ / (2 * pi * r0) * sp.diff(Phit, t)) / (e_ * r0) - sp.diff(Bz0 - Phit / (2 * pi * r0**2), t)))
check("3.3(2)：反時計回りの電子（電荷 −e）に磁場 +z からの力は中心向き", ((-1) * ephi.cross(ez)).subs(phi_, 0) == -er.subs(phi_, 0))

# ── 第4節 ─────────────────────────────────────────
print("第4節")
v0 = sp.Symbol("v_0", positive=True)
tau = m * R / (B**2 * ell**2)
vt = v0 * sp.exp(-t / tau)
check("ステップ4：v = v0 e^{−t/τ} は m dv/dt = −(B²ℓ²/R) v を満たす", zz(m * sp.diff(vt, t) + B**2 * ell**2 / R * vt))
check("ステップ4：進む距離 v0 τ", zz(sp.integrate(vt, (t, 0, sp.oo)) - v0 * tau))
check("ステップ4：熱 ∫(B²ℓ²/R)v² dt = mv0²/2", zz(sp.integrate(B**2 * ell**2 / R * vt**2, (t, 0, sp.oo)) - m * v0**2 / 2))
check("式を読む：m = 0.10、R = 0.10、B = 1.0、ℓ = 0.20 で τ = 0.25 s", close(0.10 * 0.10 / (1.0**2 * 0.20**2), 0.25, 1e-12))
# ステップ6：板の渦電流
Bt2 = sp.Function("B")(t)
Eslab = sp.Matrix([0, -x * sp.diff(Bt2, t), 0])
check("ステップ6：E = (0, −x dB/dt, 0) は rot E = −∂B/∂t e_z、div E = 0", sp.simplify(rot(Eslab) + sp.diff(Bt2, t) * ez) == sp.zeros(3, 1) and zz(div(Eslab)))
wsl, sg = sp.symbols("w sigma", positive=True)
check("ステップ6：断面を通る電流の合計 ∫σE_y dx = 0", zz(sp.integrate(sg * Eslab[1], (x, -wsl / 2, wsl / 2))))
check("ステップ6：厚さの平均 (1/w)∫σx²(dB/dt)² dx = σw²(dB/dt)²/12", zz(sp.integrate(sg * x**2, (x, -wsl / 2, wsl / 2)) / wsl - sg * wsl**2 / 12))
check("ステップ6：dB/dt > 0 で x > 0 は −y、x < 0 は +y（上から見て時計回り）", Eslab[1].subs({sp.diff(Bt2, t): 1, x: 1}) < 0 and Eslab[1].subs({sp.diff(Bt2, t): 1, x: -1}) > 0)
check("式を読む：N 枚に分けると (w/N)² で 1/N²", zz((sg * (wsl / N) ** 2 / 12) / (sg * wsl**2 / 12) - 1 / N**2))
B0s_ = 0.10
om50 = 2 * math.pi * 50
P_al = 3.5e7 * (1.0e-3) ** 2 * B0s_**2 * om50**2 / 24
check("例題：アルミ 1.0 mm、0.10 T、50 Hz で 1.4e3 W/m³、1 cm³ で 1.4 mW", close(P_al, 1.44e3, 0.01e3) and close(P_al * 1e-6 * 1e3, 1.44, 0.01))
check("例題：cos² の平均 1/2", zz(sp.integrate(sp.cos(w * t) ** 2, (t, 0, 2 * pi / w)) * w / (2 * pi) - sp.Rational(1, 2)))
check("例題：μ0σw²ω ≈ 0.01", close(MU0 * 3.5e7 * (1.0e-3) ** 2 * om50, 0.0138, 0.0005))
g_ = sp.Symbol("g", positive=True)
vterm = m * g_ * R / (B**2 * a**2)
check("4.2：v_t = mgR/(B²a²)、mg v_t = (Bav_t/R)²R", zz(m * g_ - B**2 * a**2 * vterm / R) and zz(m * g_ * vterm - (B * a * vterm / R) ** 2 * R))
hh = sp.Symbol("h", positive=True)
P43 = sp.integrate(sg * s**2 / 4 * 2 * pi * s * hh, (s, 0, b))
check("4.3(1)：2πsE = πs²|dB/dt| → E = (s/2)|dB/dt|", zz(sp.solve(sp.Eq(2 * pi * s * sp.Symbol("E"), pi * s**2), sp.Symbol("E"))[0] - s / 2))
check("4.3(2)：P = (πσhb⁴/8)(dB/dt)²", zz(P43 - pi * sg * hh * b**4 / 8))
check("4.3(3)：半径 b/2 の4枚で 1/4", zz(4 * P43.subs(b, b / 2) / P43 - sp.Rational(1, 4)))

# ── 第5節 ─────────────────────────────────────────
print("第5節")
n1, n2, a1, a2 = sp.symbols("n_1 n_2 a_1 a_2", positive=True)
I1s, I2s = sp.symbols("I_1 I_2", positive=True)
M21 = n2 * ell * mu0 * n1 * I1s * pi * a1**2 / I1s
M12 = n1 * ell * mu0 * n2 * I2s * pi * a1**2 / I2s
check("例題：M21 = M12 = μ0 n1 n2 π a1² ℓ", zz(M21 - M12) and zz(M21 - mu0 * n1 * n2 * pi * a1**2 * ell))
check("例題：n1 = n2 = 1000、a1 = 1.0 cm、ℓ = 0.20 m で 7.9e-5 H", close(MU0 * 1e3 * 1e3 * math.pi * 0.01**2 * 0.20, 7.9e-5, 0.05e-5))


# ノイマンの式を数値で：同じ軸の2つの円（半径 1 と 2、距離 1）で M12 = M21、さらに円の磁場の磁束からも
def neumann(r1, r2, h, n=600):
    t1 = np.linspace(0, 2 * np.pi, n, endpoint=False)
    t2 = np.linspace(0, 2 * np.pi, n, endpoint=False)
    T1, T2 = np.meshgrid(t1, t2, indexing="ij")
    p1 = np.stack([r1 * np.cos(T1), r1 * np.sin(T1), 0 * T1])
    p2 = np.stack([r2 * np.cos(T2), r2 * np.sin(T2), h + 0 * T2])
    d1 = np.stack([-r1 * np.sin(T1), r1 * np.cos(T1), 0 * T1])
    d2 = np.stack([-r2 * np.sin(T2), r2 * np.cos(T2), 0 * T2])
    dist = np.sqrt(((p1 - p2) ** 2).sum(axis=0))
    return 1e-7 * ((d1 * d2).sum(axis=0) / dist).sum() * (2 * np.pi / n) ** 2


def flux_loop_on_loop(rs, rb, h, n=400):
    # 半径 rs の円（電流 1 A、z = 0）がつくる磁場の、半径 rb・高さ h の円板を通る磁束を、円の磁場の z 成分を数値で積分して求める
    from scipy.special import ellipk, ellipe
    ss = (np.arange(n) + 0.5) * rb / n
    D2 = (rs + ss) ** 2 + h**2
    mm = 4 * rs * ss / D2
    q_ = (rs - ss) ** 2 + h**2
    Bz = 2e-7 / np.sqrt(D2) * (ellipk(mm) + (rs**2 - ss**2 - h**2) / q_ * ellipe(mm))
    return (Bz * 2 * np.pi * ss).sum() * rb / n


Mn12 = neumann(1.0, 2.0, 1.0)
Mn21 = neumann(2.0, 1.0, -1.0)
check("定理（数値）：ノイマンの式は対称で、円の磁場の磁束と一致（半径 1・2、距離 1）", rel(Mn12, Mn21, 1e-6) and rel(Mn12, flux_loop_on_loop(2.0, 1.0, 1.0), 2e-3))
Ss_, Ns_ = sp.symbols("S N", positive=True)
Lsol = mu0 * (Ns_ / ell) ** 2 * Ss_ * ell
check("ステップ4：L = μ0 n² S ℓ = μ0 N² S/ℓ", zz(Lsol - mu0 * Ns_**2 * Ss_ / ell))
check("式を読む：N = 1000、S = 1.0e-3、ℓ = 0.10 で 1.3e-2 H", close(4 * math.pi * 1e-7 * 1000**2 * 1.0e-3 / 0.10, 1.257e-2, 0.001e-2))
E0s, Lc = sp.symbols("E_0 L", positive=True)
Irl = E0s / R * (1 - sp.exp(-t * R / Lc))
check("ステップ6：I = (ℰ0/R)(1 − e^{−t/τ}) は ℰ0 − L dI/dt = RI と I(0) = 0 を満たす", zz(E0s - Lc * sp.diff(Irl, t) - R * Irl) and zz(Irl.subs(t, 0)))
check("ステップ6：1 − e^{−1} ≈ 0.63、t = 0 の傾き ℰ0/L", close(1 - math.exp(-1), 0.632, 0.001) and zz(sp.diff(Irl, t).subs(t, 0) - E0s / Lc))
check("式を読む：13 mH と 10 Ω で τ = 1.3e-3 s", close(1.257e-2 / 10, 1.26e-3, 0.01e-3))
Lco = sp.integrate(mu0 * I / (2 * pi * s) * ell, (s, a, b)) / I
check("5.1(1)：L = (μ0ℓ/2π) ln(b/a)", zz(sp.expand_log(Lco - mu0 * ell / (2 * pi) * (sp.log(b) - sp.log(a)), force=True)))
check("5.1(2)：長さ 1 m で 2.8e-7 H（ln 4 = 1.39）", close(2e-7 * math.log(4), 2.77e-7, 0.01e-7))
M52 = MU0 * math.pi * 0.010**2 / (2 * 0.20)
check("5.2(3)：M = 9.9e-10 H、起電力 9.9e-7 V", close(M52, 9.87e-10, 0.02e-10) and close(M52 * 1.0e3, 9.87e-7, 0.02e-7))
check("5.3：τ = 0.050 s、1.2 A、I(τ) = 0.76 A、90% に 0.12 s", close(0.50 / 10, 0.050, 1e-12) and close(12 / 10 * (1 - math.exp(-1)), 0.759, 0.001) and close(0.050 * math.log(10), 0.115, 0.001))
check("5.3(3)：L dI/dt = ℰ0 e^{−t/τ}、t = τ で 4.4 V", zz(Lc * sp.diff(Irl, t) - E0s * sp.exp(-t * R / Lc)) and close(12 / math.e, 4.41, 0.01))

# ── 第6節 ─────────────────────────────────────────
print("第6節")
Ip = sp.Symbol("I'", positive=True)
check("ステップ1：∫0^I L I' dI' = LI²/2", zz(sp.integrate(Lc * Ip, (Ip, 0, I)) - Lc * I**2 / 2))
It_ = sp.Function("I")(t)
check("ステップ1：ℰ0 I = RI² + d(LI²/2)/dt（ℰ0 = RI + L dI/dt を代入）", zz((R * It_ + Lc * sp.diff(It_, t)) * It_ - (R * It_**2 + sp.diff(Lc * It_**2 / 2, t))))
Sv = sp.Symbol("S", positive=True)
check("ステップ2：(1/2)μ0n²SℓI² = (μ0nI)²/(2μ0)·Sℓ", zz(mu0 * n_**2 * Sv * ell * I**2 / 2 - (mu0 * n_ * I) ** 2 / (2 * mu0) * Sv * ell))
# ステップ3：dU = Σ L_kj I_k dI_j（対称な L）
L11, L12, L22 = sp.symbols("L11 L12 L22")
i1, i2, di1, di2 = sp.symbols("i1 i2 di1 di2")
Umat = sp.Rational(1, 2) * (L11 * i1**2 + 2 * L12 * i1 * i2 + L22 * i2**2)
dU = sp.diff(Umat, i1) * di1 + sp.diff(Umat, i2) * di2
work = i1 * (L11 * di1 + L12 * di2) + i2 * (L12 * di1 + L22 * di2)
check("ステップ3：Σ I_k dΦ_k = dU（L_kj が対称なとき）", zz(dU - work))
check("ステップ3：U = (1/2)Σ I_k Φ_k", zz(Umat - sp.Rational(1, 2) * (i1 * (L11 * i1 + L12 * i2) + i2 * (L12 * i1 + L22 * i2))))
# ステップ5：A·rot B = B·rot A − div(A×B)
Bf = sp.Matrix([sp.Function("B1")(x, y, z), sp.Function("B2")(x, y, z), sp.Function("B3")(x, y, z)])
Af = sp.Matrix([sp.Function("A1")(x, y, z), sp.Function("A2")(x, y, z), sp.Function("A3")(x, y, z)])
check("ステップ5：div(A×B) = B·rot A − A·rot B", zz(div(Af.cross(Bf)) - (Bf.dot(rot(Af)) - Af.dot(rot(Bf)))))
# 定理を数値で：円電流（半径 1、1 A）の L を (1/2)∮A·dr ではなく ∫B²/(2μ0) で、太さのある導線の代わりにソレノイド（長いもの）で確かめる
check("定理（ソレノイド）：中の B²/(2μ0)×Sℓ = LI²/2（数値 n = 1000、S = 1e-3、ℓ = 0.5、I = 2）", close((MU0 * 1000 * 2) ** 2 / (2 * MU0) * 1e-3 * 0.5, 0.5 * MU0 * 1000**2 * 1e-3 * 0.5 * 4, 1e-12))
Ucx = sp.integrate((mu0 * I / (2 * pi * s)) ** 2 / (2 * mu0) * 2 * pi * s * ell, (s, a, b))
check("例題（同軸）：U = (μ0I²ℓ/4π) ln(b/a)、L = (μ0ℓ/2π) ln(b/a)", zz(sp.expand_log(Ucx - mu0 * I**2 * ell / (4 * pi) * (sp.log(b) - sp.log(a)), force=True)) and zz(sp.expand_log(2 * Ucx / I**2 - mu0 * ell / (2 * pi) * (sp.log(b) - sp.log(a)), force=True)))
check("例題（MRI）：1.5 T で 8.9e5 J/m³、0.5 m³ で 4.5e5 J、1000 kg・30 m/s で 4.5e5 J", close(1.5**2 / (2 * 1.26e-6), 8.93e5, 0.01e5) and close(0.5 * 8.93e5, 4.46e5, 0.01e5) and close(0.5 * 1000 * 30**2, 4.5e5, 1))
check("例題：3e6 V/m で ε0E²/2 ≈ 40 J/m³", close(8.85e-12 * (3e6) ** 2 / 2, 39.8, 0.1))
xq = sp.Symbol("x", real=True)
L1s, L2s, Ms = sp.symbols("L_1 L_2 M", positive=True)
check("ステップ6：(1/2)L2x² + Mx + (1/2)L1 の判別式 M² − L1L2", zz(sp.discriminant(L2s / 2 * xq**2 + Ms * xq + L1s / 2, xq) - (Ms**2 - L1s * L2s)))
L1c = mu0 * n1**2 * pi * a1**2 * ell
L2c = mu0 * n2**2 * pi * a2**2 * ell
Mc = mu0 * n1 * n2 * pi * a1**2 * ell
check("式を読む：同軸のソレノイドで M²/(L1L2) = a1²/a2²", zz(Mc**2 / (L1c * L2c) - a1**2 / a2**2))
n61 = 500 / 0.25
S61 = math.pi * 0.020**2
L61 = 4 * math.pi * 1e-7 * n61**2 * S61 * 0.25
B61 = 4 * math.pi * 1e-7 * n61 * 2.0
check("6.1：L = 1.6e-3 H、U = 3.2e-3 J、B = 5.0e-3 T、u = 10 J/m³、u·Sℓ = U", close(L61, 1.58e-3, 0.01e-3) and close(0.5 * L61 * 4, 3.16e-3, 0.01e-3) and close(B61, 5.03e-3, 0.01e-3) and close(B61**2 / (2 * 4 * math.pi * 1e-7), 10.05, 0.05) and rel(B61**2 / (2 * 4 * math.pi * 1e-7) * S61 * 0.25, 0.5 * L61 * 4, 1e-9))
Bin = mu0 * I * s / (2 * pi * a**2)
check("6.2(1)：2πsB = μ0 I s²/a²", zz(2 * pi * s * Bin - mu0 * I * s**2 / a**2))
Uin = sp.integrate(Bin**2 / (2 * mu0) * 2 * pi * s * ell, (s, 0, a))
check("6.2(2)：中のエネルギー μ0I²ℓ/(16π)", zz(Uin - mu0 * I**2 * ell / (16 * pi)))
check("6.2(3)：L = (μ0ℓ/2π)(ln(b/a) + 1/4)", zz(sp.expand_log(2 * (Uin + Ucx) / I**2 - mu0 * ell / (2 * pi) * (sp.log(b) - sp.log(a) + sp.Rational(1, 4)), force=True)))
I0s = sp.Symbol("I_0", positive=True)
Ioff = I0s * sp.exp(-R * t / Lc)
check("6.3：I = I0 e^{−Rt/L}、熱 = LI0²/2", zz(-Lc * sp.diff(Ioff, t) - R * Ioff) and zz(sp.integrate(R * Ioff**2, (t, 0, sp.oo)) - Lc * I0s**2 / 2))

# ── 第7節 ─────────────────────────────────────────
print("第7節")
q0s = sp.Symbol("q_0", positive=True)
w0 = 1 / sp.sqrt(Lc * C)
qt = q0s * sp.cos(w0 * t)
check("ステップ1・2：q = q0 cos ω0t は L q'' + q/C = 0 を満たす（ω0 = 1/√(LC)）", zz(Lc * sp.diff(qt, t, 2) + qt / C))
It7 = sp.diff(qt, t)
check("ステップ2：エネルギー q²/(2C) + L I²/2 = q0²/(2C)（一定）", zz(sp.simplify(qt**2 / (2 * C) + Lc * It7**2 / 2 - q0s**2 / (2 * C))))
# ステップ3：減衰振動
aa_, ph_ = sp.symbols("a phi", real=True)
w1 = sp.sqrt(1 / (Lc * C) - R**2 / (4 * Lc**2))
qd = aa_ * sp.exp(-R * t / (2 * Lc)) * sp.cos(w1 * t - ph_)
check("ステップ3：q = a e^{−Rt/2L} cos(ω1 t − φ) は L q'' + R q' + q/C = 0 を満たす", zz(sp.simplify(Lc * sp.diff(qd, t, 2) + R * sp.diff(qd, t) + qd / C)))
qf = sp.Function("q")(t)
eq7 = Lc * sp.diff(qf, t, 2) + R * sp.diff(qf, t) + qf / C
check("ステップ3：d/dt(q²/2C + LI²/2) = −RI²（式が 0 のとき）", zz(sp.diff(qf**2 / (2 * C) + Lc * sp.diff(qf, t) ** 2 / 2, t) - (eq7 * sp.diff(qf, t) - R * sp.diff(qf, t) ** 2)))
# ステップ4：インピーダンス
Itil = sp.Symbol("Itil")
check("ステップ4：(−ω²L − iωR + 1/C)(iĨ/ω) = (R − iωL + i/(ωC)) Ĩ", zz(sp.expand((-w**2 * Lc - sp.I * w * R + 1 / C) * (sp.I * Itil / w) - (R - sp.I * w * Lc + sp.I / (w * C)) * Itil)))
Zs = R - sp.I * w * Lc + sp.I / (w * C)
check("定義：|Z|² = R² + (ωL − 1/(ωC))²", zz(sp.expand(Zs * sp.conjugate(Zs)) - (R**2 + (w * Lc - 1 / (w * C)) ** 2)))
# 数値で、強制振動の微分方程式を解いて、振幅が ℰ0/|Z| になることを確かめる
from scipy.integrate import solve_ivp
Lv, Cv, Rv, E0v, wv = 1.0e-2, 1.0e-6, 10.0, 1.0, 1.3e4
sol = solve_ivp(lambda tt, yy: [yy[1], (E0v * np.cos(wv * tt) - Rv * yy[1] - yy[0] / Cv) / Lv], (0, 0.05), [0, 0], max_step=2e-6, rtol=1e-9, atol=1e-12)
mask = sol.t > 0.04
Iamp_num = np.max(np.abs(sol.y[1][mask]))
Zabs = math.sqrt(Rv**2 + (wv * Lv - 1 / (wv * Cv)) ** 2)
check("ステップ4（数値）：微分方程式を解いた電流の振幅 = ℰ0/|Z|", close(Iamp_num, E0v / Zabs, 2e-4 * E0v / Zabs + 1e-6))
# ステップ5：平均の仕事率と幅
Pav = E0v**2 * R / (2 * (R**2 + (w * Lc - 1 / (w * C)) ** 2))
check("ステップ5：(1/2)Re[ℰ0 Ĩ*] = (1/2)|Ĩ|²R", zz(sp.simplify(sp.re(sp.expand(Zs * Itil * sp.conjugate(Itil))).subs(Itil, 1) - R)))
wp = R / (2 * Lc) + sp.sqrt(R**2 / (4 * Lc**2) + 1 / (Lc * C))
wm = -R / (2 * Lc) + sp.sqrt(R**2 / (4 * Lc**2) + 1 / (Lc * C))
check("ステップ5：ω± で ωL − 1/(ωC) = ±R、幅 R/L", zz(sp.simplify(wp * Lc - 1 / (wp * C) - R)) and zz(sp.simplify(wm * Lc - 1 / (wm * C) + R)) and zz(sp.simplify(wp - wm - R / Lc)))
check("ステップ5：Q = ω0L/R = (1/R)√(L/C)", zz(sp.simplify(w0 * Lc / R - sp.sqrt(Lc / C) / R)))
# 例題：ラジオ
Cr = 1 / ((2 * math.pi * 1.0e6) ** 2 * 2.0e-4)
Qr = 2 * math.pi * 1.0e6 * 2.0e-4 / 10
check("例題：C = 1.3e-10 F（約 130 pF）、Q = 1.3e2、幅 8 kHz", close(Cr, 1.27e-10, 0.01e-10) and close(Qr, 125.7, 0.1) and close(1.0e6 / Qr, 7.96e3, 0.05e3))
check("よくある誤解：共鳴で |q̃|/C = (ℰ0/R)/(ω0 C) = Q ℰ0", zz(sp.simplify(1 / (R * w0 * C) - w0 * Lc / R)))
check("7.1：ω0 = 1.0e4、f = 1.6e3 Hz、T = 6.3e-4 s、Imax = 0.10 A、エネルギー 5.0e-5 J", close(1 / math.sqrt(1e-2 * 1e-6), 1e4, 1e-6) and close(1e4 / (2 * math.pi), 1592, 1) and close(2 * math.pi / 1e4, 6.28e-4, 0.01e-4) and close(1e-5 * 1e4, 0.10, 1e-12) and close((1e-5) ** 2 / (2 * 1e-6), 5.0e-5, 1e-12) and close(0.5 * 1e-2 * 0.10**2, 5.0e-5, 1e-12))
check("7.2：γ = 200、半分まで 6.9e-3 s、約 11 回、臨界 200 Ω", close(2.0 / 1e-2, 200, 1e-9) and close(2 * math.log(2) / 200, 6.93e-3, 0.01e-3) and close(2 * math.log(2) / 200 * math.sqrt(1e8 - 1e4) / (2 * math.pi), 11.0, 0.1) and close(2 * math.sqrt(1e-2 / 1e-6), 200, 1e-9))
check("7.3：Q = 10、0.10 A、0.050 W、10 V、2ω0 で |Z| = 1.5e2 Ω、6.7e-3 A", close(1e4 * 1e-2 / 10, 10, 1e-9) and close(1.0 / 10, 0.10, 1e-12) and close(0.5 * 0.1**2 * 10, 0.050, 1e-12) and close(0.10 / (1e4 * 1e-6), 10, 1e-9) and close(math.sqrt(10**2 + 150**2), 150.3, 0.1) and close(1 / math.sqrt(10**2 + 150**2), 6.65e-3, 0.01e-3))

# ── 入口テスト ────────────────────────────────────
print("入口テスト")
check("入口1(1)：q v e_x × B e_z = −qvB e_y", (q * v * ex).cross(B * ez) == -q * v * B * ey)
B1e = MU0 * 2.0e3 * 1.5
check("入口1(2)：B = 3.8e-3 T、磁束 4.7e-6 T·m²", close(B1e, 3.77e-3, 0.01e-3) and close(B1e * math.pi * 0.020**2, 4.74e-6, 0.01e-6))
F2 = sp.Matrix([0, x**2, 0])
circ2 = sp.integrate(F2.subs(x, 1)[1], (y, 0, 1))
check("入口2(1)：rot F = (0,0,2x)、正方形の循環 1 = ∫∫2x", rot(F2) == sp.Matrix([0, 0, 2 * x]) and zz(circ2 - 1) and zz(sp.integrate(sp.integrate(2 * x, (x, 0, 1)), (y, 0, 1)) - 1))
kk2 = sp.Symbol("k", positive=True)
check("入口2(2)：(1/s)d(s·k/s)/ds = 0、循環 2πk", zz(sp.diff(s * kk2 / s, s) / s) and zz(2 * pi * s * kk2 / s - 2 * pi * kk2))
A3 = B / 2 * sp.Matrix([-y, x, 0])
al3 = sp.Symbol("alpha", real=True)
rv3 = sp.Matrix([a * sp.cos(al3), a * sp.sin(al3), 0])
check("入口3：rot A = B e_z、∮A·dr = πa²B", rot(A3) == B * ez and zz(sp.integrate(A3.subs({x: rv3[0], y: rv3[1]}).dot(sp.diff(rv3, al3)), (al3, 0, 2 * pi)) - pi * a**2 * B))
Ss4, eps0 = sp.symbols("S epsilon_0", positive=True)
C4 = eps0 * Ss4 / d
check("入口4：C = ε0S/d、Q²/(2C) = (ε0/2)(Q/(ε0S))²·Sd", zz(Q**2 / (2 * C4) - eps0 / 2 * (Q / (eps0 * Ss4)) ** 2 * Ss4 * d))
gm, w0s, F0, mm = sp.symbols("gamma omega_0 F_0 m", positive=True)
Acx = (F0 / mm) / (w0s**2 - w**2 - sp.I * gm * w)
xc = Acx * sp.exp(-sp.I * w * t)
check("入口5(2)：A = (F0/m)/(ω0² − ω² − iγω) は複素の式を満たす", zz(sp.simplify(sp.diff(xc, t, 2) + gm * sp.diff(xc, t) + w0s**2 * xc - F0 / mm * sp.exp(-sp.I * w * t))))
w1s = sp.sqrt(w0s**2 - gm**2 / 4)
xd = a * sp.exp(-gm * t / 2) * sp.cos(w1s * t - sp.Symbol("phi"))
check("入口5(1)：a e^{−γt/2} cos(ω1 t − φ) が減衰振動の式を満たす", zz(sp.simplify(sp.diff(xd, t, 2) + gm * sp.diff(xd, t) + w0s**2 * xd)))

# ── 到達テスト ────────────────────────────────────
print("到達テスト")
thq, g_ = sp.symbols("theta g", positive=True)
dvec = sp.Matrix([sp.cos(thq), 0, -sp.sin(thq)])
nslope = sp.Matrix([sp.sin(thq), 0, sp.cos(thq)])
check("到達1(1)：斜面の法線と鉛直 B の内積 B cos θ、|v×B| = vB cos θ（棒にそった向き）", zz((B * ez).dot(nslope) - B * sp.cos(thq)) and sp.simplify((v * dvec).cross(B * ez) - sp.Matrix([0, -v * B * sp.cos(thq), 0])) == sp.zeros(3, 1))
I1t = B * ell * v * sp.cos(thq) / R
Fr = (I1t * ell * (-ey)).cross(B * ez)
check("到達1(2)：力は水平で斜面の上の側（−x）、斜面にそった成分 −B²ℓ²v cos²θ/R", sp.simplify(Fr + I1t * ell * B * ex) == sp.zeros(3, 1) and zz(Fr.dot(dvec) + B**2 * ell**2 * v * sp.cos(thq) ** 2 / R))
vt1 = m * g_ * R * sp.sin(thq) / (B**2 * ell**2 * sp.cos(thq) ** 2)
check("到達1(3)(4)：v_t = mgR sin θ/(B²ℓ² cos²θ)、mg v_t sin θ = I²R", zz(m * g_ * sp.sin(thq) - B**2 * ell**2 * vt1 * sp.cos(thq) ** 2 / R) and zz(m * g_ * vt1 * sp.sin(thq) - (B * ell * vt1 * sp.cos(thq) / R) ** 2 * R))
R1s, R2s, kk = sp.symbols("R_1 R_2 k", positive=True)
Ir2 = mu0 * n_ * sp.Symbol("S") * kk / (R1s + R2s)
check("到達2：R1 I + R2 I = μ0 n S k、P→Q の2つの道で R1 I と −R2 I（差 = 起電力）", zz(R1s * Ir2 + R2s * Ir2 - mu0 * n_ * sp.Symbol("S") * kk) and zz(R1s * Ir2 - (-R2s * Ir2) - mu0 * n_ * sp.Symbol("S") * kk))
gt = sp.Function("g")(t)
B0s3 = sp.Symbol("B_0", positive=True)
sp_ = sp.Symbol("s'", positive=True)
Phi3 = sp.integrate(B0s3 * (1 - sp_**2 / a**2) * gt * 2 * pi * sp_, (sp_, 0, s))
check("到達3(1)：Φ = πB0 g s²(1 − s²/(2a²))", zz(Phi3 - pi * B0s3 * gt * s**2 * (1 - s**2 / (2 * a**2))))
Ein3 = -sp.diff(Phi3, t) / (2 * pi * s)
check("到達3(1)：E_φ = −(B0 g' s/2)(1 − s²/(2a²))", zz(Ein3 + B0s3 * sp.diff(gt, t) * s / 2 * (1 - s**2 / (2 * a**2))))
check("到達3(2)：(1/s)∂(sE_φ)/∂s = −∂B_z/∂t", zz(sp.diff(s * Ein3, s) / s + B0s3 * (1 - s**2 / a**2) * sp.diff(gt, t)))
Eout3 = -sp.diff(Phi3.subs(s, a), t) / (2 * pi * s)
check("到達3(3)：外 −B0 g' a²/(4s)、s = a でつながる", zz(Eout3 + B0s3 * sp.diff(gt, t) * a**2 / (4 * s)) and zz((Ein3 - Eout3).subs(s, a)))
Bz3 = B0s3 * (1 - s**2 / a**2) * gt
check("到達3(4)：∂Φ/∂s = 2πs B_z、∮(E + v×B)·dr = 2πsE_φ − 2πs u B_z = −dΦ/dt", zz(sp.diff(Phi3, s) - 2 * pi * s * Bz3) and (sp.Matrix([1, 0, 0]).cross(ez) == sp.Matrix([0, -1, 0])))
bb, Rr = sp.symbols("b R", positive=True)
dBdt, dBdz = sp.symbols("dBdt dBdz", real=True)
Iring = pi * bb**2 / Rr * dBdt
Bs4 = -(bb / 2) * dBdz
# 時計回り（上から）：dl = −e_φ b dφ、φ = 0 で e_φ = e_y、e_s = e_x
dF = (-ey).cross(Bs4 * ex + sp.Symbol("Bz") * ez)
check("到達4(2)：時計回りの電流と B_s から上向き：(−e_φ)×(B_s e_s) = B_s e_z", zz(dF[2] - Bs4))
Fz4 = Iring * 2 * pi * bb * Bs4
check("到達4(2)：F_z = (π²b⁴/R)(∂B_z/∂t)(−∂B_z/∂z)", zz(Fz4 - pi**2 * bb**4 / Rr * dBdt * (-dBdz)) and Fz4.subs({dBdt: 1, dBdz: -1, bb: 1, Rr: 1}) > 0)
zz5 = sp.Symbol("z", positive=True)
I1_, I2_ = sp.symbols("I_1 I_2", positive=True)
Mz = mu0 * pi * a**2 * b**2 / (2 * (b**2 + zz5**2) ** sp.Rational(3, 2))
check("到達5(2)：|I1 dM/dz v| = 3μ0πa²b² z I1 v/(2(b²+z²)^{5/2})", zz(sp.simplify(-I1_ * sp.diff(Mz, zz5) * v - 3 * mu0 * pi * a**2 * b**2 * zz5 * I1_ * v / (2 * (b**2 + zz5**2) ** sp.Rational(5, 2)))))
Bz5 = mu0 * I1_ * b**2 / (2 * (b**2 + zz5**2) ** sp.Rational(3, 2))
check("到達5(3)：I2πa² dB_z/dz = I1 I2 dM/dz（引力）", zz(sp.simplify(I2_ * pi * a**2 * sp.diff(Bz5, zz5) - I1_ * I2_ * sp.diff(Mz, zz5))) and sp.diff(Mz, zz5).subs({mu0: 1, a: 1, b: 1, zz5: 1}) < 0)
hh6, NN = sp.symbols("h N", positive=True)
L6 = sp.integrate(mu0 * NN * I * hh6 / (2 * pi * s), (s, a, b)) * NN / I
U6 = sp.integrate((mu0 * NN * I / (2 * pi * s)) ** 2 / (2 * mu0) * 2 * pi * s * hh6, (s, a, b))
check("到達6(2)(3)：L = (μ0N²h/2π) ln(b/a)、U = LI²/2", zz(sp.expand_log(L6 - mu0 * NN**2 * hh6 / (2 * pi) * (sp.log(b) - sp.log(a)), force=True)) and zz(sp.simplify(U6 - L6 * I**2 / 2)))
L6n = 2e-7 * 1000**2 * 0.020 * math.log(1.4)
check("到達6(4)：L = 1.3e-3 H、τ = 6.7e-4 s、3.0 A、6.1e-3 J", close(L6n, 1.346e-3, 0.001e-3) and close(L6n / 2.0, 6.73e-4, 0.01e-4) and close(0.5 * L6n * 9, 6.06e-3, 0.01e-3))
qa, qb = sp.Function("q1")(t), sp.Function("q2")(t)
e1 = Lc * sp.diff(qa, t, 2) + Ms * sp.diff(qb, t, 2) + qa / C
e2 = Ms * sp.diff(qa, t, 2) + Lc * sp.diff(qb, t, 2) + qb / C
check("到達7(2)：和と差で (L±M)(q1±q2)'' + (q1±q2)/C", zz(e1 + e2 - ((Lc + Ms) * sp.diff(qa + qb, t, 2) + (qa + qb) / C)) and zz(e1 - e2 - ((Lc - Ms) * sp.diff(qa - qb, t, 2) + (qa - qb) / C)))
E0r = sp.Symbol("E_0", positive=True)
w0r = 1 / sp.sqrt(Lc * C)
q8 = E0r / (R * w0r) * sp.sin(w0r * t)
I8 = sp.diff(q8, t)
U8 = sp.simplify(q8**2 / (2 * C) + Lc * I8**2 / 2)
check("到達8(1)：共鳴で q = (ℰ0/(Rω0)) sin ω0t、I = (ℰ0/R) cos ω0t、U = Lℰ0²/(2R²)（一定）", zz(sp.simplify(I8 - E0r / R * sp.cos(w0r * t))) and zz(sp.simplify(U8 - Lc * E0r**2 / (2 * R**2))))
check("到達8(1)：L q'' + R q' + q/C = ℰ0 cos ω0t", zz(sp.simplify(Lc * sp.diff(q8, t, 2) + R * sp.diff(q8, t) + q8 / C - E0r * sp.cos(w0r * t))))
check("到達8(2)：ω0 U/⟨P⟩ = ω0 L/R", zz(sp.simplify(w0r * (Lc * E0r**2 / (2 * R**2)) / (E0r**2 / (2 * R)) - w0r * Lc / R)))
check("到達8(3)：t = 2L/R で ω0 t/(2π) = Q/π", zz(sp.simplify(w0r * 2 * Lc / R / (2 * pi) - (w0r * Lc / R) / pi)))
wlow = sp.Symbol("w", positive=True)
Zlow = R - sp.I * wlow * Lc + sp.I / (wlow * C)
check("到達8(4)：ω < ω0 で Im Z > 0（例 R = L = C = 1、ω = 0.5）", sp.im(Zlow.subs({R: 1, Lc: 1, C: 1, wlow: sp.Rational(1, 2)})) > 0)

# ── 直し込み（審査）で足した検算 ──
# 図5.1：巻き線の上が ⊙（+z）、下が ⊗（−z）なら、中の磁場は +x（右）。直線電流の磁場 μ0I/(2πr) ẑ×r̂ で確かめる
def Bwire(src, cur_sign, pt):
    rv = sp.Matrix(pt) - sp.Matrix(src)
    return cur_sign * ez.cross(rv) / rv.dot(rv)
Bc = Bwire([0, 1, 0], 1, [0, 0, 0]) + Bwire([0, -1, 0], -1, [0, 0, 0])
check("図5.1：上 ⊙・下 ⊗ で、中心の磁場は +x の向き", Bc[0] > 0 and Bc[1] == 0 and Bc[2] == 0)
# 確認問題3.1(4)：E = −(Ḃ/2)(−y, x, 0) の中で、半径 r(t) で広がる輪の起電力は −d(πr²B)/dt
rt = sp.Function("r")(t)
Bt = sp.Function("B")(t)
Ephi = -sp.diff(Bt, t) / 2 * rt
vxB_phi = -sp.diff(rt, t) * Bt
emf_ring = (Ephi + vxB_phi) * 2 * pi * rt
check("確認問題3.1(4)：∮(E + v×B)·dr = −d(πr²B)/dt", zz(sp.simplify(emf_ring + sp.diff(pi * rt**2 * Bt, t))))
# 確認問題6.4：L1 = 4、L2 = 9、M = 7（mH）、I1 = 1、I2 = −1（A）で U = −0.5 mJ < 0、M² > L1L2
U64 = sp.Rational(1, 2) * 4 * 1**2 + 7 * 1 * (-1) + sp.Rational(1, 2) * 9 * (-1)**2
check("確認問題6.4：U = −0.5 mJ（負）で、M² = 49 > L1L2 = 36", U64 == sp.Rational(-1, 2) and 7**2 > 4 * 9)

print("すべて OK" if ok_all else "NG があります")
