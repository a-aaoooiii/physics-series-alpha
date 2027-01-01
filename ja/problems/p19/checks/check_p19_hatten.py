#!/usr/bin/env python3
"""問題集 第19巻「静磁場」発展1〜5・総合1〜2 の検算（丙）。
問題文の答え・解説の要になる途中の結果・「確かめ」「よくある誤り」「もう一歩」の中の値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（粒子の運動を追う計算、ビオ-サバールの数値積分、楕円積分、巻き線1本ずつの足し合わせ）で確かめる。
≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p19/checks/check_p19_hatten.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.special import ellipe, ellipk

KM = 1.0e-7  # μ0/4π
MU0 = 4 * math.pi * KM
EPS0 = 8.85e-12
E = 1.6e-19
ME = 9.1e-31
MP = 1.67e-27
pi = math.pi
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-14):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def sig(x, n):
    """有効数字 n けたに四捨五入した値（丸める前の値から）"""
    d = Decimal(repr(float(x)))
    q = Decimal(1).scaleb(d.adjusted() - n + 1)
    return float(d.quantize(q, rounding=ROUND_HALF_UP))


def r_is(x, val, n):
    return close(sig(x, n), val, 1e-9)


def zz(e):
    return sp.simplify(sp.expand(sp.simplify(e))) == 0


def loop_A(s, z, a=1.0, mu0I=1.0):
    """半径 a の円電流の A_φ（楕円積分）"""
    k2 = 4 * a * s / ((a + s) ** 2 + z**2)
    k = np.sqrt(k2)
    return mu0I / (2 * pi * k) * np.sqrt(a / s) * ((2 - k2) * ellipk(k2) - 2 * ellipe(k2))


x, y, z = sp.symbols("x y z", real=True)
s, m, q, B, v, R, t, h, a, C = sp.symbols("s m q B v R t h a C", positive=True)


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


# ══ 発展1　軸対称な磁場は、電子のレンズになる ══════════════════════
vs, vp, vz, Bs, Bz = sp.symbols("v_s v_p v_z B_s B_z", real=True)
F = sp.Matrix([vs, vp, vz]).cross(sp.Matrix([Bs, 0, Bz]))
check("発展1(1) F_φ = q(v_z B_s − v_s B_z)、入った直後（v_s = B_s = 0）の F_s = q v_φ B", zz(F[1] - (vz * Bs - vs * Bz)) and zz(F[0] - vp * Bz))
# 発散0の軸対称な磁場の例（ベクトルポテンシャル A_φ から作る）で、Φ の微分を確かめる
Ap = s * sp.exp(-z**2) / (1 + s**2)
Bz_e, Bs_e = sp.diff(s * Ap, s) / s, -sp.diff(Ap, z)
Phi_e = sp.integrate(sp.simplify(2 * sp.pi * s * Bz_e), (s, 0, s))
check("発展1(1) ∂Φ/∂s = 2πsB_z、∂Φ/∂z = −2πsB_s（軸対称な磁場の例で）", zz(sp.diff(Phi_e, s) - 2 * sp.pi * s * Bz_e) and zz(sp.diff(Phi_e, z) + 2 * sp.pi * s * Bs_e))
check("発展1(1) dL_z/dt + (q/2π)dΦ/dt = 0", zz(q * s * (vz * Bs - vs * Bz) + q / (2 * sp.pi) * (2 * sp.pi * s * Bz * vs - 2 * sp.pi * s * Bs * vz)))


def orbit(Afun, w0, T, qm, n=20001):
    """A_φ(s, z) から磁場を数値微分で作り、粒子を直接追う"""
    e = 1e-6

    def f(_, w):
        X, Y, Z, a_, b_, c_ = w
        S = math.hypot(X, Y)
        bs = -(Afun(S, Z + e) - Afun(S, Z - e)) / (2 * e)
        bz = ((S + e) * Afun(S + e, Z) - (S - e) * Afun(S - e, Z)) / (2 * e) / S
        bx, by = bs * X / S, bs * Y / S
        return [a_, b_, c_, qm * (b_ * bz - c_ * by), qm * (c_ * bx - a_ * bz), qm * (a_ * by - b_ * bx)]

    return solve_ivp(f, [0, T], w0, rtol=1e-10, atol=1e-12, t_eval=np.linspace(0, T, n))


Afun = lambda S, Z: S * math.exp(-Z * Z) / (1 + S * S)
for qm in (1.5, -1.5):
    so = orbit(Afun, [0.8, 0.1, -2.5, 0.1, 0.2, 1.0], 5.0, qm, 400).y
    S = np.hypot(so[0], so[1])
    inv = so[0] * so[4] - so[1] * so[3] + qm * S * np.array([Afun(p_, z_) for p_, z_ in zip(S, so[2])])
    Lz = so[0] * so[4] - so[1] * so[3]
    check(f"発展1(1) 一様でない磁場の中で直接追うと L_z + qΦ/2π は一定、L_z は変わる（q/m = {qm}）", np.ptp(inv) < 1e-6 and np.ptp(Lz) > 0.05)

v1 = math.sqrt(2 * 1.6e-16 / ME)
check("発展1 1.0 keV：2×1.6e-16/9.1e-31 = 3.52e14、√3.52 = 1.88、v = 1.88e7 m/s", r_is(2 * 1.6e-16 / ME, 3.52e14, 3) and r_is(math.sqrt(3.52), 1.88, 3) and r_is(v1, 1.88e7, 3))
zf = pi * ME * v1 / (E * 1.0e-2)
check("発展1(2) z_f = πmv/(eB) = 3.4 cm（与えた 1.88 でも 3.4 cm）", r_is(zf, 3.4e-2, 2) and r_is(3.14 * ME * 1.88e7 / (E * 1.0e-2), 3.4e-2, 2))


def lens(Bf, dBf, s0, z0, z1, qm=-E / ME, v_=v1):
    def f(_, w):
        X, Y, Z, a_, b_, c_ = w
        b, db = Bf(Z), dBf(Z)
        bx, by = -X / 2 * db, -Y / 2 * db
        return [a_, b_, c_, qm * (b_ * b - c_ * by), qm * (c_ * bx - a_ * b), qm * (a_ * by - b_ * bx)]

    return solve_ivp(f, [0, (z1 - z0) / v_], [s0, 0, z0, 0, 0, v_], rtol=1e-10, atol=1e-14, dense_output=True)


Rs = 5.0e-4
Bf = lambda u: 1.0e-2 / 2 * (1 + u / math.hypot(Rs, u))
dBf = lambda u: 1.0e-2 / 2 * Rs**2 / math.hypot(Rs, u) ** 3
for s0 in (2.0e-5, 1.0e-4):
    so = lens(Bf, dBf, s0, -0.02, 0.045)
    W = so.sol(np.linspace(0, 0.065 / v1, 8001))
    S = np.hypot(W[0], W[1])
    i = np.argmin(S)
    check(f"発展1(2) 端の磁場も入れて直接追うと、s0 = {s0} でも入口から約 3.35 cm で軸を通る", close(W[2][i], zf, 0.02) and S[i] / s0 < 0.05)
    j = np.argmin(abs(W[2] - 0.010))
    # 中の軌道は、軸を通る半径 s0/2 の円の上（軸からの距離 = s0|cos(πz/2z_f)|）
    check(f"発展1(2) 中の軸からの距離は s0|cos(πz/2z_f)|（s0 = {s0}、z = 1.0 cm）", close(S[j] / s0, math.cos(pi * W[2][j] / (2 * zf)), 0.02))
    k = np.argmin(abs(W[2] - 0.004))
    vp_ = (W[0][k] * W[4][k] - W[1][k] * W[3][k]) / S[k]
    check(f"発展1(2) 電子（q < 0）は φ の増える向き（反時計回り）に、軸のまわりの角速度 eB/2m で回る（s0 = {s0}）", close(vp_ / S[k], E * Bf(0.004) / (2 * ME), 0.01))
Bsym = sp.symbols("B_y", positive=True)
w_ = -q * B / (2 * m)
check("発展1(3) s'' = sω² + (q/m)sωB に ω = −qB/2m を入れると −(qB/2m)² s", zz(s * w_**2 + q / m * s * w_ * B + (q * B / (2 * m)) ** 2 * s))
R1, B1 = 1.0e-2, 4.0e-3
I6 = quad(lambda u: (1 + u * u) ** -3, -np.inf, np.inf)[0]
check("発展1(3) ∫du/(1+u²)³ = 3π/8、3πR/8 = 0.0118 m", close(I6, 3 * pi / 8, 1e-9) and r_is(3 * pi * R1 / 8, 0.0118, 3))
k1 = E * B1 / (2 * ME * v1)
fi = k1**2 * 3 * pi * R1 / 8
check("発展1(3) 2mv = 3.42e-23（与えた 1.88 で）、qB0/2mv = 18.7 /m、1/f = 4.1 /m、f = 0.24 m", r_is(2 * ME * 1.88e7, 3.42e-23, 3) and r_is(E * B1 / 3.42e-23, 18.7, 3) and r_is(fi, 4.1, 2) and r_is(1 / fi, 0.24, 2) and r_is(1 / (18.7**2 * 0.0118), 0.24, 2))
Bl = lambda u: B1 / (1 + u * u / R1**2) ** 1.5
dBl = lambda u: -3 * u / R1**2 * B1 / (1 + u * u / R1**2) ** 2.5
res = {}
for sg, qm in ((1, -E / ME), (-1, -E / ME), (1, E / ME)):
    w = lens(lambda u: sg * Bl(u), lambda u: sg * dBl(u), 1.0e-4, -0.15, 0.10, qm).y[:, -1]
    S = math.hypot(w[0], w[1])
    res[sg, qm > 0] = 0.10 - v1 * S / ((w[0] * w[3] + w[1] * w[4]) / S)
check("発展1(3) 円電流のレンズを直接追うと、軸を通るのは中心から約 24 cm（5% 以内）。磁場の向き・電荷の符号を変えても同じ", close(res[1, False], 1 / fi, 0.05) and close(res[-1, False], res[1, False], 1e-6) and close(res[1, True], res[1, False], 1e-6))
sfun = sp.cos(q * B * z / (2 * m * v))
check("発展1 確かめ：B が一定なら s0cos(qBz/2mv) が解で、0 になるのは πmv/(qB)", zz(sp.diff(sfun, z, 2) + (q * B / (2 * m * v)) ** 2 * sfun) and zz(sfun.subs(z, sp.pi * m * v / (q * B))))
rat = E * 1e-2 * 1e-3 / (2 * ME * v1)
check("発展1 確かめ：s0 = 1.0 mm で比 0.047、軸の向きの速さの減りは約 0.1%", r_is(rat, 0.047, 2) and r_is((1 - math.sqrt(1 - rat**2)) * 100, 0.1, 1))
check("発展1 よくある誤り：mv/(eB) = 1.1 cm。角速度 −qB/m なら s'' = 0", r_is(ME * v1 / (E * 1e-2), 1.1e-2, 2) and zz(s * (q * B / m) ** 2 + q / m * s * (-q * B / m) * B))

# ══ 発展2　地面に広がる電流の磁場 ══════════════════════════════
Ig, sg2 = 1.0e3, 1.0e-2
dV = quad(lambda r: Ig / (2 * pi * sg2 * r * r), 10.0, 10.5)[0]
check("発展2(1) 両足のあいだ 76 V、途中の 1.59e4 と 4.76e-3、よくある誤りの 38 V", r_is(dV, 76, 2) and r_is(Ig / (2 * pi * sg2), 1.59e4, 3) and r_is(1 / 10 - 1 / 10.5, 4.76e-3, 3) and r_is(dV / 2, 38, 2))
check("発展2(1) 半球の電極の抵抗 1/(2πσa)", close(quad(lambda r: 1 / (2 * pi * sg2 * r * r), 0.7, np.inf)[0], 1 / (2 * pi * sg2 * 0.7), 1e-8))
hh, ss = 0.8, 1.3
rr = math.hypot(hh, ss)
thru = quad(lambda u: hh / (2 * pi * (u * u + hh * hh) ** 1.5) * 2 * pi * u, 0, ss)[0]
check("発展2(2) 平らな円板を通る電流を直接足しても I(1 − |z|/r)（球面で求めた値と同じ）", close(thru, 1 - hh / rr, 1e-9))
zn = sp.symbols("z_n", negative=True)
r_ = sp.sqrt(s**2 + zn**2)
Bph = -(1 + zn / r_) / (2 * sp.pi * s)
check("発展2(2) 地面の中の B_φ の回転は μ0J、z → 0 で空気の中の値、s → 0 で −μ0Is/(4πz²)", zz(sp.diff(s * Bph, s) / s - zn / (2 * sp.pi * r_**3)) and zz(-sp.diff(Bph, zn) - s / (2 * sp.pi * r_**3)) and zz(Bph.subs(zn, 0) + 1 / (2 * sp.pi * s)) and zz(sp.limit(Bph / s, s, 0) + 1 / (4 * sp.pi * zn**2)))
check("発展2(2) 10 m の地表で 2.0e-5 T（導線の部分だけなら 1.0e-5 T）", r_is(2 * KM * Ig / 10, 2.0e-5, 2) and r_is(KM * Ig / 10, 1.0e-5, 2))


def wire_half(sv, zv):
    """z ≥ 0 の半直線の電流（下向き）の寄与の大きさ（μ0I = 1）"""
    return quad(lambda u: sv / (sv**2 + (zv - u) ** 2) ** 1.5, 0, np.inf)[0] / (4 * pi)


def radial_part(sv, zv, up, dn):
    """放射状の電流（電流密度 = 係数/(4πr²)、上半分の係数 up、下半分の係数 dn）の寄与 B_y（点 (s,0,z)、μ0I = 1）を、体積積分で直接求める"""
    P = np.array([sv, 0.0, zv])
    Pn = np.linalg.norm(P)
    e1 = P / Pn  # P の向きを極にとる（向きの積分が、P の向きの近くでも有限になる）
    e2 = np.array([0.0, 1.0, 0.0])
    e3 = np.cross(e1, e2)
    u, w = np.polynomial.legendre.leggauss(1200)
    chi, wc = (u + 1) * pi / 2, w * pi / 2
    ph = (np.arange(1440) + 0.5) * 2 * pi / 1440
    CH, PH = np.meshgrid(chi, ph, indexing="ij")
    e_ = np.cos(CH)[..., None] * e1 + np.sin(CH)[..., None] * (np.cos(PH)[..., None] * e2 + np.sin(PH)[..., None] * e3)
    # ∫0^∞ du/|P − uê|³ = (1 + cosχ)/(P² sin²χ)
    ker = (1 + np.cos(CH)) / (Pn**2 * np.sin(CH) ** 2)
    amp = np.where(e_[..., 2] > 0, up, dn) / (4 * pi)
    cr = np.cross(e_, np.broadcast_to(P, e_.shape))[..., 1]
    return float((cr * ker * amp * np.sin(CH) * wc[:, None]).sum() * (2 * pi / 1440) / (4 * pi))


for sv, zv in ((1.0, 0.5), (1.0, -0.5), (0.6, 1.4), (0.6, -1.4)):
    want = -(1 - abs(zv) / math.hypot(sv, zv)) / (4 * pi * sv)
    check(f"発展2(3) 地面の電流だけの寄与（体積積分で直接。s = {sv}, z = {zv}）", close(radial_part(sv, zv, 0, 2), want, 0.01))
    tot = -(1 / (2 * pi * sv)) * (1 if zv > 0 else 1 - abs(zv) / math.hypot(sv, zv))
    check(f"発展2(3) 導線の部分 (μ0I/4πs)(1 + z/r) と足すと全体（s = {sv}, z = {zv}）", close(wire_half(sv, zv), (1 + zv / math.hypot(sv, zv)) / (4 * pi * sv), 1e-6) and close(-wire_half(sv, zv) + want, tot, 1e-6))
check("発展2(3) 流れ1（どの向きにも外へ）の寄与は 0、流れ2の寄与は上下で等しい", abs(radial_part(1.0, 0.5, 1, 1)) < 1e-4 and close(radial_part(1.0, 0.5, -1, 1), radial_part(1.0, -0.5, -1, 1), 1e-9) and abs(radial_part(1.0, 0.5, -1, 1)) > 0.03)
check("発展2 確かめ：地表では導線の部分も地面の部分も μ0I/(4πs)。2.0e-5 T は地磁気 5e-5 T の 0.4 倍", close(wire_half(1.0, 0.0), 1 / (4 * pi), 1e-7) and 0.35 < 2.0e-5 / 5e-5 < 0.5)

# ══ 発展3　導線を磁場で浮かせられるか ═══════════════════════════
X, Y = sp.symbols("X Y", real=True)


def force(wires, X_, Y_):
    """固定した導線（位置と、反発する向きを正とした強さ C）が、浮かせる導線に及ぼす 1 m あたりの力"""
    fx = sum(c_ * (X_ - x0) / ((X_ - x0) ** 2 + (Y_ - y0) ** 2) for x0, y0, c_ in wires)
    fy = sum(c_ * (Y_ - y0) / ((X_ - x0) ** 2 + (Y_ - y0) ** 2) for x0, y0, c_ in wires)
    return fx, fy


fx, fy = force([(0, 0, C)], X, Y)
at = {X: 0, Y: h}
check("発展3(1) 上下の微分 −C/h²、左右の微分 +C/h²、周期 2π√(h/g)（C = wh、質量 w/g）", zz(sp.diff(fy, Y).subs(at) + C / h**2) and zz(sp.diff(fx, X).subs(at) - C / h**2) and zz(sp.diff(fy, X).subs(at)))
C3 = 2 * KM * 50 * 50
h3 = C3 / (5.0e-3 * 9.8)
check("発展3(1) C = 5.0e-4 N、w = 4.9e-2 N/m、h = 1.0 cm、周期 0.20 s", close(C3, 5.0e-4) and close(5.0e-3 * 9.8, 4.9e-2) and r_is(h3, 1.0e-2, 2) and r_is(2 * pi * math.sqrt(h3 / 9.8), 0.20, 2))
so = solve_ivp(lambda _, w: [w[1], 9.8 * (h3 / w[0] - 1)], [0, 1], [h3 * 1.001, 0], rtol=1e-11, atol=1e-15, dense_output=True, events=lambda _, w: w[1])
check("発展3(1) 小さな振動を直接追っても、周期は 2π√(h/g)", close(so.t_events[0][so.t_events[0] > 1e-6][1], 2 * pi * math.sqrt(h3 / 9.8), 1e-3))
fx2, fy2 = force([(a, 0, C), (-a, 0, C)], X, Y)
check("発展3(2) 支える力 2Ch/(h²+a²)、上下の微分 2C(a²−h²)/(h²+a²)²、左右はその逆符号", zz(fy2.subs(at) - 2 * C * h / (h**2 + a**2)) and zz(sp.diff(fy2, Y).subs(at) - 2 * C * (a**2 - h**2) / (h**2 + a**2) ** 2) and zz(sp.diff(fx2, X).subs(at) + sp.diff(fy2, Y).subs(at)))
F2 = lambda H, A=0.010: 2 * C3 * H / (H * H + A * A)
check("発展3(2) 最大は h = a で C/a = 5.0e-2 N/m。4.0e-2 N/m とつり合うのは 2.0 cm と 0.50 cm だけ（2C/(wa) = 2.5）", close(F2(0.010), 5.0e-2) and max(F2(H) for H in np.linspace(1e-4, 0.1, 5000)) <= 5.0e-2 * (1 + 1e-12) and close(F2(0.020), 4.0e-2) and close(F2(0.0050), 4.0e-2) and close(2 * C3 / (4.0e-2 * 0.010), 2.5))
Ax, Ay = sp.Function("A")(x, y), None
Bv = rot(sp.Matrix([0, 0, Ax]))
check("発展3(3) e_z × rot(A_z e_z) = ∇A_z", all(zz(c_) for c_ in sp.Matrix([0, 0, 1]).cross(Bv) - sp.Matrix([sp.diff(Ax, x), sp.diff(Ax, y), 0])))
rng = np.random.default_rng(19)
bad = 0
for _ in range(300):
    n = rng.integers(1, 8)
    ws = [(rng.uniform(-2, 2), rng.uniform(-2, 0.5), rng.normal()) for _ in range(n)]
    X0, Y0, e = 0.13, 1.1, 1e-4
    dxx = (force(ws, X0 + e, Y0)[0] - force(ws, X0 - e, Y0)[0]) / (2 * e)
    dyy = (force(ws, X0, Y0 + e)[1] - force(ws, X0, Y0 - e)[1]) / (2 * e)
    bad += abs(dxx + dyy) > 1e-5 or (dxx < 0 and dyy < 0)
check("発展3(3) でたらめに選んだ 300 通りの配置で、∂F_x/∂x + ∂F_y/∂y = 0（両方が負のものはない）", bad == 0)
U4 = sp.re(sp.expand((X + sp.I * Y) ** 4))
check("発展3(3) 2つの微分がどちらも 0 の例 U = Re(X+iY)⁴：上下と左右では増えるが、斜めでは減る（球面の平均は中心の値）", zz(sp.diff(U4, X, 2) + sp.diff(U4, Y, 2)) and U4.subs({X: 1, Y: 0}) > 0 and U4.subs({X: 0, Y: 1}) > 0 and U4.subs({X: 1, Y: 1}) < 0)
check("発展3 確かめ：h = 2a で上下 −6C/25a²、h = a/2 で +24C/25a²。a → 0 で 2C/h", zz(sp.diff(fy2, Y).subs(at).subs(h, 2 * a) + 6 * C / (25 * a**2)) and zz(sp.diff(fy2, Y).subs(at).subs(h, a / 2) - 24 * C / (25 * a**2)) and zz(sp.limit(fy2.subs(at), a, 0) - 2 * C / h))
check("発展3 よくある誤り：2C/a = 0.10 N/m。左右の両側に導線を置くと左右の微分は負、上下は同じ大きさの正", close(2 * C3 / 0.010, 0.10) and zz(sum(sp.diff(f_, v_).subs({X: 0, Y: 0}) for f_, v_ in zip(force([(a, 0, C), (-a, 0, C)], X, Y), (X, Y)))) and sp.diff(fx2, X).subs({X: 0, Y: 0}).subs({C: 1, a: 1}) < 0)

check("問題文で与えた平方根：√10.4 = 3.22（発展3 の h/g = 10.4e-4 s²）、√0.464 = 0.681（総合1(7)）", r_is(math.sqrt(10.4), 3.22, 3) and r_is(h3 / 9.8, 1.04e-3, 3) and r_is(2 * pi * 3.22e-2, 0.20, 2) and r_is(math.sqrt(0.464), 0.681, 3) and close(2 * 0.20 * 1.16e-2 / 0.010, 0.464, 1e-9))

# ══ 発展4　回る球面の電流がつくる、一様な磁場 ═════════════════════
mu0, K0 = sp.symbols("mu_0 K_0", positive=True)
r3 = sp.sqrt(x**2 + y**2 + z**2)
Ain = mu0 * K0 / 3 * sp.Matrix([-y, x, 0])
Aout = Ain * R**3 / r3**3
check("発展4(2) 中の回転は (2/3)μ0K0 e_z、中と外の A は r = R でつながる", all(zz(c_) for c_ in rot(Ain) - sp.Matrix([0, 0, 2 * mu0 * K0 / 3])))
mm = 4 * sp.pi * R**3 * K0 / 3
rv = sp.Matrix([x, y, z])
Bd = mu0 / (4 * sp.pi) * (3 * mm * z * rv / r3**5 - sp.Matrix([0, 0, mm]) / r3**3)
check("発展4(2) 外の回転は、m = (4π/3)R³K0 の磁気双極子の磁場とちょうど一致", all(zz(c_) for c_ in rot(Aout) - Bd))


def sph_A(sv, zv):
    """半径1の球面を輪に分けて足した A_φ（μ0K0 = 1）"""
    return quad(lambda th: math.sin(th) * loop_A(sv, zv - math.cos(th), math.sin(th)), 0, pi, limit=300)[0]


check("発展4(1) 輪の重ね合わせで直接求めた A_φ：中 s/3、外 s/(3r³)", close(sph_A(0.5, 0.3), 0.5 / 3, 1e-6) and close(sph_A(1.2, 0.9), 1.2 / 3 / 1.5**3, 1e-6))
E0, e0, th = sp.symbols("E_0 epsilon_0 theta", positive=True)
s0_ = 3 * e0 * E0
check("発展4(1) 電荷だけのポテンシャル：中 σ0z/3ε0、外はその R³/r³ 倍で、表面の電場の跳びが σ0cosθ/ε0", zz(E0 - s0_ / (3 * e0)) and zz((2 * s0_ / (3 * e0) + s0_ / (3 * e0)) - s0_ / e0))
check("発展4(3) ∫sin³θ = 4/3、中心の磁場 (2/3)μ0K0。よくある誤り ∫sinθ = 2 なら μ0K0（1.5 倍）", close(quad(lambda u: math.sin(u) ** 3, 0, pi)[0], 4 / 3, 1e-10) and close(0.5 * 2 / (0.5 * 4 / 3), 1.5))
s4 = EPS0 * 3.0e6
K4 = s4 * 2 * pi * 100 * 0.10
B4 = 2 / 3 * MU0 * K4
check("発展4(3) σ = 2.66e-5 C/m²、ω = 628 rad/s、K0 = 1.67e-3 A/m、B = 1.4e-9 T", r_is(s4, 2.66e-5, 3) and r_is(200 * pi, 628, 3) and r_is(K4, 1.67e-3, 3) and r_is(B4, 1.4e-9, 2))
Q4, vq = 4 * pi * 0.01 * s4, 200 * pi * 0.10
Qw, vw = 8.5e28 * E * 2 * pi * 0.10 * 1e-6, 1.0 / (8.5e28 * E * 1e-6)
check("発展4(3) 球面 3.3e-6 C・63 m/s、導線 0.63 m・6.3e-7 m³・8.5e3 C・7.4e-5 m/s", r_is(Q4, 3.3e-6, 2) and r_is(vq, 63, 2) and r_is(2 * pi * 0.1, 0.63, 2) and r_is(2 * pi * 0.1 * 1e-6, 6.3e-7, 2) and r_is(Qw, 8.5e3, 2) and r_is(vw, 7.4e-5, 2))
check("発展4(3) 1 m³ あたりの自由電子の電荷 1.36e10 C", r_is(8.5e28 * E, 1.36e10, 3) and r_is(1.0e6 / 1.36e10, 7.4e-5, 2) and r_is(1.36e10 * 6.3e-7, 8.6e3, 2) and r_is(1.36e10 * 2 * pi * 1e-7, 8.5e3, 2))
check("発展4(3) 速さ 約85万倍、電荷 約 4e-10 倍、積 2e-4 と 0.63（3000倍ほど）、磁場は 6.3e-6 T と数千倍の差", r_is(vq / vw, 8.5e5, 2) and r_is(Q4 / Qw, 4e-10, 1) and r_is(Q4 * vq, 2e-4, 1) and r_is(Qw * vw, 0.63, 2) and r_is(Qw * vw / (Q4 * vq), 3000, 2) and r_is(MU0 / 0.20, 6.3e-6, 2) and 2000 < MU0 / 0.20 / B4 < 9000)
check("発展4 確かめ：球面での θ 成分の跳び 1/3 + 2/3 = 1（μ0K）、r 成分は 2/3 でつながる。m = QωR²/3", zz(sp.Rational(1, 3) + sp.Rational(2, 3) - 1) and close(4 * pi / 3 * 0.1**3 * K4, Q4 * 200 * pi * 0.01 / 3, 1e-9))
check("発展4 流線の図：C = R³/s² なら、球面で r = C sin²θ が r = R、磁束も中と外で同じ", all(close((1 / u**2) * u**2, 1) and close(pi * u**2 * 2 / 3, (4 * pi / 3) * u**2 / 2) for u in (0.447, 0.632, 0.775, 0.894)))

# ══ 発展5　磁石の両端は、なぜ「極」に見えるのか ═══════════════════
zp = sp.symbols("z_p", real=True)
el = sp.sqrt(x**2 + y**2 + (z - zp) ** 2)
sep = sp.Matrix([x, y, z - zp])
dip = 3 * (z - zp) * sep / el**5 - sp.Matrix([0, 0, 1]) / el**3
check("発展5(1) 双極子の磁場 = 逆2乗の場の z' での微分", all(zz(c_) for c_ in dip - (sep / el**3).diff(zp)))
# 太さのあるソレノイド（半径 b）の磁場を、輪の A_φ から求めて比べる
b5 = 0.01


def sol_A(sv, zv, L=1.0, N=400):
    zz_ = -L / 2 + (np.arange(N) + 0.5) * L / N
    return loop_A(sv, zv - zz_, b5).sum() * L / N  # μ0nI = 1


sv, zv, e = 0.3, 0.7, 1e-5
Bs5 = -(sol_A(sv, zv + e) - sol_A(sv, zv - e)) / (2 * e)
Bz5 = ((sv + e) * sol_A(sv + e, zv) - (sv - e) * sol_A(sv - e, zv)) / (2 * e) / sv
up, um = np.array([sv, zv - 0.5]), np.array([sv, zv + 0.5])
B5 = b5**2 / 4 * (up / np.linalg.norm(up) ** 3 - um / np.linalg.norm(um) ** 3)  # κμ0/4π = πb²/4π
check("発展5(1) 半径 0.01、長さ 1 のソレノイドの磁場を輪の足し合わせで求めた値と 1% 以内で一致", close(Bs5, B5[0], 0.01) and close(Bz5, B5[1], 0.01))
Phi_mid = 2 * pi * b5 * sol_A(b5, 0.2, N=20000)
check("発展5(2) ソレノイドの中を通る磁束は μ0nIS（端から離れたところで、1% 以内）", close(Phi_mid, pi * b5**2, 0.01))
d_, L_ = sp.symbols("d L", positive=True)
Bax = lambda u: 1 / u**2 - 1 / (u + L_) ** 2
G5 = 1 / d_**2 - 2 / (d_ + L_) ** 2 + 1 / (d_ + 2 * L_) ** 2
check("発展5(3) κ(B(d+L) − B(d)) = −(1/d² − 2/(d+L)² + 1/(d+2L)²)、遠くで 6L²/d⁴", zz(Bax(d_ + L_) - Bax(d_) + G5) and sp.limit(G5 * d_**4 / L_**2, d_, sp.oo) == 6)
eps = sp.symbols("epsilon")
check("発展5(3) (1+ε)⁻² の2次までで 6ε²、1次までなら 0", zz(sp.series(1 - 2 * (1 + eps) ** -2 + (1 + 2 * eps) ** -2, eps, 0, 3).removeO() - 6 * eps**2))
b_, N5, dd = 0.02, 160, 0.25
z1 = -1.0 + (np.arange(N5) + 0.5) / N5
z2 = dd + (np.arange(N5) + 0.5) / N5
Z1, Z2 = np.meshgrid(z1, z2)
Bs_ = -(loop_A(b_, Z2 - Z1 + 1e-4, b_) - loop_A(b_, Z2 - Z1 - 1e-4, b_)) / 2e-4
Fn = (-2 * pi * b_ * Bs_).sum() / N5**2 / (pi * b_**2) ** 2 * 4 * pi
check("発展5(3) 太さのある2本の力を、輪どうしで直接足した値と 3% 以内で一致し、引き合う", close(-Fn, float(G5.subs({d_: dd, L_: 1})), 0.03))
check("発展5(3) κ = 1.0e2 A·m、d = 5.0 cm で 0.40 N", close(1.0e6 * 1.0e-4, 1.0e2) and r_is(KM * 1.0e4 / 0.05**2, 0.40, 2))
check("発展5 確かめ：m·3μ0m/(2πd⁴) = (μ0κ²/4π)6L²/d⁴。端の近くの軸の上は μ0nIR²/4z²", close(3 * MU0 / (2 * pi), KM * 6 * 1.0, 1e-9) and close(0.5 * (1 - 1 / math.hypot(1, 0.02)), 0.02**2 / 4, 1e-3))
check("発展5 よくある誤り：d = L で 1/d² の 0.61 倍", r_is(1 - 2 / 4 + 1 / 9, 0.61, 2))
z2 = 1e-4 + (np.arange(1200) + 0.5) / 1200  # すき間がほとんど 0 の2本
bt = 0.02
Az_ = lambda u: sum(loop_A(bt, u + (np.arange(1200) + 0.5) / 1200, bt)) / 1200  # 1本目が、端から u の点の壁につくる A_φ
F0 = -(2 * pi * bt * (Az_(1.0001) - Az_(1e-4))) * 1.0  # κ のかわりに、1回ごとの力 I·2πb·(−B_s) を足すと、A_φ の両端の差になる
check("発展5 もう一歩：くっつけた2本の力は有限で、面積あたり B²/2μ0（10% 以内）", close(F0, pi * bt**2 / 2, 0.10))

# ══ 総合1　電磁石を1つ設計する ════════════════════════════════
R0, aL, N0, I0 = 0.050, 0.12, 1200, 2.0
n0 = N0 / (2 * aL)
Bax1 = lambda u: sum(MU0 * I0 * R0**2 / 2 * ((R0**2 + (u - zj) ** 2) ** -1.5) for zj in (-aL + (np.arange(N0) + 0.5) * 2 * aL / N0)[None, :]).sum()
f0 = MU0 * n0 * I0
len0 = N0 * 2 * pi * R0
Re = len0 / (6.0e7 * 1e-6)
check("総合1 μ0nI = 1.26e-2 T（1.257e-2）、√601 = 24.5、√1321 = 36.35", r_is(f0, 1.26e-2, 3) and r_is(f0, 1.257e-2, 4) and r_is(math.sqrt(601), 24.5, 3) and r_is(math.sqrt(1321), 36.35, 4))
vd = 2.0e6 / (8.5e28 * E)
check("総合1(1) 377 m、6.3 Ω（6.28）、13 V、25 W、1.5e-4 m/s（1.47e-4）、2.6e6 s、約30日", r_is(len0, 377, 3) and r_is(Re, 6.3, 2) and r_is(Re, 6.28, 3) and r_is(Re * I0, 13, 2) and r_is(Re * I0**2, 25, 2) and r_is(vd, 1.5e-4, 2) and r_is(vd, 1.47e-4, 3) and r_is(len0 / vd, 2.6e6, 2) and r_is(len0 / vd / 8.64e4, 30, 2))
Bc = f0 * 12 / 13
form = lambda u: f0 / 2 * ((aL - u) / math.hypot(R0, aL - u) + (aL + u) / math.hypot(R0, aL + u))
check("総合1(2) 1200個の輪を直接足した値：中心 (12/13)μ0nI = 1.16e-2 T、式 B(z) とも一致", close(Bax1(0), Bc, 1e-4) and r_is(Bc, 1.16e-2, 3) and all(close(Bax1(u), form(u), 1e-3) for u in (0.03, 0.12, 0.24, 1.0)))
a99 = 0.05 * 0.99 / math.sqrt(1 - 0.99**2)
check("総合1(2) 中心が 0.99μ0nI になる長さは 70 cm（輪の足し合わせでも）、熱は 2.9 倍、磁場は 1.07 倍（√0.0199 = 0.141、a = 7.02R）", r_is(2 * a99, 0.70, 2) and r_is(math.sqrt(0.0199), 0.141, 3) and r_is(0.99 / 0.141, 7.02, 3) and r_is(2 * a99 / 0.24, 2.9, 2) and r_is(0.70 / 0.24, 2.9, 2) and r_is(0.99 * 13 / 12, 1.07, 3) and close(quad(lambda u: MU0 * n0 * I0 * R0**2 / 2 / (R0**2 + u * u) ** 1.5, -a99, a99)[0] / f0, 0.99, 1e-9))
check("総合1(3) 端 0.49μ0nI = 6.2e-3 T、24 cm で 0.034μ0nI = 4.2e-4 T（与えた平方根でも同じ）", r_is(form(0.12) / f0, 0.49, 2) and r_is(form(0.12), 6.2e-3, 2) and r_is(form(0.24) / f0, 0.034, 2) and r_is(form(0.24), 4.2e-4, 2) and r_is(0.5 * (-12 / 13 + 36 / 36.35), 0.034, 2) and r_is(f0 * 0.5 * (-12 / 13 + 36 / 36.35), 4.2e-4, 2) and r_is(f0 / 2 * 24 / 24.5, 6.2e-3, 2))
check("総合1(3) 中心は 8% 弱い、端は半分以下。グラフの点 0.923・0.49・0.034", r_is((1 - 12 / 13) * 100, 8, 1) and form(0.12) / f0 < 0.5 and r_is(12 / 13, 0.923, 3))
dB = (form(0.12 + 1e-6) - form(0.12 - 1e-6)) / 2e-6
check("総合1(4) dB/dz = −0.125 T/m（0.050²/0.245³ = 0.17）、1.0 cm で B_s = 6.2e-4 T、B_z の約 1/10", r_is(-dB, 0.125, 3) and r_is(0.0025 / 0.245**3, 0.17, 2) and r_is(-0.005 * dB, 6.2e-4, 2) and r_is(-0.005 * dB / form(0.12), 0.10, 2))
Nl = 1200
zz1 = -aL + (np.arange(Nl) + 0.5) * 2 * aL / Nl
Aend = lambda u: loop_A(0.010, u - zz1, R0, MU0 * I0).sum()
check("総合1(4) 端の面の 1.0 cm の点の B_s を、輪の A_φ から直接求めても 6.2e-4 T（5% 以内）", close(-(Aend(0.12 + 1e-4) - Aend(0.12 - 1e-4)) / 2e-4, 6.2e-4, 0.05))
b = sp.Function("b")
xx, tt = sp.symbols("x_ t_", positive=True)
prof = B * (1 - (xx / tt) ** 3)  # 電流密度が一様でない層の例
check("総合1(5) 層の電流密度が一様でなくても ∫Jb dx = B²/2μ0", zz(sp.integrate(-sp.diff(prof, xx) / mu0 * prof, (xx, 0, tt)) - B**2 / (2 * mu0)))
I12 = I0 * 1.2 / Bc
P12 = Re * I12**2
mass = 8.96e3 * len0 * 1e-6
check("総合1(5) 54 N、2.1e2 A（207）、5.7e5 N、2.7e5 J、3.77e-4 m³、3.4 kg、2.0e2 K", r_is(Bc**2 / (2 * MU0), 54, 2) and r_is(I12, 2.1e2, 2) and r_is(I12, 207, 3) and r_is(1.2**2 / (2 * MU0), 5.7e5, 2) and r_is(P12, 2.7e5, 2) and r_is(len0 * 1e-6, 3.77e-4, 3) and r_is(mass, 3.4, 2) and r_is(P12 / (mass * 3.9e2), 2.0e2, 2) and r_is(2.7e5 / (3.4 * 3.9e2), 2.0e2, 2))
check("総合1(5) 大気圧の6倍ほど、とけるまで数秒", r_is(1.2**2 / (2 * MU0) / 1.0e5, 6, 1) and 3 < 1.06e3 / (P12 / (mass * 3.9e2)) < 8)
m0 = N0 * I0 * pi * R0**2
ap = f0 / 2 * R0**2 / 2 * (1 / 0.88**2 - 1 / 1.12**2)
check("総合1(6) m = 19 A·m²（18.8）、双極子 3.8e-6 T、足し合わせ 3.9e-6 T（近似でも、輪の足し合わせでも）、0.494", r_is(m0, 19, 2) and r_is(m0, 18.8, 3) and r_is(2 * KM * m0, 3.8e-6, 2) and r_is(ap, 3.9e-6, 2) and r_is(Bax1(1.0), 3.9e-6, 2) and r_is(1 / 0.88**2 - 1 / 1.12**2, 0.494, 3))
check("総合1(6) 双極子の式のずれは 3% ほど（近似で 2.9%、輪の足し合わせで 2.5%）、1.0 m は 12 cm の8倍ほど", 0.02 < 1 - 2 * KM * m0 / Bax1(1.0) < 0.03 and r_is((1 - 2 * KM * m0 / ap) * 100, 3, 1) and r_is(1 / 0.12, 8, 1))
check("総合1(7) 力 2.5e-2 N、中心での速さ 0.68 m/s", r_is(-0.20 * dB, 2.5e-2, 2) and r_is(math.sqrt(2 * 0.20 * Bc / 0.010), 0.68, 2))
so = solve_ivp(lambda _, w: [w[1], 0.20 / 0.010 * (form(w[0] + 1e-5) - form(w[0] - 1e-5)) / 2e-5], [0, 400], [1.5, -1e-3], rtol=1e-9, atol=1e-12, events=[type("Ev", (), {"terminal": True, "__call__": lambda self, _, w: w[0]})()])
check("総合1(7) 遠く（1.5 m）から直接追っても、中心で 0.68 m/s", r_is(-so.y[1, -1], 0.68, 2))
check("総合1(8) 1周で 5.8 cm（与えた 1.88 でも）", r_is(2 * pi * ME * v1 / (E * Bc), 5.8e-2, 2) and r_is(2 * pi * ME * 1.88e7 / (E * 1.16e-2), 5.8e-2, 2))
hit = []
for al in (0.02, 0.05, 0.08):
    T = 2 * pi * ME / (E * Bc)
    w0 = [0, 0, 0, v1 * math.sin(al), 0, v1 * math.cos(al)]
    w = solve_ivp(lambda _, w: [w[3], w[4], w[5], -E / ME * w[4] * Bc, E / ME * w[3] * Bc, 0], [0, T], w0, rtol=1e-11, atol=1e-15).y[:, -1]
    hit.append((math.hypot(w[0], w[1]), w[2]))
check("総合1(8) 0.02〜0.08 rad の向きに出た電子を追うと、軸の上の 5.8 cm の点（ずれ 0.4% 以内）に戻る", all(d < 1e-8 and close(u, 5.8e-2, 0.01) for d, u in hit) and (max(u for _, u in hit) / min(u for _, u in hit) - 1) < 0.004)
check("総合1 確かめ：nI = 1.0e4 A/m、外に残る約 8%。N 回の円電流への極限", close(n0 * I0, 1.0e4) and close(MU0 * N0 * I0 / (2 * math.hypot(R0, aL)), Bc, 1e-9))
Bw = lambda u, e_=1e-6: ((u + e_) * loop_A(u + e_, zz1, R0, MU0 * I0).sum() - (u - e_) * loop_A(u - e_, zz1, R0, MU0 * I0).sum()) / (2 * e_ * u)
Pw = (Bw(R0 * 0.99) ** 2 - Bw(R0 * 1.01) ** 2) / (2 * MU0)
check("総合1 確かめ：外に残る磁場の効きめは (1/12)² = 0.7%。壁の両側の磁場を輪の足し合わせで求めた力とも 3% 以内で合う", r_is((1 / 12) ** 2 * 100, 0.7, 1) and close(Bc**2 / (2 * MU0), Pw, 0.03))
check("総合1 よくある誤り：両方足すと 0.96μ0nI、B²/μ0 = 107 N、力×12 cm = 3.0e-3 J > mB = 2.3e-3 J", r_is(0.5 * (12 / 13 + 36 / 36.35), 0.96, 2) and r_is(Bc**2 / MU0, 107, 3) and r_is(-0.20 * dB * 0.12, 3.0e-3, 2) and r_is(0.20 * Bc, 2.3e-3, 2))

# ══ 総合2　地球の磁場を、1つの円電流とみる ══════════════════════
RE, mE, aE = 6.4e6, 8.0e22, 3.2e6
IE = mE / (pi * aE**2)
check("総合2(1) 2.5e9 A（2.49e9）、断面 3.14e12 m²、7.9e-4 A/m²、導線の 7.9e-10 倍", r_is(IE, 2.5e9, 2) and r_is(IE, 2.49e9, 3) and r_is(IE / (pi * 1e12), 7.9e-4, 2) and r_is(IE / (pi * 1e12) / 1e6, 7.9e-10, 2))
Bdp = 2 * KM * mE / RE**3
Blp = MU0 * IE * aE**2 / (2 * (RE**2 + aE**2) ** 1.5)
check("総合2(2) 1.25^(3/2) = 1.398、双極子 6.1e-5 T（6.10e-5）、円電流 4.4e-5 T、0.72 倍、√30 = 5.5", r_is(1.25**1.5, 1.398, 4) and r_is(Bdp, 6.1e-5, 2) and r_is(Bdp, 6.10e-5, 3) and r_is(Blp, 4.4e-5, 2) and r_is(Blp / Bdp, 0.72, 2) and r_is(math.sqrt(30), 5.5, 2))
check("総合2(2) 与えた 6.1e-5 T を 1.398 で割っても 4.4e-5 T", r_is(6.1e-5 / 1.398, 4.4e-5, 2))
check("総合2(2) 5.5 倍の点の正しいずれは 5% 以内", 0.045 < 1 - (1 + 1 / 5.5**2) ** -1.5 < 0.05)
B0 = KM * mE / RE**3
mh = np.array([0, 0, -1.0])


def Bdip(r):
    rn = np.linalg.norm(r)
    return KM * mE * (3 * mh.dot(r) * r / rn**5 - mh / rn**3)


okv = True
for deg in (10, 45, 60, 80):
    la = math.radians(deg)
    rh, nh = np.array([math.cos(la), 0, math.sin(la)]), np.array([-math.sin(la), 0, math.cos(la)])
    b_ = Bdip(RE * rh)
    okv &= close(-b_.dot(rh) / b_.dot(nh), 2 * math.tan(la), 1e-9) and close(np.linalg.norm(b_), B0 * math.sqrt(1 + 3 * math.sin(la) ** 2), 1e-9) and b_.dot(nh) > 0
check("総合2(3) 緯度 10・45・60・80° で tanδ = 2tanλ（下向き）、大きさ B0√(1+3sin²λ)、北向きの成分は正", okv)
check("総合2(3) B0 = 3.05e-5 T、45° で 63°・4.8e-5 T、tan63° = 1.96、√2.5 = 1.58", r_is(B0, 3.05e-5, 3) and r_is(math.degrees(math.atan(2)), 63, 2) and r_is(B0 * math.sqrt(2.5), 4.8e-5, 2) and r_is(math.tan(math.radians(63)), 1.96, 3) and r_is(math.sqrt(2.5), 1.58, 3))
flux = quad(lambda u: 2 * KM * mE * math.cos(u) / RE**3 * 2 * pi * RE**2 * math.sin(u), 0, 0.6)[0]
check("総合2(4) 球面の上の面積分で直接求めた磁束が μ0m sin²θ/(2r)", close(flux, MU0 * mE * math.sin(0.6) ** 2 / (2 * RE), 1e-9))
r0 = RE * np.array([math.cos(pi / 3), 0, math.sin(pi / 3)])
so = solve_ivp(lambda _, w: -Bdip(w) / np.linalg.norm(Bdip(w)) * RE, [0, 20], r0, rtol=1e-10, atol=1, events=[type("Ev", (), {"terminal": True, "__call__": lambda self, _, w: w[2]})()])
check("総合2(5) 磁場の向きに直接たどると、赤道の上空で地球の半径の4倍（2.6e7 m）", close(np.linalg.norm(so.y[:, -1]) / RE, 4, 1e-6) and r_is(4 * RE, 2.6e7, 2))
Beq = B0 / 64
vp_ = math.sqrt(2 * 1.6e-15 / MP)
rL, TL = MP * vp_ / (E * Beq), 2 * pi * MP / (E * Beq)
check("総合2(6) 4.8e-7 T（4.77e-7）、√1.92 = 1.39、1.39e6 m/s（与えた値で）、3.0e4 m、0.14 s、約 1/840、0.4% ほど", r_is(Beq, 4.8e-7, 2) and r_is(Beq, 4.77e-7, 3) and r_is(2 * 1.6e-15 / MP, 1.92e12, 3) and r_is(math.sqrt(1.92), 1.39, 3) and close(vp_, 1.39e6, 0.005) and r_is(rL, 3.0e4, 2) and r_is(MP * 1.39e6 / (E * 4.77e-7), 3.0e4, 2) and r_is(TL, 0.14, 2) and r_is(4 * RE / rL, 840, 2) and r_is(300 / 840, 0.4, 1))
check("総合2(7) √13 = 3.61、磁場は約 120 倍（1.2e2）", r_is(math.sqrt(13), 3.61, 3) and r_is(64 * math.sqrt(13) / 2, 1.2e2, 2) and r_is(np.linalg.norm(Bdip(r0)) / Beq, 1.2e2, 2))


# (7) 陽子を直接追う：流線にそって北へ動く陽子は、磁場の強い側で減速する
def acc(_, w):
    return np.concatenate([w[3:], E / MP * np.cross(w[3:], Bdip(w[:3]))])


v0 = vp_ * np.array([0, math.cos(0.5), math.sin(0.5)])
so = solve_ivp(acc, [0, 40], np.concatenate([[4 * RE, 0, 0], v0]), rtol=1e-8, atol=1e-2, max_step=0.02)
par = [float(np.dot(so.y[3:, i], Bdip(so.y[:3, i])) / np.linalg.norm(Bdip(so.y[:3, i]))) for i in range(0, so.y.shape[1], 20)]
check("総合2(7) 陽子を直接追うと、流線にそって強い側へ進む速さは減っていき、向きが変わる（赤道の側へ押される）。速さは一定", par[0] > 0 and min(par) < 0 and close(np.linalg.norm(so.y[3:, -1]), vp_, 1e-4))
w = solve_ivp(lambda _, u: [u[2], u[3], u[3], -u[2]], [0, 1], [0, 0, 1.0, 0], rtol=1e-10).y  # q = m = B = 1、B は +z
check("総合2(7) 正の電荷の円運動の磁気モーメント (1/2)q r×v（円の中心から）は、磁場と逆向き", ((w[0] - 0) * w[3] - (w[1] + 1) * w[2])[-1] < 0)
I8 = 1.0e-7 * 2 * 4 * RE / MU0
check("総合2(8) 4.1e6 A、0.0033（約 0.3%）", r_is(I8, 4.1e6, 2) and r_is(1.0e-7 / 3.05e-5, 0.0033, 2))
lam = sp.symbols("lambda", positive=True)
check("総合2 確かめ：極で 2B0 = 6.1e-5 T、流線の傾き dr/(r dθ) = 2cosθ/sinθ = 2tanλ", r_is(2 * B0, 6.1e-5, 2) and zz(sp.diff(sp.sin(th) ** 2, th) / sp.sin(th) ** 2 - 2 * sp.cos(th) / sp.sin(th)) and zz(sp.simplify((2 * sp.cos(sp.pi / 2 - lam) / sp.sin(sp.pi / 2 - lam)) - 2 * sp.tan(lam))))
check("総合2 よくある誤り：緯度を入れると R_E/(3/4) = 1.3R_E", r_is(1 / math.sin(pi / 3) ** 2, 1.3, 2))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
